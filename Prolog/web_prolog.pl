:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).

:- http_handler(root(.), serve_page, []).

serve_page(_Request) :-
    format('Content-type: text/html~n~n'),
    format('<!DOCTYPE html><html><head><title>Prolog</title></head><body style="background-color:blue;color:white;"><h1>Prolog</h1><button onclick="alert(\'¡Hola desde Prolog!\')">Saludar</button></body></html>'),
    http_stop_server(current, []).

main :-
    http_server(http_dispatch, [port(8080)]).
