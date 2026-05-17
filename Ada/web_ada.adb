with GNAT.Sockets; use GNAT.Sockets;
with Ada.Text_IO;
procedure Web_Ada is
   Server_Socket, Client_Socket : Socket_Type;
   Address : Sock_Addr_Type;
   Channel : Stream_Access;
   Response : constant String :=
     "HTTP/1.1 200 OK" & CRLF &
     "Content-Type: text/html" & CRLF &
     "Content-Length: 255" & CRLF & CRLF &
     "<!DOCTYPE html><html><head><title>Ada</title></head><body style='background-color:blue;color:white;'><h1>Ada</h1><button onclick=""alert('¡Hola desde Ada!')"">Saludar</button></body></html>";
begin
   Create_Socket (Server_Socket);
   Set_Socket_Option (Server_Socket, Socket_Level, (Reuse_Address, True));
   Address.Addr := Inet_Addr ("127.0.0.1");
   Address.Port := 8080;
   Bind_Socket (Server_Socket, Address);
   Listen_Socket (Server_Socket);
   Ada.Text_IO.Put_Line ("Listening on port 8080...");
   Accept_Socket (Server_Socket, Client_Socket, Address);
   Channel := Stream (Client_Socket);
   String'Write (Channel, Response);
   Close_Socket (Client_Socket);
   Close_Socket (Server_Socket);
end Web_Ada;
