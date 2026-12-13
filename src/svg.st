"svg.st - grafico.svg gerado a mao pelo codigo Smalltalk."
"Identidade: ficha de catalogo de biblioteca - papel creme pautado,"
"tinta marrom-preta, carimbo vermelho, sem efeitos."

Object subclass: Svg359 [

    Svg359 class >> fmt: x [
        | inteiro decimo sinal |
        sinal := x < 0 ifTrue: [ '-' ] ifFalse: [ '' ].
        inteiro := x abs floor.
        decimo := ((x abs - inteiro) * 10) rounded.
        decimo = 10 ifTrue: [ inteiro := inteiro + 1. decimo := 0 ].
        ^sinal , inteiro printString , '.' , decimo printString
    ]

    "Vertices de poligono regular, primeiro no topo."
    Svg359 class >> poligono: n centroX: cx centroY: cy raio: r [
        | pts pi |
        pi := Float pi.
        pts := Array new: n.
        0 to: n - 1 do: [ :i |
            | ang |
            ang := (2 * pi * i / n) - (pi / 2).
            pts at: i + 1 put: (Array
                with: cx + (r * ang cos)
                with: cy + (r * ang sin)) ].
        ^pts
    ]

    Svg359 class >> linha: sb de: p para: q cor: cor largura: larg tracejado: tracejado [
        sb nextPutAll: '  <line x1="'; nextPutAll: (self fmt: (p at: 1));
            nextPutAll: '" y1="'; nextPutAll: (self fmt: (p at: 2));
            nextPutAll: '" x2="'; nextPutAll: (self fmt: (q at: 1));
            nextPutAll: '" y2="'; nextPutAll: (self fmt: (q at: 2));
            nextPutAll: '" stroke="'; nextPutAll: cor;
            nextPutAll: '" stroke-width="'; nextPutAll: larg printString; nextPutAll: '"'.
        tracejado ifTrue: [ sb nextPutAll: ' stroke-dasharray="5 4"' ].
        sb nextPutAll: '/>'; nextPut: Character nl.
    ]

    Svg359 class >> vertice: sb em: p rotulo: rotulo [
        sb nextPutAll: '  <circle cx="'; nextPutAll: (self fmt: (p at: 1));
            nextPutAll: '" cy="'; nextPutAll: (self fmt: (p at: 2));
            nextPutAll: '" r="13" fill="#f7f1de" stroke="#2b2118" stroke-width="2"/>';
            nextPut: Character nl.
        sb nextPutAll: '  <text x="'; nextPutAll: (self fmt: (p at: 1));
            nextPutAll: '" y="'; nextPutAll: (self fmt: (p at: 2) + 5);
            nextPutAll: '" fill="#2b2118" font-family="Courier New, monospace" font-size="15" font-weight="bold" text-anchor="middle">';
            nextPutAll: rotulo printString; nextPutAll: '</text>'; nextPut: Character nl.
    ]

    Svg359 class >> grafico [
        | sb k5 k6 vermelhas5 |
        sb := WriteStream on: String new.
        sb nextPutAll: '<svg xmlns="http://www.w3.org/2000/svg" width="760" height="420" viewBox="0 0 760 420">'; nextPut: Character nl.
        sb nextPutAll: '  <rect width="760" height="420" fill="#f7f1de"/>'; nextPut: Character nl.
        "pautas da ficha"
        70 to: 400 by: 28 do: [ :y |
            sb nextPutAll: '  <line x1="24" y1="'; nextPutAll: y printString;
                nextPutAll: '" x2="736" y2="'; nextPutAll: y printString;
                nextPutAll: '" stroke="#d8c9a3" stroke-width="1"/>'; nextPut: Character nl ].
        sb nextPutAll: '  <rect x="12" y="12" width="736" height="396" fill="none" stroke="#2b2118" stroke-width="2"/>'; nextPut: Character nl.
        sb nextPutAll: '  <text x="380" y="44" fill="#2b2118" font-family="Georgia, serif" font-size="24" font-weight="bold" text-anchor="middle">Ordem, queira ou não</text>'; nextPut: Character nl.
        sb nextPutAll: '  <text x="205" y="82" fill="#2b2118" font-family="Courier New, monospace" font-size="14" text-anchor="middle">K5: ciclo vermelho, cordas azuis</text>'; nextPut: Character nl.
        sb nextPutAll: '  <text x="205" y="102" fill="#2b2118" font-family="Courier New, monospace" font-size="14" text-anchor="middle">nenhum triângulo monocromático</text>'; nextPut: Character nl.
        sb nextPutAll: '  <text x="555" y="82" fill="#2b2118" font-family="Courier New, monospace" font-size="14" text-anchor="middle">K6: toda 2-coloração força</text>'; nextPut: Character nl.
        sb nextPutAll: '  <text x="555" y="102" fill="#2b2118" font-family="Courier New, monospace" font-size="14" text-anchor="middle">um triângulo monocromático</text>'; nextPut: Character nl.

        "K5 a esquerda"
        k5 := self poligono: 5 centroX: 205 centroY: 245 raio: 105.
        vermelhas5 := Ramsey359 conjunto: Ramsey359 k5Vermelhas.
        (Ramsey359 arestasDe: 5) do: [ :e |
            | vermelha |
            vermelha := Ramsey359 vermelha: (e at: 1) com: (e at: 2) em: vermelhas5.
            self linha: sb de: (k5 at: (e at: 1) + 1) para: (k5 at: (e at: 2) + 1)
                cor: (vermelha ifTrue: [ '#b03a2e' ] ifFalse: [ '#31556e' ])
                largura: 3 tracejado: vermelha not ].
        0 to: 4 do: [ :i | self vertice: sb em: (k5 at: i + 1) rotulo: i ].

        "K6 a direita: mesma ideia, vertice 5 ligado em vermelho a 0 e 1"
        k6 := self poligono: 6 centroX: 555 centroY: 245 raio: 105.
        (Ramsey359 arestasDe: 6) do: [ :e |
            | i j vermelha |
            i := e at: 1. j := e at: 2.
            vermelha := ((j - i) = 1) or: [ i = 0 and: [ j = 5 ] ].
            self linha: sb de: (k6 at: i + 1) para: (k6 at: j + 1)
                cor: (vermelha ifTrue: [ '#b03a2e' ] ifFalse: [ '#31556e' ])
                largura: 2 tracejado: vermelha not ].
        "triangulo forcado 0-1-5 em destaque"
        self linha: sb de: (k6 at: 1) para: (k6 at: 2) cor: '#b03a2e' largura: 6 tracejado: false.
        self linha: sb de: (k6 at: 2) para: (k6 at: 6) cor: '#b03a2e' largura: 6 tracejado: false.
        self linha: sb de: (k6 at: 6) para: (k6 at: 1) cor: '#b03a2e' largura: 6 tracejado: false.
        0 to: 5 do: [ :i | self vertice: sb em: (k6 at: i + 1) rotulo: i ].

        "carimbo"
        sb nextPutAll: '  <g transform="rotate(-8 620 360)">'; nextPut: Character nl.
        sb nextPutAll: '  <rect x="540" y="338" width="170" height="40" fill="none" stroke="#b03a2e" stroke-width="3"/>'; nextPut: Character nl.
        sb nextPutAll: '  <text x="625" y="365" fill="#b03a2e" font-family="Courier New, monospace" font-size="19" font-weight="bold" text-anchor="middle">R(3,3) = 6</text>'; nextPut: Character nl.
        sb nextPutAll: '  </g>'; nextPut: Character nl.
        sb nextPutAll: '  <text x="40" y="392" fill="#2b2118" font-family="Courier New, monospace" font-size="13">ARA 359 — Teoria de Ramsey e geometria discreta em Smalltalk</text>'; nextPut: Character nl.
        sb nextPutAll: '</svg>'; nextPut: Character nl.
        ^sb contents
    ]
]
