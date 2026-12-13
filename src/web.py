#!/usr/bin/env python3
"""Despachante web do ARA 359 (só 127.0.0.1): o GNU Smalltalk base
não traz sockets TCP; página, gráfico e API são calculados pelo
núcleo Smalltalk (bin/ara359), aqui só entregamos as respostas."""
import os, subprocess, sys
from http.server import BaseHTTPRequestHandler, HTTPServer
from urllib.parse import urlparse, parse_qs

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
# rota -> (comando, parâmetro, padrão, valores válidos, tipo)
ROTAS = {
    "/": ("pagina", None, None, None, "text/html; charset=utf-8"),
    "/api/grafico.svg": ("grafico", None, None, None, "image/svg+xml; charset=utf-8"),
    "/api/ramsey": ("api-ramsey", "n", 6, (5, 6), "application/json; charset=utf-8"),
    "/api/vdw": ("api-vdw", None, None, None, "application/json; charset=utf-8"),
    "/api/schur": ("api-schur", "cores", 2, (2, 3), "application/json; charset=utf-8"),
    "/api/cap": ("api-cap", "d", 3, (2, 3), "application/json; charset=utf-8"),
    "/api/grade": ("api-grade", "n", 3, (3, 4), "application/json; charset=utf-8"),
}


def nucleo(*args):
    r = subprocess.run([os.path.join(RAIZ, "bin", "ara359"), *args],
                       capture_output=True, text=True, encoding="utf-8")
    return r.stdout


class Ficha(BaseHTTPRequestHandler):
    def responder(self, codigo, tipo, corpo):
        dados = corpo.encode("utf-8")
        self.send_response(codigo)
        self.send_header("Content-Type", tipo)
        self.send_header("Content-Length", str(len(dados)))
        self.end_headers()
        self.wfile.write(dados)

    def erro(self, codigo, mensagem):
        self.responder(codigo, "application/json; charset=utf-8",
                       '{"erro":"%s"}\n' % mensagem)

    def do_GET(self):
        url = urlparse(self.path)
        if url.path not in ROTAS:
            return self.erro(404, "rota não encontrada: " + url.path)
        comando, nome, padrao, validos, tipo = ROTAS[url.path]
        if nome is None:
            return self.responder(200, tipo, nucleo(comando))
        bruto = parse_qs(url.query).get(nome, [None])[0]
        try:
            valor = padrao if bruto is None else int(bruto)
        except ValueError:
            valor = None
        if valor not in validos:
            return self.erro(400, "use ?%s=%s" % (nome, " ou ".join(map(str, validos))))
        self.responder(200, tipo, nucleo(comando, str(valor)))

    def nao_get(self):
        self.erro(405, "método não permitido")

    do_POST = do_PUT = do_DELETE = do_PATCH = nao_get

    def log_message(self, *args):
        pass


if __name__ == "__main__":
    porta = int(sys.argv[1]) if len(sys.argv) > 1 else 3590
    print("ARA 359 ouvindo em http://127.0.0.1:%d/ (Ctrl+C para parar)" % porta)
    HTTPServer(("127.0.0.1", porta), Ficha).serve_forever()
