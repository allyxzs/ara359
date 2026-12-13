"main.st - ponto de entrada e CLI do ARA 359."
"Carrega o nucleo a partir de ARA359_HOME (o lancador define)."

| home |
home := Smalltalk getenv: 'ARA359_HOME'.
home isNil ifTrue: [ home := '.' ].
FileStream fileIn: home , '/src/ramsey.st'.
FileStream fileIn: home , '/src/svg.st'.
FileStream fileIn: home , '/src/demo.st'.
FileStream fileIn: home , '/src/pagina.st'.

Object subclass: Cli359 [

    Cli359 class >> ajuda [
        Transcript
            show: 'ARA 359 — Teoria de Ramsey e geometria discreta em Smalltalk'; cr;
            show: 'Uso: ./bin/ara359 <comando> [argumentos]'; cr;
            show: 'Comandos:'; cr;
            show: '  --version     mostra a versão'; cr;
            show: '  demo          demonstração determinística'; cr;
            show: '  ramsey        R(3,3) = 6 e R(3,4) = 9'; cr;
            show: '  vdw           van der Waerden W(2,3) = 9'; cr;
            show: '  schur [cores] Schur S(2) = 5, S(3) = 14'; cr;
            show: '  erdos         Erdős–Szekeres'; cr;
            show: '  gallai        Sylvester–Gallai e plano de Fano'; cr;
            show: '  colineares    máximo sem três colineares (3x3 e 4x4)'; cr;
            show: '  cap [d]       cap sets em (Z/3)^d'; cr;
            show: '  serve [--port 3590]  interface web em 127.0.0.1'; cr.
        ^1
    ]

    Cli359 class >> inteiro: texto padrao: padrao [
        | n |
        texto isNil ifTrue: [ ^padrao ].
        n := texto asInteger.
        (n printString = texto or: [ texto = '0' ]) ifFalse: [ ^nil ].
        ^n
    ]

    Cli359 class >> executar: args [
        | comando resto |
        args size < 1 ifTrue: [ ^self ajuda ].
        comando := args at: 1.
        resto := args copyFrom: 2 to: args size.

        comando = '--version' ifTrue: [
            Transcript show: 'ARA 359 1.0.0'; cr. ^0 ].
        comando = 'demo' ifTrue: [
            Transcript show: Demo359 texto. ^0 ].
        comando = 'grafico' ifTrue: [
            Transcript show: Svg359 grafico. ^0 ].
        comando = 'pagina' ifTrue: [
            Transcript show: Pagina359 html. ^0 ].

        comando = 'ramsey' ifTrue: [
            Transcript
                show: 'R(3,3) = 6: K5 escapa (ciclo vermelho, cordas azuis), K6 força'; cr;
                show: '  colorações de K5 sem triângulo monocromático: ';
                show: (Ramsey359 coloracoesSemTrianguloMono: 5) printString; cr;
                show: '  colorações de K6 sem triângulo monocromático: ';
                show: (Ramsey359 coloracoesSemTrianguloMono: 6) printString; cr;
                show: 'R(3,4) = 9: K8 admite (triângulos vermelhos = ';
                show: (Ramsey359 triangulosVermelhos: 8 vermelhas: Ramsey359 k8Vermelhas) printString;
                show: ', K4 azuis = ';
                show: (Ramsey359 cliquesAzuis: 8 vermelhas: Ramsey359 k8Vermelhas tamanho: 4) printString;
                show: '), K9 força por paridade'; cr.
            ^0 ].

        comando = 'vdw' ifTrue: [
            Transcript
                show: 'W(2,3) = 9'; cr;
                show: '  {1..8} sem PA3 monocromática: ';
                show: (Ramsey359 coresTexto: (Ramsey359 coloracaoSemPA3: 8)); cr;
                show: '  {1..9}: nenhuma coloração escapa (busca completa)'; cr.
            ^0 ].

        comando = 'schur' ifTrue: [
            | cores n cor |
            cores := self inteiro: (resto at: 1 ifAbsent: [ nil ]) padrao: 2.
            (cores = 2 or: [ cores = 3 ]) ifFalse: [ ^self ajuda ].
            n := cores = 2 ifTrue: [ 4 ] ifFalse: [ 13 ].
            cor := Ramsey359 coloracaoSchur: n cores: cores.
            Transcript
                show: 'S('; show: cores printString; show: ') = ';
                show: (n + 1) printString; cr;
                show: '  {1..'; show: n printString; show: '} sem x+y=z monocromático: ';
                show: (Ramsey359 coresTexto: cor); cr.
            ^0 ].

        comando = 'erdos' ifTrue: [
            | ok |
            ok := true.
            (Ramsey359 permutacoes: #(1 2 3 4 5)) do: [ :p |
                (Ramsey359 maiorMonotona: p) < 3 ifTrue: [ ok := false ] ].
            Transcript
                show: 'Erdős–Szekeres: (3-1)(3-1)+1 = 5'; cr;
                show: '  2, 1, 4, 3 escapa: maior monótona = ';
                show: (Ramsey359 maiorMonotona: #(2 1 4 3)) printString; cr;
                show: '  toda permutação de 5 tem monótona de 3: ';
                show: (ok ifTrue: [ 'sim (120 conferidas)' ] ifFalse: [ 'NÃO' ]); cr.
            ^0 ].

        comando = 'gallai' ifTrue: [
            | grade3 |
            grade3 := Ramsey359 grade: 3.
            Transcript
                show: 'Sylvester–Gallai: conjunto finito não colinear tem reta ordinária'; cr;
                show: '  grade 3x3: retas = ';
                show: (Ramsey359 retasDe: grade3) size printString;
                show: ', ordinárias = ';
                show: (Ramsey359 retasOrdinarias: grade3) printString; cr;
                show: '  plano de Fano: 7 retas de 3 pontos, ordinárias = 0'; cr;
                show: '  (o Fano não se realiza no plano euclidiano)'; cr.
            ^0 ].

        comando = 'colineares' ifTrue: [
            | m3 m4 |
            m3 := Ramsey359 maximoSemTresColineares: 3.
            m4 := Ramsey359 maximoSemTresColineares: 4.
            Transcript
                show: 'Máximo sem três colineares:'; cr;
                show: '  grade 3x3: '; show: (m3 at: 1) printString;
                show: ' pontos '; show: (Ramsey359 listaTexto: (m3 at: 2)); cr;
                show: '  grade 4x4: '; show: (m4 at: 1) printString;
                show: ' pontos '; show: (Ramsey359 listaTexto: (m4 at: 2)); cr.
            ^0 ].

        comando = 'cap' ifTrue: [
            | d alvo cap |
            d := self inteiro: (resto at: 1 ifAbsent: [ nil ]) padrao: 3.
            (d = 2 or: [ d = 3 ]) ifFalse: [ ^self ajuda ].
            alvo := d = 2 ifTrue: [ 4 ] ifFalse: [ 9 ].
            cap := Ramsey359 capDeTamanho: alvo dimensao: d.
            Transcript
                show: 'Cap máximo em (Z/3)^'; show: d printString;
                show: ' = '; show: alvo printString; cr;
                show: '  exemplo (códigos em base 3): ';
                show: (Ramsey359 listaTexto: cap); cr;
                show: '  cap de '; show: (alvo + 1) printString;
                show: ' não existe (backtracking com poda)'; cr.
            ^0 ].

        " ----- API JSON (a interface web despacha para ca) ----- "

        comando = 'api-ramsey' ifTrue: [
            | n sem |
            n := self inteiro: (resto at: 1 ifAbsent: [ nil ]) padrao: 6.
            (n = 5 or: [ n = 6 ]) ifFalse: [ ^self ajuda ].
            sem := Ramsey359 coloracoesSemTrianguloMono: n.
            Transcript
                show: '{"n":'; show: n printString;
                show: ',"coloracoes":'; show: ((1 bitShift: (n * (n - 1) // 2))) printString;
                show: ',"sem_triangulo_monocromatico":'; show: sem printString;
                show: ',"ramsey_3_3":6}'; cr.
            ^0 ].

        comando = 'api-vdw' ifTrue: [
            Transcript
                show: '{"w_2_3":9,"coloracao_1_a_8":"';
                show: (Ramsey359 coresTexto: (Ramsey359 coloracaoSemPA3: 8));
                show: '","forca_em":9}'; cr.
            ^0 ].

        comando = 'api-schur' ifTrue: [
            | cores n |
            cores := self inteiro: (resto at: 1 ifAbsent: [ nil ]) padrao: 2.
            (cores = 2 or: [ cores = 3 ]) ifFalse: [ ^self ajuda ].
            n := cores = 2 ifTrue: [ 4 ] ifFalse: [ 13 ].
            Transcript
                show: '{"cores":'; show: cores printString;
                show: ',"schur":'; show: (n + 1) printString;
                show: ',"coloracao":"';
                show: (Ramsey359 coresTexto: (Ramsey359 coloracaoSchur: n cores: cores));
                show: '"}'; cr.
            ^0 ].

        comando = 'api-cap' ifTrue: [
            | d alvo cap sb |
            d := self inteiro: (resto at: 1 ifAbsent: [ nil ]) padrao: 3.
            (d = 2 or: [ d = 3 ]) ifFalse: [ ^self ajuda ].
            alvo := d = 2 ifTrue: [ 4 ] ifFalse: [ 9 ].
            cap := Ramsey359 capDeTamanho: alvo dimensao: d.
            sb := WriteStream on: String new.
            cap keysAndValuesDo: [ :i :x |
                i > 1 ifTrue: [ sb nextPutAll: ',' ].
                sb nextPutAll: x printString ].
            Transcript
                show: '{"dimensao":'; show: d printString;
                show: ',"cap_maximo":'; show: alvo printString;
                show: ',"exemplo_codigos_base3":['; show: sb contents;
                show: ']}'; cr.
            ^0 ].

        comando = 'api-grade' ifTrue: [
            | n grade maximo |
            n := self inteiro: (resto at: 1 ifAbsent: [ nil ]) padrao: 3.
            (n = 3 or: [ n = 4 ]) ifFalse: [ ^self ajuda ].
            grade := Ramsey359 grade: n.
            maximo := Ramsey359 maximoSemTresColineares: n.
            Transcript
                show: '{"grade":'; show: n printString;
                show: ',"retas_determinadas":';
                show: (Ramsey359 retasDe: grade) size printString;
                show: ',"retas_ordinarias":';
                show: (Ramsey359 retasOrdinarias: grade) printString;
                show: ',"maximo_sem_tres_colineares":';
                show: (maximo at: 1) printString;
                show: '}'; cr.
            ^0 ].

        ^self ajuda
    ]
]

ObjectMemory quit: (Cli359 executar: Smalltalk arguments)
