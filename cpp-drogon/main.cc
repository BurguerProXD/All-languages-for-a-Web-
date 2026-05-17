#include <drogon/drogon.h>
using namespace drogon;
int main() {
    app().registerHandler("/", [](const HttpRequestPtr&, std::function<void(const HttpResponsePtr&)> &&callback) {
        std::string L = "C++ (Drogon)";
        auto resp = HttpResponse::newHttpResponse();
        resp->setBody("<!DOCTYPE html>... (HTML con el string L)...</html>"); // completar
        callback(resp);
    });
    app().addListener("0.0.0.0", 8080).run();
}
