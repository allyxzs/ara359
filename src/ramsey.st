"Linguagem principal: Smalltalk."
"ramsey.st - nucleo do ARA 359: teoria de Ramsey e geometria discreta."
"Tudo exato, por busca com poda deterministica; nenhum ponto flutuante"
"nas contagens. Vertices sao 0..n-1; arestas, pares #(i j) com i<j."
"Uma 2-coloracao e dada pelo conjunto de arestas vermelhas; as demais"
"sao azuis."

Object subclass: Ramsey359 [

    " ---------- utilidades combinatorias ---------- "

    Ramsey359 class >> arestasDe: n [
        | r |
        r := OrderedCollection new.
        0 to: n - 2 do: [ :i |
            i + 1 to: n - 1 do: [ :j | r add: (Array with: i with: j) ] ].
        ^r asArray
    ]

    Ramsey359 class >> chave: i com: j [
        ^(i min: j) * 100 + (i max: j)
    ]

    Ramsey359 class >> conjunto: arestas [
        | s |
        s := Set new.
        arestas do: [ :e | s add: (self chave: (e at: 1) com: (e at: 2)) ].
        ^s
    ]

    Ramsey359 class >> vermelha: i com: j em: conjunto [
        ^conjunto includes: (self chave: i com: j)
    ]

    "Triangulos monocromaticos de uma coloracao de K_n."
    Ramsey359 class >> triangulosMono: n vermelhas: arestas [
        | conj total |
        conj := self conjunto: arestas.
        total := 0.
        0 to: n - 3 do: [ :i |
            i + 1 to: n - 2 do: [ :j |
                j + 1 to: n - 1 do: [ :k |
                    | a b c |
                    a := self vermelha: i com: j em: conj.
                    b := self vermelha: i com: k em: conj.
                    c := self vermelha: j com: k em: conj.
                    ((a and: [ b and: [ c ] ]) or: [ a not and: [ b not and: [ c not ] ] ])
                        ifTrue: [ total := total + 1 ] ] ] ].
        ^total
    ]

    "Cliques azuis de tamanho t (todas as arestas azuis)."
    Ramsey359 class >> cliquesAzuis: n vermelhas: arestas tamanho: t [
        | conj total |
        conj := self conjunto: arestas.
        total := 0.
        (self combinacoes: (0 to: n - 1) asArray tamanho: t) do: [ :grupo |
            | ok |
            ok := true.
            grupo do: [ :i |
                grupo do: [ :j |
                    (i < j and: [ self vermelha: i com: j em: conj ])
                        ifTrue: [ ok := false ] ] ].
            ok ifTrue: [ total := total + 1 ] ].
        ^total
    ]

    Ramsey359 class >> combinacoes: lista tamanho: t [
        | r |
        r := OrderedCollection new.
        t = 0 ifTrue: [ r add: #(). ^r asArray ].
        lista size < t ifTrue: [ ^r asArray ].
        1 to: lista size - t + 1 do: [ :i |
            (self combinacoes: (lista copyFrom: i + 1 to: lista size) tamanho: t - 1)
                do: [ :resto |
                    r add: ((Array with: (lista at: i)) , resto) ] ].
        ^r asArray
    ]

    " ---------- R(3,3) = 6 ---------- "

    "K5: ciclo vermelho 0-1-2-3-4-0, cordas azuis. Sem triangulo mono."
    Ramsey359 class >> k5Vermelhas [
        ^#(#(0 1) #(1 2) #(2 3) #(3 4) #(0 4))
    ]

    "Conta as 2-coloracoes de K_n sem triangulo monocromatico,"
    "enumerando as 2^(n escolhe 2) mascaras (n <= 6 aqui)."
    Ramsey359 class >> coloracoesSemTrianguloMono: n [
        | arestas total mascara limite |
        arestas := self arestasDe: n.
        limite := 1 bitShift: arestas size.
        total := 0.
        mascara := 0.
        [ mascara < limite ] whileTrue: [
            | vermelhas |
            vermelhas := OrderedCollection new.
            arestas keysAndValuesDo: [ :idx :e |
                ((mascara bitShift: 1 - idx) bitAnd: 1) = 1
                    ifTrue: [ vermelhas add: e ] ].
            (self triangulosMono: n vermelhas: vermelhas asArray) = 0
                ifTrue: [ total := total + 1 ].
            mascara := mascara + 1 ].
        ^total
    ]

    " ---------- R(3,4) = 9 ---------- "

    "Coloracao de K8 sem triangulo vermelho e sem K4 azul"
    "(achada por backtracking; conferida nos testes)."
    Ramsey359 class >> k8Vermelhas [
        ^#(#(0 1) #(0 2) #(0 3) #(1 4) #(1 5) #(2 4)
           #(2 6) #(3 5) #(3 7) #(4 7) #(5 6) #(6 7))
    ]

    Ramsey359 class >> triangulosVermelhos: n vermelhas: arestas [
        | conj total |
        conj := self conjunto: arestas.
        total := 0.
        0 to: n - 3 do: [ :i |
            i + 1 to: n - 2 do: [ :j |
                j + 1 to: n - 1 do: [ :k |
                    ((self vermelha: i com: j em: conj)
                        and: [ (self vermelha: i com: k em: conj)
                        and: [ self vermelha: j com: k em: conj ] ])
                        ifTrue: [ total := total + 1 ] ] ] ].
        ^total
    ]

    "Graus vermelhos da coloracao de K8 (todos 3, por simetria da busca)."
    Ramsey359 class >> grausVermelhos: n vermelhas: arestas [
        | graus |
        graus := Array new: n withAll: 0.
        arestas do: [ :e |
            graus at: (e at: 1) + 1 put: (graus at: (e at: 1) + 1) + 1.
            graus at: (e at: 2) + 1 put: (graus at: (e at: 2) + 1) + 1 ].
        ^graus
    ]

    "Prova de que K9 forca (conferida por aritmetica nos testes):"
    "numa coloracao de K9 sem triangulo vermelho nem K4 azul, os"
    "vizinhos vermelhos de v formam clique azul, logo sao <= 3;"
    "os vizinhos azuis induzem coloracao sem triangulo mono,"
    "logo sao <= 5 porque R(3,3) = 6. Como 3 + 5 = 8 = 9 - 1,"
    "todo vertice teria grau vermelho exatamente 3; a soma dos"
    "graus seria 27, impar - impossivel. Logo R(3,4) <= 9."

    " ---------- van der Waerden W(2,3) = 9 ---------- "

    "Coloracao de {1..n} com 2 cores (0/1) sem PA3 monocromatica,"
    "por backtracking; nil se nao existe."
    Ramsey359 class >> coloracaoSemPA3: n [
        | cor |
        cor := Array new: n withAll: -1.
        ^(self vdW: cor posicao: 1) ifTrue: [ cor ] ifFalse: [ nil ]
    ]

    Ramsey359 class >> vdW: cor posicao: x [
        x > cor size ifTrue: [ ^true ].
        0 to: 1 do: [ :c |
            | ok |
            ok := true.
            1 to: x - 1 do: [ :a |
                | b |
                b := 2 * a - x.
                (b >= 1 and: [ (cor at: a) = c and: [ (cor at: b) = c ] ])
                    ifTrue: [ ok := false ] ].
            "PA3 com x no meio: a < x < 2x-a ainda nao colorido;"
            "com x como maior termo: (b, a, x), b = 2a - x (acima)."
            ok ifTrue: [
                cor at: x put: c.
                (self vdW: cor posicao: x + 1) ifTrue: [ ^true ].
                cor at: x put: -1 ] ].
        ^false
    ]

    Ramsey359 class >> temPA3Mono: cor [
        1 to: cor size do: [ :a |
            a + 1 to: cor size do: [ :b |
                | c |
                c := 2 * b - a.
                (c <= cor size and: [ (cor at: a) = (cor at: b)
                    and: [ (cor at: b) = (cor at: c) ] ])
                    ifTrue: [ ^true ] ] ].
        ^false
    ]

    " ---------- Schur S(2) = 5, S(3) = 14 ---------- "

    "Coloracao de {1..n} com k cores sem x + y = z monocromatico"
    "(x, y >= 1, x + y = z), por backtracking; nil se nao existe."
    Ramsey359 class >> coloracaoSchur: n cores: k [
        | cor |
        cor := Array new: n withAll: -1.
        ^(self schur: cor posicao: 1 cores: k) ifTrue: [ cor ] ifFalse: [ nil ]
    ]

    Ramsey359 class >> schur: cor posicao: z cores: k [
        z > cor size ifTrue: [ ^true ].
        0 to: k - 1 do: [ :c |
            | ok |
            ok := true.
            1 to: z - 1 do: [ :x |
                | y |
                y := z - x.
                ((cor at: x) = c and: [ (cor at: y) = c ])
                    ifTrue: [ ok := false ] ].
            ok ifTrue: [
                cor at: z put: c.
                (self schur: cor posicao: z + 1 cores: k) ifTrue: [ ^true ].
                cor at: z put: -1 ] ].
        ^false
    ]

    Ramsey359 class >> temSomaMono: cor [
        1 to: cor size do: [ :x |
            1 to: cor size do: [ :y |
                | z |
                z := x + y.
                (z <= cor size and: [ (cor at: x) = (cor at: y)
                    and: [ (cor at: y) = (cor at: z) ] ])
                    ifTrue: [ ^true ] ] ].
        ^false
    ]

    " ---------- Erdos-Szekeres ---------- "

    "Maior subsequencia monotona (crescente ou decrescente) por DP."
    Ramsey359 class >> maiorMonotona: seq [
        | n inc dec melhor |
        n := seq size.
        inc := Array new: n withAll: 1.
        dec := Array new: n withAll: 1.
        melhor := 1.
        1 to: n do: [ :i |
            1 to: i - 1 do: [ :j |
                (seq at: j) < (seq at: i) ifTrue: [
                    inc at: i put: ((inc at: i) max: (inc at: j) + 1) ].
                (seq at: j) > (seq at: i) ifTrue: [
                    dec at: i put: ((dec at: i) max: (dec at: j) + 1) ] ].
            melhor := melhor max: ((inc at: i) max: (dec at: i)) ].
        ^melhor
    ]

    "Permutacoes de 1..n (para conferir Erdos-Szekeres por forca bruta)."
    Ramsey359 class >> permutacoes: lista [
        | r |
        r := OrderedCollection new.
        lista size <= 1 ifTrue: [ r add: lista. ^r asArray ].
        lista do: [ :x |
            | resto |
            resto := lista reject: [ :y | y = x ].
            (self permutacoes: resto) do: [ :p |
                r add: ((Array with: x) , p) ] ].
        ^r asArray
    ]

    " ---------- Sylvester-Gallai ---------- "

    "Retas determinadas pelos pontos (pares #(x y)), normalizadas"
    "como #(a b c) com a x + b y = c, gcd(|a|,|b|) = 1 e sinal fixo."
    Ramsey359 class >> retasDe: pontos [
        | mapa |
        mapa := Dictionary new.
        pontos do: [ :p |
            pontos do: [ :q |
                p = q ifFalse: [
                    | a b c g chave |
                    a := (q at: 2) - (p at: 2).
                    b := (p at: 1) - (q at: 1).
                    g := (a abs) gcd: (b abs).
                    a := a // g. b := b // g.
                    (a < 0 or: [ a = 0 and: [ b < 0 ] ])
                        ifTrue: [ a := a negated. b := b negated ].
                    c := a * (p at: 1) + (b * (p at: 2)).
                    chave := (Array with: a with: b with: c) printString.
                    mapa at: chave put: (Array with: a with: b with: c) ] ] ].
        ^mapa values asArray
    ]

    Ramsey359 class >> pontosNaReta: reta de: pontos [
        ^(pontos select: [ :p |
            (reta at: 1) * (p at: 1) + ((reta at: 2) * (p at: 2)) = (reta at: 3) ]) size
    ]

    "Retas ordinarias: exatamente 2 pontos da configuracao."
    Ramsey359 class >> retasOrdinarias: pontos [
        ^((self retasDe: pontos) select: [ :reta |
            (self pontosNaReta: reta de: pontos) = 2 ]) size
    ]

    Ramsey359 class >> grade: n [
        | r |
        r := OrderedCollection new.
        0 to: n - 1 do: [ :x |
            0 to: n - 1 do: [ :y | r add: (Array with: x with: y) ] ].
        ^r asArray
    ]

    "Plano de Fano (incidencia abstrata): 7 pontos, 7 retas de 3 pontos;"
    "nenhuma reta ordinaria - nao realizavel no plano euclidiano."
    Ramsey359 class >> retasFano [
        ^#(#(0 1 3) #(1 2 4) #(2 3 5) #(3 4 6) #(4 5 0) #(5 6 1) #(6 0 2))
    ]

    " ---------- sem tres colineares ---------- "

    Ramsey359 class >> colineares: p com: q com: r [
        ^((q at: 1) - (p at: 1)) * ((r at: 2) - (p at: 2))
            = (((q at: 2) - (p at: 2)) * ((r at: 1) - (p at: 1)))
    ]

    Ramsey359 class >> semTresColineares: pontos [
        pontos do: [ :p |
            pontos do: [ :q |
                pontos do: [ :r |
                    ((p ~= q and: [ q ~= r and: [ p ~= r ] ])
                        and: [ self colineares: p com: q com: r ])
                        ifTrue: [ ^false ] ] ] ].
        ^true
    ]

    "Maior subconjunto da grade n x n sem tres colineares, por busca"
    "de subconjuntos em ordem decrescente de tamanho. Devolve"
    "#(tamanho exemplo)."
    Ramsey359 class >> maximoSemTresColineares: n [
        | pontos |
        pontos := self grade: n.
        pontos size to: 1 by: -1 do: [ :t |
            (self combinacoes: pontos tamanho: t) do: [ :sub |
                (self semTresColineares: sub)
                    ifTrue: [ ^(Array with: t with: sub) ] ] ].
        ^#(0 #())
    ]

    " ---------- cap sets em (Z/3)^d ---------- "

    "Ponto codificado como inteiro em base 3 (d digitos)."
    Ramsey359 class >> digitos: codigo dimensao: d [
        | r x |
        r := Array new: d.
        x := codigo.
        1 to: d do: [ :i |
            r at: i put: x \\ 3.
            x := x // 3 ].
        ^r
    ]

    "Terceiro ponto da reta por a e b em (Z/3)^d: c = -a-b (mod 3)."
    Ramsey359 class >> terceiro: a com: b dimensao: d [
        | da db soma pot |
        da := self digitos: a dimensao: d.
        db := self digitos: b dimensao: d.
        soma := 0. pot := 1.
        1 to: d do: [ :i |
            soma := soma + (((0 - (da at: i) - (db at: i)) \\ 3) * pot).
            pot := pot * 3 ].
        ^soma
    ]

    Ramsey359 class >> ehCap: codigos dimensao: d [
        codigos do: [ :a |
            codigos do: [ :b |
                a < b ifTrue: [
                    (codigos includes: (self terceiro: a com: b dimensao: d))
                        ifTrue: [ ^false ] ] ] ].
        ^true
    ]

    "Existe cap de tamanho alvo em (Z/3)^d? Backtracking com"
    "pontos proibidos (terceiros das retas ja formadas)."
    Ramsey359 class >> capDeTamanho: alvo dimensao: d [
        | busca |
        busca := CapBusca359 new.
        busca prepara: alvo dimensao: d.
        ^busca procuraDesde: 0
    ]

    " ---------- formato ---------- "

    Ramsey359 class >> listaTexto: lista [
        | sb |
        sb := WriteStream on: String new.
        sb nextPutAll: '{'.
        lista keysAndValuesDo: [ :i :x |
            i > 1 ifTrue: [ sb nextPutAll: ', ' ].
            sb nextPutAll: x printString ].
        sb nextPutAll: '}'.
        ^sb contents
    ]

    Ramsey359 class >> coresTexto: cor [
        | sb |
        sb := WriteStream on: String new.
        cor do: [ :c | sb nextPut: ('ABC' at: c + 1) ].
        ^sb contents
    ]
]

Object subclass: CapBusca359 [
    | alvo dimensao total escolhidos proibidos nos |
    prepara: a dimensao: d [
        alvo := a. dimensao := d.
        total := 1.
        d timesRepeat: [ total := total * 3 ].
        escolhidos := OrderedCollection new.
        proibidos := Array new: total withAll: 0.
        nos := 0.
        ^self
    ]
    nos [ ^nos ]
    procuraDesde: inicio [
        nos := nos + 1.
        escolhidos size = alvo ifTrue: [ ^escolhidos asArray ].
        inicio to: total - 1 do: [ :p |
            (escolhidos size + (total - p)) < alvo ifTrue: [ ^nil ].
            (proibidos at: p + 1) = 0 ifTrue: [
                | novos r |
                novos := OrderedCollection new.
                escolhidos do: [ :q |
                    | t |
                    t := Ramsey359 terceiro: p com: q dimensao: dimensao.
                    (proibidos at: t + 1) = 0 ifTrue: [ novos add: t ].
                    proibidos at: t + 1 put: (proibidos at: t + 1) + 1 ].
                escolhidos add: p.
                r := self procuraDesde: p + 1.
                r notNil ifTrue: [ ^r ].
                escolhidos removeLast.
                escolhidos do: [ :q |
                    | t |
                    t := Ramsey359 terceiro: p com: q dimensao: dimensao.
                    proibidos at: t + 1 put: (proibidos at: t + 1) - 1 ] ] ].
        ^nil
    ]
]
