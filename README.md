# Web en cada lenguaje

![Version](https://img.shields.io/badge/version-1.0.0-blue?style=for-the-badge)
![Lenguajes](https://img.shields.io/badge/lenguajes-24-2196F3?style=for-the-badge)
![Dificultad máxima](https://img.shields.io/badge/dificultad%20m%C3%A1xima-301%2F300-red?style=for-the-badge)

Implementación de la misma página web estándar utilizando la mayor variedad posible de lenguajes de programación. El objetivo es analizar cómo cada ecosistema resuelve una tarea idéntica, desde los lenguajes más accesibles hasta aquellos considerados esotéricos.

## Interfaz común

Todas las versiones comparten un diseño idéntico:

- Fondo de color azul (`#2196F3`).
- Texto centrado indicando el lenguaje utilizado.
- Un botón que muestra un mensaje emergente al ser presionado.

La única diferencia radica en el código fuente que genera o sirve dicha interfaz.

---

## Lenguajes incluidos

| # | Lenguaje | Archivo principal | Dificultad | Estado |
|---|----------|------------------|:----------:|:------:|
| 1 | HTML, CSS y JavaScript | [`html/index.html`](html/index.html) | 1/300 | Completo |
| 2 | PHP | [`php/index.php`](php/index.php) | 25/300 | Completo |
| 3 | Python (Flask) | [`python-flask/app.py`](python-flask/app.py) | 30/300 | Completo |
| 4 | Node.js (Express) | [`node-express/server.js`](node-express/server.js) | 25/300 | Completo |
| 5 | Ruby (Sinatra) | [`ruby-sinatra/app.rb`](ruby-sinatra/app.rb) | 35/300 | Completo |
| 6 | Python (NiceGUI) | [`python-nicegui/main.py`](python-nicegui/main.py) | 40/300 | Completo |
| 7 | Go (net/http) | [`go/main.go`](go/main.go) | 80/300 | Completo |
| 8 | Java (Vaadin) | [`java-vaadin/MainView.java`](java-vaadin/MainView.java) | 85/300 | Requiere proyecto |
| 9 | Rust (Yew) | [`rust-yew/lib.rs`](rust-yew/lib.rs) | 180/300 | Requiere compilación |
| 10 | C# (ASP.NET Minimal API) | [`csharp-minimal-api/Program.cs`](csharp-minimal-api/Program.cs) | 85/300 | Completo |
| 11 | C++ (Drogon) | [`cpp-drogon/main.cc`](cpp-drogon/main.cc) | 220/300 | Requiere build |
| 12 | Bash (netcat) | [`bash-nc/server.sh`](bash-nc/server.sh) | 200/300 | Completo |
| 13 | Brainfuck | [`brainfuck/hello.bf`](brainfuck/hello.bf) | 300/300 | Muestra un "Hola mundo" |
| 14 | Malbolge | [`malbolge/hola.mal`](malbolge/hola.mal) | 301/300 | No funcional |
|etc | COBOL, Ada, Pascal, Haskell, Erlang, Prolog, Common Lisp, C y Assembly (x86_64 Linux)
La escala de dificultad es subjetiva y toma en cuenta la complejidad del lenguaje, la configuración necesaria y la facilidad para generar contenido web.

---

## Cómo ejecutar cada versión

Cada carpeta contiene el código necesario junto con instrucciones en los comentarios del archivo principal. A continuación se indican los comandos esenciales para los entornos más habituales:

- **HTML**: Abrir `index.html` en cualquier navegador.
- **PHP**: `php -S localhost:8000` dentro de la carpeta `php`.
- **Python (Flask)**: `pip install flask && python app.py`.
- **Node.js (Express)**: `npm install express && node server.js`.
- **Ruby (Sinatra)**: `gem install sinatra && ruby app.rb`.
- **Python (NiceGUI)**: `pip install nicegui && python main.py`.
- **Go**: `go run main.go`.
- **C#**: `dotnet run` dentro de un proyecto creado con `dotnet new web`.
- **Bash**: `bash server.sh` (requiere `nc` instalado).

Los lenguajes marcados como "Requiere proyecto" o "Requiere compilación" necesitan un entorno de desarrollo más completo (Maven, Cargo, CMake, etc.). Se recomienda consultar la documentación oficial del framework correspondiente.

---

## Escala de dificultad
