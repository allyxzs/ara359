"testes.st - harness proprio do ARA 359 (sem framework externo)."
"Rode com `make test`. Sai com 0 se tudo passar, 1 se algo falhar."

| home |
home := Smalltalk getenv: 'ARA359_HOME'.
home isNil ifTrue: [ home := '.' ].
FileStream fileIn: home , '/src/ramsey.st'.
FileStream fileIn: home , '/src/svg.st'.
FileStream fileIn: home , '/src/demo.st'.
FileStream fileIn: home , '/src/pagina.st'.

Smalltalk at: #Teste359Contadores put: (Array with: 0 with: 0).

| verifica igual |
verifica := [ :descricao :condicao |
    | contadores |
    contadores := Smalltalk at: #Teste359Contadores.
    contadores at: 1 put: (contadores at: 1) + 1.
    condicao ifFalse: [
        contadores at: 2 put: (contadores at: 2) + 1.
        Transcript show: 'FALHOU: '; show: descricao; cr ] ].
igual := [ :descricao :obtido :esperado |
    verifica value: descricao , ' (obtido=' , obtido printString
        , ', esperado=' , esperado printString , ')'
        value: obtido = esperado ].

" ----- utilidades ----- "
igual value: 'arestas K5' value: (Ramsey359 arestasDe: 5) size value: 10.
igual value: 'arestas K6' value: (Ramsey359 arestasDe: 6) size value: 15.
igual value: 'C(8,4)' value: (Ramsey359 combinacoes: #(0 1 2 3 4 5 6 7) tamanho: 4) size value: 70.
igual value: 'C(5,0)' value: (Ramsey359 combinacoes: #(1 2 3) tamanho: 0) size value: 1.
igual value: 'listaTexto' value: (Ramsey359 listaTexto: #(1 2 3)) value: '{1, 2, 3}'.

" ----- R(3,3) ----- "
igual value: 'K5 sem triangulo mono'
    value: (Ramsey359 triangulosMono: 5 vermelhas: Ramsey359 k5Vermelhas) value: 0.
igual value: 'K5 ciclo vermelho sem triangulo vermelho'
    value: (Ramsey359 triangulosVermelhos: 5 vermelhas: Ramsey359 k5Vermelhas) value: 0.
igual value: 'K5 cordas azuis sem triangulo azul'
    value: (Ramsey359 cliquesAzuis: 5 vermelhas: Ramsey359 k5Vermelhas tamanho: 3) value: 0.
igual value: 'coloracoes K5 sem mono = 12'
    value: (Ramsey359 coloracoesSemTrianguloMono: 5) value: 12.
igual value: 'coloracoes K6 sem mono = 0 (R(3,3)=6)'
    value: (Ramsey359 coloracoesSemTrianguloMono: 6) value: 0.
igual value: 'coloracoes K4 sem mono'
    value: (Ramsey359 coloracoesSemTrianguloMono: 4) value: 18.
"coloracao toda vermelha de K4: 4 triangulos"
igual value: 'K4 todo vermelho'
    value: (Ramsey359 triangulosMono: 4 vermelhas: (Ramsey359 arestasDe: 4)) value: 4.
"K6 com ciclo vermelho: triangulos azuis existem"
verifica value: 'K6 ciclo tem triangulo mono'
    value: (Ramsey359 triangulosMono: 6
        vermelhas: #(#(0 1) #(1 2) #(2 3) #(3 4) #(4 5) #(0 5))) > 0.

" ----- R(3,4) ----- "
igual value: 'K8 sem triangulo vermelho'
    value: (Ramsey359 triangulosVermelhos: 8 vermelhas: Ramsey359 k8Vermelhas) value: 0.
igual value: 'K8 sem K4 azul'
    value: (Ramsey359 cliquesAzuis: 8 vermelhas: Ramsey359 k8Vermelhas tamanho: 4) value: 0.
igual value: 'K8 arestas vermelhas'
    value: Ramsey359 k8Vermelhas size value: 12.
verifica value: 'K8 graus vermelhos todos 3'
    value: ((Ramsey359 grausVermelhos: 8 vermelhas: Ramsey359 k8Vermelhas)
        allSatisfy: [ :g | g = 3 ]).
"argumento de paridade para K9: 3 + 5 = 8, soma 9*3 = 27 impar"
igual value: 'paridade R(3,4)' value: 9 * 3 value: 27.
verifica value: '27 e impar' value: (27 \\ 2) = 1.
igual value: 'limite vizinhos azuis (R(3,3)-1)' value: 6 - 1 value: 5.

" ----- van der Waerden ----- "
| vdW8 |
vdW8 := Ramsey359 coloracaoSemPA3: 8.
verifica value: 'vdW {1..8} existe' value: vdW8 notNil.
verifica value: 'vdW {1..8} sem PA3 mono' value: (Ramsey359 temPA3Mono: vdW8) not.
verifica value: 'vdW {1..9} nao existe (W(2,3)=9)'
    value: (Ramsey359 coloracaoSemPA3: 9) isNil.
verifica value: 'PA3 detectada' value: (Ramsey359 temPA3Mono: #(0 1 0 1 0)).
verifica value: 'sem PA3 em ABBA' value: (Ramsey359 temPA3Mono: #(0 1 1 0)) not.

" ----- Schur ----- "
| s2 s3 |
s2 := Ramsey359 coloracaoSchur: 4 cores: 2.
verifica value: 'Schur {1..4} 2 cores existe' value: s2 notNil.
verifica value: 'Schur {1..4} sem soma mono' value: (Ramsey359 temSomaMono: s2) not.
verifica value: 'Schur {1..5} 2 cores nao existe (S(2)=5)'
    value: (Ramsey359 coloracaoSchur: 5 cores: 2) isNil.
s3 := Ramsey359 coloracaoSchur: 13 cores: 3.
verifica value: 'Schur {1..13} 3 cores existe' value: s3 notNil.
verifica value: 'Schur {1..13} sem soma mono' value: (Ramsey359 temSomaMono: s3) not.
verifica value: 'Schur {1..14} 3 cores nao existe (S(3)=14)'
    value: (Ramsey359 coloracaoSchur: 14 cores: 3) isNil.
verifica value: 'soma mono detectada (1+1=2 em A)'
    value: (Ramsey359 temSomaMono: #(0 0 1)).
igual value: 'coresTexto' value: (Ramsey359 coresTexto: #(0 1 1 0)) value: 'ABBA'.

" ----- Erdos-Szekeres ----- "
igual value: 'ES 2,1,4,3 maior monotona'
    value: (Ramsey359 maiorMonotona: #(2 1 4 3)) value: 2.
igual value: 'ES crescente' value: (Ramsey359 maiorMonotona: #(1 2 3 4)) value: 4.
igual value: 'ES decrescente' value: (Ramsey359 maiorMonotona: #(4 3 2 1)) value: 4.
igual value: 'ES 3,1,2' value: (Ramsey359 maiorMonotona: #(3 1 2)) value: 2.
igual value: 'permutacoes de 5'
    value: (Ramsey359 permutacoes: #(1 2 3 4 5)) size value: 120.
| esOk |
esOk := true.
(Ramsey359 permutacoes: #(1 2 3 4 5)) do: [ :p |
    (Ramsey359 maiorMonotona: p) < 3 ifTrue: [ esOk := false ] ].
verifica value: 'ES: toda permutacao de 5 tem monotona 3' value: esOk.
| es4 |
es4 := false.
(Ramsey359 permutacoes: #(1 2 3 4)) do: [ :p |
    (Ramsey359 maiorMonotona: p) < 3 ifTrue: [ es4 := true ] ].
verifica value: 'ES: alguma permutacao de 4 escapa' value: es4.

" ----- Sylvester-Gallai ----- "
| grade3 grade2 |
grade3 := Ramsey359 grade: 3.
grade2 := Ramsey359 grade: 2.
igual value: 'grade 3x3 pontos' value: grade3 size value: 9.
igual value: 'grade 3x3 retas determinadas'
    value: (Ramsey359 retasDe: grade3) size value: 20.
igual value: 'grade 3x3 retas ordinarias'
    value: (Ramsey359 retasOrdinarias: grade3) value: 12.
igual value: 'grade 2x2 retas' value: (Ramsey359 retasDe: grade2) size value: 6.
igual value: 'grade 2x2 ordinarias'
    value: (Ramsey359 retasOrdinarias: grade2) value: 6.
"triangulo: 3 retas, todas ordinarias"
igual value: 'triangulo ordinarias'
    value: (Ramsey359 retasOrdinarias: #(#(0 0) #(4 0) #(0 3))) value: 3.
"4 pontos colineares + 1 fora: ordinarias existem"
verifica value: 'configuracao com reta cheia tem ordinaria'
    value: (Ramsey359 retasOrdinarias: #(#(0 0) #(1 0) #(2 0) #(3 0) #(0 1))) > 0.
igual value: 'Fano: 7 retas' value: Ramsey359 retasFano size value: 7.
verifica value: 'Fano: toda reta tem 3 pontos'
    value: (Ramsey359 retasFano allSatisfy: [ :r | r size = 3 ]).
verifica value: 'Fano: cada par em exatamente uma reta' value: [
    | ok |
    ok := true.
    0 to: 6 do: [ :i |
        i + 1 to: 6 do: [ :j |
            | conta |
            conta := (Ramsey359 retasFano select: [ :r |
                (r includes: i) and: [ r includes: j ] ]) size.
            conta = 1 ifFalse: [ ok := false ] ] ].
    ok ] value.

" ----- sem tres colineares ----- "
verifica value: 'colineares detectados'
    value: (Ramsey359 colineares: #(0 0) com: #(1 1) com: #(2 2)).
verifica value: 'nao colineares'
    value: (Ramsey359 colineares: #(0 0) com: #(1 1) com: #(2 3)) not.
| m3 m4 |
m3 := Ramsey359 maximoSemTresColineares: 3.
igual value: 'maximo 3x3 = 6' value: (m3 at: 1) value: 6.
verifica value: 'exemplo 3x3 valido'
    value: (Ramsey359 semTresColineares: (m3 at: 2)).
m4 := Ramsey359 maximoSemTresColineares: 4.
igual value: 'maximo 4x4 = 8' value: (m4 at: 1) value: 8.
verifica value: 'exemplo 4x4 valido'
    value: (Ramsey359 semTresColineares: (m4 at: 2)).
verifica value: 'grade cheia tem tres colineares'
    value: (Ramsey359 semTresColineares: grade3) not.

" ----- cap sets ----- "
igual value: 'digitos base 3'
    value: (Ramsey359 digitos: 14 dimensao: 3) value: #(2 1 1).
igual value: 'terceiro em (Z/3)^2'
    value: (Ramsey359 terceiro: 0 com: 1 dimensao: 2) value: 2.
verifica value: 'cap {0,1,3,4} em (Z/3)^2'
    value: (Ramsey359 ehCap: #(0 1 3 4) dimensao: 2).
verifica value: 'linha inteira nao e cap'
    value: (Ramsey359 ehCap: #(0 1 2) dimensao: 2) not.
| cap2 cap3 |
cap2 := Ramsey359 capDeTamanho: 4 dimensao: 2.
verifica value: 'cap 4 em (Z/3)^2 existe' value: cap2 notNil.
verifica value: 'cap 4 valido' value: (Ramsey359 ehCap: cap2 dimensao: 2).
verifica value: 'cap 5 em (Z/3)^2 nao existe'
    value: (Ramsey359 capDeTamanho: 5 dimensao: 2) isNil.
cap3 := Ramsey359 capDeTamanho: 9 dimensao: 3.
verifica value: 'cap 9 em (Z/3)^3 existe' value: cap3 notNil.
verifica value: 'cap 9 valido' value: (Ramsey359 ehCap: cap3 dimensao: 3).
igual value: 'cap 9 tamanho' value: cap3 size value: 9.
verifica value: 'cap 10 em (Z/3)^3 nao existe'
    value: (Ramsey359 capDeTamanho: 10 dimensao: 3) isNil.

" ----- mais ancoras ----- "
igual value: 'C(9,3)' value: (Ramsey359 combinacoes: (0 to: 8) asArray tamanho: 3) size value: 84.
igual value: 'permutacoes de 4'
    value: (Ramsey359 permutacoes: #(1 2 3 4)) size value: 24.
verifica value: 'K5 graus vermelhos todos 2'
    value: ((Ramsey359 grausVermelhos: 5 vermelhas: Ramsey359 k5Vermelhas)
        allSatisfy: [ :g | g = 2 ]).
igual value: 'K8 triangulos azuis'
    value: (Ramsey359 cliquesAzuis: 8 vermelhas: Ramsey359 k8Vermelhas tamanho: 3) value: 8.
verifica value: 'vdW {1..7} sem PA3'
    value: (Ramsey359 temPA3Mono: (Ramsey359 coloracaoSemPA3: 7)) not.
igual value: 'grade 4x4 retas determinadas'
    value: (Ramsey359 retasDe: (Ramsey359 grade: 4)) size value: 62.
igual value: 'grade 4x4 retas ordinarias'
    value: (Ramsey359 retasOrdinarias: (Ramsey359 grade: 4)) value: 48.
igual value: 'terceiro e involucao'
    value: (Ramsey359 terceiro: 5 com: (Ramsey359 terceiro: 5 com: 11 dimensao: 3) dimensao: 3)
    value: 11.
igual value: 'digitos de 26 em (Z/3)^3'
    value: (Ramsey359 digitos: 26 dimensao: 3) value: #(2 2 2).
verifica value: 'cap vazio e cap' value: (Ramsey359 ehCap: #() dimensao: 3).
igual value: 'maior monotona unitaria'
    value: (Ramsey359 maiorMonotona: #(7)) value: 1.
verifica value: 'Schur 1 cor: {1} ok, {1,2} forca'
    value: ((Ramsey359 coloracaoSchur: 1 cores: 1) notNil
        and: [ (Ramsey359 coloracaoSchur: 2 cores: 1) isNil ]).

" ----- grafico, pagina e demo ----- "
| grafico pagina demo commitado |
grafico := Svg359 grafico.
verifica value: 'grafico comeca com <svg' value: (grafico startsWith: '<svg').
verifica value: 'grafico termina com </svg>'
    value: ((grafico copyFrom: grafico size - 6 to: grafico size) = ('</svg>' , (String with: Character nl))).
verifica value: 'grafico deterministico' value: grafico = Svg359 grafico.
verifica value: 'grafico tem carimbo R(3,3)'
    value: (grafico indexOfSubCollection: 'R(3,3) = 6') > 0.
commitado := ''.
[ | f |
  f := FileStream open: home , '/assets/grafico.svg' mode: FileStream read.
  commitado := f contents.
  f close ] on: Error do: [ :e | commitado := '' ].
verifica value: 'assets/grafico.svg e byte a byte o gerador'
    value: commitado = grafico.
pagina := Pagina359 html.
verifica value: 'pagina tem formulario'
    value: (pagina indexOfSubCollection: '<form') > 0.
verifica value: 'pagina menciona 359'
    value: (pagina indexOfSubCollection: 'ARA 359') > 0.
demo := Demo359 texto.
verifica value: 'demo menciona ARA 359'
    value: (demo indexOfSubCollection: 'ARA 359') > 0.
verifica value: 'demo menciona R(3,4) = 9'
    value: (demo indexOfSubCollection: 'R(3,4) = 9') > 0.
verifica value: 'demo deterministico' value: demo = Demo359 texto.

| contadores total falhas |
contadores := Smalltalk at: #Teste359Contadores.
total := contadores at: 1.
falhas := contadores at: 2.
Transcript show: (total - falhas) printString; show: '/';
    show: total printString; show: ' testes passaram'; cr.
falhas > 0 ifTrue: [
    Transcript show: falhas printString; show: ' falha(s)!'; cr.
    ObjectMemory quit: 1 ].
ObjectMemory quit: 0
