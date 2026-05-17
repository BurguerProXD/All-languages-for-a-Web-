var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();
string L = "C# (ASP.NET Minimal API)";
app.MapGet("/", () => $@"<!DOCTYPE html><html lang=""es""><head><meta charset=""UTF-8""><title>Web en {L}</title>
<style>body{{margin:0;height:100vh;background:#2196F3;display:flex;flex-direction:column;justify-content:center;align-items:center;color:white;font-family:sans-serif}}button{{padding:10px 20px;font-size:18px;cursor:pointer}}</style></head>
<body><h1>Esta web está hecha en {L}</h1><button onclick=""alert('¡Hola desde {L}!')"">Haz clic</button></body></html>");
app.Run();
