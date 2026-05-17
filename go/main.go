package main
import ("fmt"; "net/http")
func main() {
    L := "Go (net/http)"
    http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
        fmt.Fprintf(w, `<!DOCTYPE html><html lang="es"><head><meta charset="UTF-8"><title>Web en %s</title>
        <style>body{margin:0;height:100vh;background:#2196F3;display:flex;flex-direction:column;justify-content:center;align-items:center;color:white;font-family:sans-serif}button{padding:10px 20px;font-size:18px;cursor:pointer}</style></head>
        <body><h1>Esta web está hecha en %s</h1><button onclick="alert('¡Hola desde %s!')">Haz clic</button></body></html>`, L, L, L)
    })
    http.ListenAndServe(":8080", nil)
}
