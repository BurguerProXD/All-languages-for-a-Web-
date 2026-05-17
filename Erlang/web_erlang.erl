-module(web_erlang).
-export([start/0]).

start() ->
    {ok, LSock} = gen_tcp:listen(8080, [binary, {packet, 0}, {reuseaddr, true}]),
    io:format("Listening on port 8080...~n"),
    {ok, Sock} = gen_tcp:accept(LSock),
    Response = "HTTP/1.1 200 OK\r\nContent-Type: text/html\r\nContent-Length: 255\r\n\r\n<!DOCTYPE html><html><head><title>Erlang</title></head><body style='background-color:blue;color:white;'><h1>Erlang</h1><button onclick=\"alert('¡Hola desde Erlang!')\">Saludar</button></body></html>",
    gen_tcp:send(Sock, Response),
    gen_tcp:close(Sock),
    gen_tcp:close(LSock).
