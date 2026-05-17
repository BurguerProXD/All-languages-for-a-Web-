program WebPascal;
uses sockets, sysutils;
var
  ServerSock, ClientSock: longint;
  Addr: TInetSockAddr;
  ClientAddr: TInetSockAddr;
  ClientAddrSize: longint;
  Resp: string;
begin
  ServerSock := fpSocket(AF_INET, SOCK_STREAM, 0);
  if ServerSock = -1 then halt(1);
  Addr.sin_family := AF_INET;
  Addr.sin_port := htons(8080);
  Addr.sin_addr.s_addr := htonl(INADDR_ANY);
  if fpBind(ServerSock, @Addr, sizeof(Addr)) = -1 then begin
    fpClose(ServerSock); halt(1);
  end;
  if fpListen(ServerSock, 1) = -1 then begin
    fpClose(ServerSock); halt(1);
  end;
  writeln('Listening on port 8080...');
  ClientAddrSize := sizeof(ClientAddr);
  ClientSock := fpAccept(ServerSock, @ClientAddr, @ClientAddrSize);
  if ClientSock = -1 then begin
    fpClose(ServerSock); halt(1);
  end;
  Resp := 'HTTP/1.1 200 OK'#13#10'Content-Type: text/html'#13#10'Content-Length: 255'#13#10#13#10'<!DOCTYPE html><html><head><title>Pascal</title></head><body style="background-color:blue;color:white;"><h1>Pascal</h1><button onclick="alert(''¡Hola desde Pascal!'')">Saludar</button></body></html>';
  fpSend(ClientSock, @Resp[1], length(Resp), 0);
  fpClose(ClientSock);
  fpClose(ServerSock);
end.
