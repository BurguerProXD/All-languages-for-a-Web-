import Network.Socket
import System.IO
import Control.Exception

main :: IO ()
main = do
    let port = 8080
    addr <- head <$> getAddrInfo Nothing (Just "127.0.0.1") (Just (show port))
    sock <- socket (addrFamily addr) Stream defaultProtocol
    setSocketOption sock ReuseAddr 1
    bind sock (addrAddress addr)
    listen sock 1
    putStrLn $ "Listening on port " ++ show port ++ "..."
    (client, _) <- accept sock
    hdl <- socketToHandle client ReadWriteMode
    hPutStr hdl response
    hClose hdl
    close sock

response :: String
response = "HTTP/1.1 200 OK\r\nContent-Type: text/html\r\nContent-Length: 255\r\n\r\n<!DOCTYPE html><html><head><title>Haskell</title></head><body style='background-color:blue;color:white;'><h1>Haskell</h1><button onclick=\"alert('¡Hola desde Haskell!')\">Saludar</button></body></html>"
