<p align="center">
  <img src="assets/logo.svg" alt="Logo do ARA 359" width="180">
</p>

<h1 align="center">ARA 359 — Teoria de Ramsey e geometria discreta em Smalltalk</h1>

<p align="center"><em>"Ordem, queira ou não."</em></p>

<p align="center">
  <img src="assets/print.png" alt="Terminal executando o demo do ARA 359" width="820">
</p>

<p align="center">
  <img src="assets/demo.gif" alt="Animação do demo do ARA 359" width="820">
</p>

Agente de **teoria de Ramsey e geometria discreta** da família ARA,
de **allyxzs**, escrito em **Smalltalk** (GNU Smalltalk) sem
dependências externas, com harness de testes próprio.

Colora as arestas de um grafo completo de vermelho e azul, do jeito
que quiser. A partir de certo tamanho, um triângulo de uma cor só
aparece — não por azar, por necessidade. É esse o espírito da
teoria de Ramsey: estrutura grande o bastante não consegue evitar
padrão. Este agente reúne os casos clássicos pequenos e confere
cada um por busca exaustiva ou backtracking com poda — sem
amostragem, sem chute, tudo determinístico.

## O que ele calcula

- **Ramsey R(3,3) = 6**: o K5 com ciclo vermelho e cordas azuis não
  tem triângulo monocromático (só 12 das 1.024 colorações escapam);
  das 32.768 colorações do K6, **nenhuma** escapa — enumeradas uma
  a uma.
- **Ramsey R(3,4) = 9**: exibe uma coloração do K8 sem triângulo
  vermelho e sem K4 azul (todos os graus vermelhos iguais a 3) e
  prova que o K9 força por um argumento de paridade: grau vermelho
  ≤ 3 (os vizinhos vermelhos formam clique azul), grau azul ≤ 5
  (porque R(3,3) = 6); 3 + 5 = 8 obrigaria grau vermelho 3 em todos
  os 9 vértices, soma 27, ímpar — impossível.
- **van der Waerden W(2,3) = 9**: `{1..8}` colorido `AABBAABB` sem
  progressão aritmética de 3 termos monocromática; em `{1..9}` a
  busca esgota e nenhuma coloração escapa.
- **Schur S(2) = 5 e S(3) = 14**: `{1..4}` em 2 cores (`ABBA`) e
  `{1..13}` em 3 cores (`ABBACCACCABBA`) sem `x + y = z`
  monocromático; 5 e 14 forçam, por backtracking completo.
- **Erdős–Szekeres**: `2, 1, 4, 3` escapa de subsequência monótona
  de tamanho 3, mas toda permutação de 5 elementos tem uma — as
  120 são conferidas.
- **Sylvester–Gallai**: a grade 3×3 determina 20 retas, 12 delas
  ordinárias (exatamente 2 pontos); o plano de Fano tem 7 retas de
  3 pontos e nenhuma ordinária — por isso não se realiza no plano
  euclidiano.
- **Sem três colineares**: máximo de **6** pontos na grade 3×3 e
  **8** na 4×4, por busca de subconjuntos em ordem decrescente.
- **Cap sets**: máximo de **4** em `(Z/3)^2` e **9** em `(Z/3)^3`
  (cap de 10 não existe), por backtracking com pontos proibidos —
  os terceiros pontos das retas já formadas.

<p align="center">
  <img src="assets/grafico.svg" alt="K5 sem triângulo monocromático e K6 forçando um, em ficha de catálogo" width="760">
</p>

## Demonstração

```
$ ./bin/ara359 demo
ARA 359 — Teoria de Ramsey e geometria discreta em Smalltalk
"Ordem, queira ou não."

== Ramsey R(3,3) = 6 ==
  K5 (ciclo vermelho, cordas azuis): triângulos monocromáticos = 0
  colorações de K5 sem triângulo monocromático: 12 de 1024
  colorações de K6 sem triângulo monocromático: 0 de 32768 (todas forçam)

== Ramsey R(3,4) = 9 ==
  K8: triângulos vermelhos = 0, K4 azuis = 0
  graus vermelhos em K8: {3, 3, 3, 3, 3, 3, 3, 3}
  K9 força: grau vermelho <= 3 (vizinhos = clique azul)
  e grau azul <= 5 (R(3,3) = 6); 3 + 5 = 8 daria soma 27, ímpar.

== van der Waerden W(2,3) = 9 ==
  {1..8} sem PA3 monocromática: AABBAABB
  {1..9}: busca esgota, nenhuma coloração escapa

== Schur S(2) = 5, S(3) = 14 ==
  {1..4} em 2 cores sem x+y=z monocromático: ABBA
  {1..13} em 3 cores: ABBACCACCABBA
  5 (2 cores) e 14 (3 cores) forçam, por busca completa

== Erdős–Szekeres ==
  2, 1, 4, 3: maior subsequência monótona = 2
  toda permutação de 5 tem monótona de tamanho 3 (120 conferidas)

== Sylvester–Gallai e colineares ==
  grade 3x3: retas determinadas = 20, ordinárias (2 pontos) = 12
  plano de Fano: 7 retas de 3 pontos, ordinárias = 0 (não é euclidiano)
  máximo sem três colineares na grade 3x3: 6 pontos {(0 0 ), (0 1 ), (1 0 ), (1 2 ), (2 1 ), (2 2 )}

== Cap sets em (Z/3)^d ==
  (Z/3)^2: cap máximo = 4, ex. {0, 1, 3, 4}
  (Z/3)^3: cap máximo = 9, ex. {0, 1, 3, 4, 9, 10, 14, 17, 23}
  cap de 10 em (Z/3)^3 não existe (backtracking com poda)
```

## Comandos

```
./bin/ara359 --version     # ARA 359 1.0.0
./bin/ara359 demo          # demonstração completa
./bin/ara359 ramsey        # R(3,3) = 6 e R(3,4) = 9
./bin/ara359 vdw           # van der Waerden W(2,3) = 9
./bin/ara359 schur 3       # Schur (2 ou 3 cores)
./bin/ara359 erdos         # Erdős–Szekeres
./bin/ara359 gallai        # Sylvester–Gallai e plano de Fano
./bin/ara359 colineares    # máximo sem três colineares
./bin/ara359 cap 3         # cap sets em (Z/3)^d (d = 2 ou 3)
./bin/ara359 serve         # web local em http://127.0.0.1:3590/
```

## Interface web

`./bin/ara359 serve [--port 3590]` sobe um servidor mínimo ouvindo
**só em 127.0.0.1**. A página é uma ficha de catálogo de biblioteca
— papel creme pautado, tinta, carimbo — com o catálogo de
resultados e um formulário de consulta: escolha o problema e o
parâmetro, e a resposta da API aparece como ficha preenchida à
máquina.

- `/` — a ficha, com gráfico e formulário;
- `/api/ramsey?n=6` — colorações de K_n sem triângulo
  monocromático (`n` = 5 ou 6);
- `/api/vdw` — W(2,3) e a coloração de `{1..8}`;
- `/api/schur?cores=3` — número de Schur e coloração (`cores` = 2
  ou 3);
- `/api/cap?d=3` — cap máximo em `(Z/3)^d` (`d` = 2 ou 3);
- `/api/grade?n=3` — retas determinadas/ordinárias e máximo sem
  três colineares (`n` = 3 ou 4);
- `/api/grafico.svg` — o gráfico acima.

Parâmetros inválidos respondem **400**, rotas desconhecidas **404**
e métodos diferentes de GET **405**.

O GNU Smalltalk base não traz sockets TCP, então um despachante
mínimo em Python (só biblioteca padrão, `src/web.py`) entrega as
respostas; página, gráfico e todos os cálculos são gerados pelo
código Smalltalk.

## Como rodar

Requer o **GNU Smalltalk** (`gst`):

```
sudo apt-get install -y gnu-smalltalk
./bin/ara359 demo
make test      # roda os testes
make grafico   # regenera assets/grafico.svg
```

O lançador acha o `gst` em `$GST`, em `~/smalltalk` (instalação
extraída em home) ou no PATH.

## Estrutura

```
bin/ara359          lançador (acha o gst; serve/test inclusos)
src/ramsey.st       núcleo: Ramsey, vdW, Schur, ES, Gallai, caps
src/demo.st         demonstração determinística
src/svg.st          grafico.svg gerado à mão pelo código
src/pagina.st       página web (ficha de catálogo)
src/main.st         ponto de entrada, CLI e API JSON
src/web.py          despachante HTTP mínimo (stdlib, 127.0.0.1)
tests/testes.st     harness próprio de testes
tools/make_gifs.py  gera assets/demo.gif e assets/print.png
assets/             logo.svg, grafico.svg, demo.gif, print.png
```

## Licença

MIT — veja [LICENSE](LICENSE). Projeto de **allyxzs**, família ARA.
