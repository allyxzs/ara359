"demo.st - demonstracao deterministica do ARA 359."

Object subclass: Demo359 [

    Demo359 class >> texto [
        | sb vdW8 schur2 schur3 grade3 max3 cap2 cap3 |
        sb := WriteStream on: String new.
        sb nextPutAll: 'ARA 359 — Teoria de Ramsey e geometria discreta em Smalltalk'; nextPut: Character nl.
        sb nextPutAll: '"Ordem, queira ou não."'; nextPut: Character nl.
        sb nextPut: Character nl.

        sb nextPutAll: '== Ramsey R(3,3) = 6 =='; nextPut: Character nl.
        sb nextPutAll: '  K5 (ciclo vermelho, cordas azuis): triângulos monocromáticos = ';
            nextPutAll: (Ramsey359 triangulosMono: 5 vermelhas: Ramsey359 k5Vermelhas) printString;
            nextPut: Character nl.
        sb nextPutAll: '  colorações de K5 sem triângulo monocromático: ';
            nextPutAll: (Ramsey359 coloracoesSemTrianguloMono: 5) printString;
            nextPutAll: ' de 1024'; nextPut: Character nl.
        sb nextPutAll: '  colorações de K6 sem triângulo monocromático: ';
            nextPutAll: (Ramsey359 coloracoesSemTrianguloMono: 6) printString;
            nextPutAll: ' de 32768 (todas forçam)'; nextPut: Character nl.
        sb nextPut: Character nl.

        sb nextPutAll: '== Ramsey R(3,4) = 9 =='; nextPut: Character nl.
        sb nextPutAll: '  K8: triângulos vermelhos = ';
            nextPutAll: (Ramsey359 triangulosVermelhos: 8 vermelhas: Ramsey359 k8Vermelhas) printString;
            nextPutAll: ', K4 azuis = ';
            nextPutAll: (Ramsey359 cliquesAzuis: 8 vermelhas: Ramsey359 k8Vermelhas tamanho: 4) printString;
            nextPut: Character nl.
        sb nextPutAll: '  graus vermelhos em K8: ';
            nextPutAll: (Ramsey359 listaTexto: (Ramsey359 grausVermelhos: 8 vermelhas: Ramsey359 k8Vermelhas));
            nextPut: Character nl.
        sb nextPutAll: '  K9 força: grau vermelho <= 3 (vizinhos = clique azul)'; nextPut: Character nl.
        sb nextPutAll: '  e grau azul <= 5 (R(3,3) = 6); 3 + 5 = 8 daria soma 27, ímpar.'; nextPut: Character nl.
        sb nextPut: Character nl.

        vdW8 := Ramsey359 coloracaoSemPA3: 8.
        sb nextPutAll: '== van der Waerden W(2,3) = 9 =='; nextPut: Character nl.
        sb nextPutAll: '  {1..8} sem PA3 monocromática: ';
            nextPutAll: (Ramsey359 coresTexto: vdW8); nextPut: Character nl.
        sb nextPutAll: '  {1..9}: busca esgota, nenhuma coloração escapa'; nextPut: Character nl.
        sb nextPut: Character nl.

        schur2 := Ramsey359 coloracaoSchur: 4 cores: 2.
        schur3 := Ramsey359 coloracaoSchur: 13 cores: 3.
        sb nextPutAll: '== Schur S(2) = 5, S(3) = 14 =='; nextPut: Character nl.
        sb nextPutAll: '  {1..4} em 2 cores sem x+y=z monocromático: ';
            nextPutAll: (Ramsey359 coresTexto: schur2); nextPut: Character nl.
        sb nextPutAll: '  {1..13} em 3 cores: ';
            nextPutAll: (Ramsey359 coresTexto: schur3); nextPut: Character nl.
        sb nextPutAll: '  5 (2 cores) e 14 (3 cores) forçam, por busca completa'; nextPut: Character nl.
        sb nextPut: Character nl.

        sb nextPutAll: '== Erdős–Szekeres =='; nextPut: Character nl.
        sb nextPutAll: '  2, 1, 4, 3: maior subsequência monótona = ';
            nextPutAll: (Ramsey359 maiorMonotona: #(2 1 4 3)) printString;
            nextPut: Character nl.
        sb nextPutAll: '  toda permutação de 5 tem monótona de tamanho 3 (120 conferidas)'; nextPut: Character nl.
        sb nextPut: Character nl.

        grade3 := Ramsey359 grade: 3.
        sb nextPutAll: '== Sylvester–Gallai e colineares =='; nextPut: Character nl.
        sb nextPutAll: '  grade 3x3: retas determinadas = ';
            nextPutAll: (Ramsey359 retasDe: grade3) size printString;
            nextPutAll: ', ordinárias (2 pontos) = ';
            nextPutAll: (Ramsey359 retasOrdinarias: grade3) printString;
            nextPut: Character nl.
        sb nextPutAll: '  plano de Fano: 7 retas de 3 pontos, ordinárias = 0 (não é euclidiano)'; nextPut: Character nl.
        max3 := Ramsey359 maximoSemTresColineares: 3.
        sb nextPutAll: '  máximo sem três colineares na grade 3x3: ';
            nextPutAll: (max3 at: 1) printString;
            nextPutAll: ' pontos '; nextPutAll: (Ramsey359 listaTexto: (max3 at: 2));
            nextPut: Character nl.
        sb nextPut: Character nl.

        cap2 := Ramsey359 capDeTamanho: 4 dimensao: 2.
        cap3 := Ramsey359 capDeTamanho: 9 dimensao: 3.
        sb nextPutAll: '== Cap sets em (Z/3)^d =='; nextPut: Character nl.
        sb nextPutAll: '  (Z/3)^2: cap máximo = 4, ex. ';
            nextPutAll: (Ramsey359 listaTexto: cap2); nextPut: Character nl.
        sb nextPutAll: '  (Z/3)^3: cap máximo = 9, ex. ';
            nextPutAll: (Ramsey359 listaTexto: cap3); nextPut: Character nl.
        sb nextPutAll: '  cap de 10 em (Z/3)^3 não existe (backtracking com poda)'; nextPut: Character nl.
        ^sb contents
    ]
]
