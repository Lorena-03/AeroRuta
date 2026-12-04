using System.Globalization;
using System.Threading.RateLimiting;
using Aeropuerto.Datos.PostgreSql;
using Aeropuerto.Datos.SqlServer;
using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Localization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

var comando = args.FirstOrDefault();
var proveedor = args.ElementAtOrDefault(1) ?? "";
var consola = comando is "--crear-admin" or "--restablecer-clave" or "--publicar-calendario" or "--preparar-calendario-realista" or "--publicar-aerolineas";
var builder = WebApplication.CreateBuilder(consola ? [] : args);

builder.Services.AddControllersWithViews(options => options.Filters.Add(new AutoValidateAntiforgeryTokenAttribute()));
builder.Services.AddOpenApi();
builder.Services.AddHttpContextAccessor();
builder.Services.AddScoped<MotorDeDatos>();
builder.Services.AddScoped<Acceso>();
builder.Services.AddScoped<CompraDeVuelos>();
builder.Services.AddScoped<VuelosBajoDemanda>();
builder.Services.AddScoped<InventarioDeVuelos>();
builder.Services.AddScoped<ViajesDelCliente>();
builder.Services.AddScoped<PublicadorDeVuelos>();
if (!consola)
    builder.Services.AddHostedService<RenovacionDelCalendario>();
builder.Services.AddScoped<ValidarSesion>();
builder.Services.AddScoped<IPasswordHasher<string>, PasswordHasher<string>>();
builder.Services.AddDbContext<AeropuertoSqlServerContext>(options =>
    options.UseSqlServer(builder.Configuration.GetConnectionString("AeropuertoSqlServer")));
builder.Services.AddDbContext<AeropuertoPostgreSqlContext>(options =>
    options.UseNpgsql(builder.Configuration.GetConnectionString("AeropuertoPostgreSql")));
builder.Services.AddAuthentication(CookieAuthenticationDefaults.AuthenticationScheme).AddCookie(options =>
{
    options.LoginPath = "/Cuenta/Inicio";
    options.AccessDeniedPath = "/Cuenta/Denegado";
    options.Cookie.Name = "Aeropuerto.Sesion";
    options.ExpireTimeSpan = TimeSpan.FromHours(8);
    options.EventsType = typeof(ValidarSesion);
});
builder.Services.AddAuthorization();
builder.Services.AddRateLimiter(options =>
{
    options.RejectionStatusCode = StatusCodes.Status429TooManyRequests;
    options.AddPolicy("Acceso", context => RateLimitPartition.GetFixedWindowLimiter(
        context.Connection.RemoteIpAddress?.ToString() ?? "local",
        _ => new FixedWindowRateLimiterOptions { PermitLimit = 12, Window = TimeSpan.FromMinutes(1) }));
});

var app = builder.Build();
if (comando == "--crear-admin")
{
    Environment.ExitCode = await AltaDeAdministrador.Ejecutar(app.Services, proveedor);
    return;
}
if (comando == "--restablecer-clave")
{
    Environment.ExitCode = await AltaDeAdministrador.Restablecer(app.Services, proveedor);
    return;
}
if (comando is "--publicar-calendario" or "--preparar-calendario-realista" or "--publicar-aerolineas")
{
    Environment.ExitCode = await PublicarCalendarioConsola.Ejecutar(app.Services, proveedor, comando);
    return;
}
if (app.Environment.IsDevelopment())
{
    app.MapOpenApi();
}
else
{
    app.UseHsts();
}
app.UseExceptionHandler("/Vuelos/Error");
app.UseMiddleware<PeticionCancelada>();
app.UseHttpsRedirection();
app.UseStaticFiles();
var cultura = CultureInfo.GetCultureInfo("es-MX");
app.UseRequestLocalization(new RequestLocalizationOptions
{
    DefaultRequestCulture = new RequestCulture(cultura),
    SupportedCultures = [cultura],
    SupportedUICultures = [cultura],
    RequestCultureProviders = []
});
app.UseRouting();
app.UseRateLimiter();
app.UseAuthentication();
app.UseAuthorization();

app.MapControllers();
app.MapControllerRoute("default", "{controller=Cuenta}/{action=Inicio}/{id?}");

app.Run();

