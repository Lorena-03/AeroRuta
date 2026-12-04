using System.ComponentModel.DataAnnotations;
using System.Data.Common;
using System.Text;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Servicios;

internal static class AltaDeAdministrador
{
    public static async Task<int> Ejecutar(IServiceProvider servicios, string proveedor)
    {
        if (!MotorDeDatos.Valido(proveedor) || Console.IsInputRedirected)
        {
            Console.Error.WriteLine("Usa una terminal interactiva: dotnet run -- --crear-admin SqlServer o PostgreSql.");
            return 1;
        }

        Console.Write("Usuario: ");
        var usuario = Console.ReadLine()?.Trim();
        Console.Write("Nombre completo: ");
        var nombre = Console.ReadLine()?.Trim();
        Console.Write("Correo: ");
        var correo = Console.ReadLine()?.Trim().ToLowerInvariant();
        Console.Write("Contraseña (10 a 128 caracteres): ");
        var contrasena = LeerContrasena();
        Console.Write("Confirma la contraseña: ");
        var confirmacion = LeerContrasena();

        if (usuario is null or { Length: 0 or > 50 } || nombre is null or { Length: 0 or > 120 } ||
            correo is null or { Length: 0 or > 120 } || !new EmailAddressAttribute().IsValid(correo) ||
            contrasena.Length is < 10 or > 128 || contrasena != confirmacion)
        {
            Console.Error.WriteLine("Revisa el usuario, el nombre y el correo. Las contraseñas deben coincidir y respetar la longitud.");
            return 1;
        }

        await using var scope = servicios.CreateAsyncScope();
        scope.ServiceProvider.GetRequiredService<MotorDeDatos>().ElegirEnConsola(proveedor);
        var acceso = scope.ServiceProvider.GetRequiredService<Acceso>();
        try
        {
            if (await acceso.RegistrarAdministrador(usuario, correo, nombre, contrasena))
            {
                Console.WriteLine($"Cuenta administradora creada en {proveedor}.");
                return 0;
            }
            Console.Error.WriteLine("Ya existe un usuario con ese correo o nombre de cuenta.");
        }
        catch (Exception ex) when (ex is DbException or DbUpdateException or InvalidOperationException)
        {
            Console.Error.WriteLine("No se pudo crear la cuenta. Revisa la conexión y los permisos del motor seleccionado.");
        }
        return 1;
    }

    public static async Task<int> Restablecer(IServiceProvider servicios, string proveedor)
    {
        if (!MotorDeDatos.Valido(proveedor) || Console.IsInputRedirected)
        {
            Console.Error.WriteLine("Usa una terminal interactiva: dotnet run -- --restablecer-clave SqlServer o PostgreSql.");
            return 1;
        }

        Console.Write("Usuario existente: ");
        var usuario = Console.ReadLine()?.Trim();
        Console.Write("Nueva contraseña (10 a 128 caracteres): ");
        var contrasena = LeerContrasena();
        Console.Write("Confirma la contraseña: ");
        var confirmacion = LeerContrasena();
        if (string.IsNullOrWhiteSpace(usuario) || contrasena.Length is < 10 or > 128 || contrasena != confirmacion)
        {
            Console.Error.WriteLine("Revisa el nombre de usuario y la contraseña.");
            return 1;
        }

        await using var scope = servicios.CreateAsyncScope();
        scope.ServiceProvider.GetRequiredService<MotorDeDatos>().ElegirEnConsola(proveedor);
        try
        {
            var acceso = scope.ServiceProvider.GetRequiredService<Acceso>();
            if (await acceso.RestablecerClave(usuario, contrasena, CancellationToken.None))
            {
                Console.WriteLine("Contraseña actualizada para la cuenta existente.");
                return 0;
            }
            Console.Error.WriteLine("No se encontró el usuario activo.");
        }
        catch (Exception ex) when (ex is DbException or DbUpdateException or InvalidOperationException)
        {
            Console.Error.WriteLine("No se pudo restablecer la contraseña. Revisa la conexión y los permisos.");
        }
        return 1;
    }

    private static string LeerContrasena()
    {
        var valor = new StringBuilder();
        while (true)
        {
            var tecla = Console.ReadKey(intercept: true);
            if (tecla.Key == ConsoleKey.Enter)
            {
                Console.WriteLine();
                return valor.ToString();
            }
            if (tecla.Key == ConsoleKey.Backspace && valor.Length > 0)
                valor.Length -= 1;
            else if (!char.IsControl(tecla.KeyChar))
                valor.Append(tecla.KeyChar);
        }
    }
}
