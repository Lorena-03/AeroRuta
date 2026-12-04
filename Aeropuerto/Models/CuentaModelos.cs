using System.ComponentModel.DataAnnotations;

namespace Aeropuerto.Models;

public class Entrada
{
    [Required, StringLength(50)]
    [Display(Name = "Usuario")]
    public string Usuario { get; set; } = "";

    [Required, StringLength(128), DataType(DataType.Password)]
    [Display(Name = "Contraseña")]
    public string Contrasena { get; set; } = "";

    public string Motor { get; set; } = "";
}

public sealed class Registro : Entrada
{
    [Required, EmailAddress, StringLength(120)]
    public string Correo { get; set; } = "";

    [Required, StringLength(80)]
    public string Nombres { get; set; } = "";

    [Required, StringLength(80)]
    public string Apellidos { get; set; } = "";
}

