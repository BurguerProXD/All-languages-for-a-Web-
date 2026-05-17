#!/bin/bash
L="Bash con netcat"
while true; do
  echo -e "HTTP/1.1 200 OK\r\nContent-Type: text/html\r\n\r\n<!DOCTYPE html><html lang=\"es\"><head><meta charset=\"UTF-8\"><title>Web en $L</title><style>body{margin:0;height:100vh;background:#2196F3;display:flex;flex-direction:column;justify-content:center;align-items:center;color:white;font-family:sans-serif}button{padding:10px 20px;font-size:18px;cursor:pointer}</style></head><body><h1>Esta web está hecha en $L</h1><button onclick=\"alert('¡Hola desde $L!')\">Haz clic</button></body></html>" | nc -l -p 8080 -q 1
done
