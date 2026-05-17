const express = require('express');
const app = express();
const L = 'Node.js con Express';
app.get('/', (req, res) => res.send(`<!DOCTYPE html><html lang="es"><head><meta charset="UTF-8"><title>Web en ${L}</title>
<style>body{margin:0;height:100vh;background:#2196F3;display:flex;flex-direction:column;justify-content:center;align-items:center;color:white;font-family:sans-serif}button{padding:10px 20px;font-size:18px;cursor:pointer}</style></head>
<body><h1>Esta web está hecha en ${L}</h1><button onclick="alert('¡Hola desde ${L}!')">Haz clic</button></body></html>`));
app.listen(3000, () => console.log('http://localhost:3000'));
