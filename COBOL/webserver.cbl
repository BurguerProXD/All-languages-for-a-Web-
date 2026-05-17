       IDENTIFICATION DIVISION.
       PROGRAM-ID. webserver.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 SOCKET-FD PIC S9(9) COMP-5.
       01 CLIENT-FD PIC S9(9) COMP-5.
       01 PORT-ADDR.
          05 PORT-FAMILY PIC S9(5) COMP-5 VALUE 2.
          05 PORT-NUMBER PIC 9(4) COMP-5 VALUE 8080.
          05 PORT-ADDRESS PIC X(8) VALUE X"00000000".
          05 PORT-ZERO PIC X(8) VALUE X"0000000000000000".
       01 CLIENT-ADDR.
          05 CLIENT-FAMILY PIC S9(5) COMP-5.
          05 CLIENT-PORT PIC 9(4) COMP-5.
          05 CLIENT-ADDRESS PIC X(8).
          05 CLIENT-ZERO PIC X(8).
       01 REQUEST-BUFFER PIC X(1024).
       01 WS-RESPONSE PIC X(323).
       01 WS-SEND PIC S9(9) COMP-5.
       01 WS-ACCEPT PIC S9(9) COMP-5.
       01 WS-RECV PIC S9(9) COMP-5.
       01 WS-CLOSE PIC S9(9) COMP-5.

       PROCEDURE DIVISION.
       MAIN.
           CALL "C$SOCKET" USING SOCKET-FD PORT-ADDR
           IF SOCKET-FD < 0
               DISPLAY "Error creating socket"
               STOP RUN
           END-IF
           CALL "C$LISTEN" USING SOCKET-FD 1
           DISPLAY "Listening on port 8080..."
           CALL "C$ACCEPT" USING SOCKET-FD CLIENT-ADDR CLIENT-FD
           IF CLIENT-FD < 0
               DISPLAY "Accept failed"
               CALL "C$CLOSE" USING SOCKET-FD
               STOP RUN
           END-IF
           CALL "C$RECV" USING CLIENT-FD REQUEST-BUFFER 1024 0
           STRING
               "HTTP/1.1 200 OK" X"0D0A"
               "Content-Type: text/html" X"0D0A"
               "Content-Length: 255" X"0D0A"
               X"0D0A"
               "<!DOCTYPE html><html><head><title>COBOL</title></head><body style='background-color:blue;color:white;'><h1>COBOL</h1><button onclick=""alert('¡Hola desde COBOL!')"">Saludar</button></body></html>"
               INTO WS-RESPONSE
           END-STRING
           CALL "C$SEND" USING CLIENT-FD WS-RESPONSE 323 0
           CALL "C$CLOSE" USING CLIENT-FD
           CALL "C$CLOSE" USING SOCKET-FD
           STOP RUN.
