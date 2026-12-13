"pagina.st - pagina inicial: ficha de catalogo consultavel."
"Sem efeitos: papel creme, pauta, tinta, carimbo. O formulario"
"consulta a API JSON e mostra o resultado como ficha preenchida."

Object subclass: Pagina359 [

    Pagina359 class >> html [
        | sb |
        sb := WriteStream on: String new.
        sb nextPutAll: '<!DOCTYPE html>'; nextPut: Character nl.
        sb nextPutAll: '<html lang="pt-BR"><head><meta charset="utf-8">'; nextPut: Character nl.
        sb nextPutAll: '<title>ARA 359 — Teoria de Ramsey e geometria discreta</title>'; nextPut: Character nl.
        sb nextPutAll: '<style>'; nextPut: Character nl.
        sb nextPutAll: 'body{background:#e9dfc8;color:#2b2118;font-family:Georgia,serif;margin:0;padding:28px 16px}'; nextPut: Character nl.
        sb nextPutAll: '.ficha{max-width:820px;margin:0 auto;background:#f7f1de;border:2px solid #2b2118;padding:28px 36px 36px;box-shadow:6px 6px 0 #cbbd97}'; nextPut: Character nl.
        sb nextPutAll: '.cabecalho{border-bottom:3px double #2b2118;padding-bottom:14px;margin-bottom:18px}'; nextPut: Character nl.
        sb nextPutAll: '.etiqueta{font-family:"Courier New",monospace;font-size:13px;letter-spacing:2px;text-transform:uppercase}'; nextPut: Character nl.
        sb nextPutAll: 'h1{font-size:32px;margin:6px 0 4px;font-weight:bold}'; nextPut: Character nl.
        sb nextPutAll: '.slogan{font-style:italic;font-size:18px;margin:0}'; nextPut: Character nl.
        sb nextPutAll: 'p{line-height:1.55;font-size:16px}'; nextPut: Character nl.
        sb nextPutAll: 'h2{font-size:21px;border-bottom:1px solid #b8a67e;padding-bottom:5px;margin-top:30px}'; nextPut: Character nl.
        sb nextPutAll: 'table{border-collapse:collapse;width:100%;font-family:"Courier New",monospace;font-size:14px}'; nextPut: Character nl.
        sb nextPutAll: 'td,th{border-bottom:1px solid #d8c9a3;padding:7px 8px;text-align:left}'; nextPut: Character nl.
        sb nextPutAll: 'label{font-family:"Courier New",monospace;font-size:14px;display:block;margin:14px 0 5px}'; nextPut: Character nl.
        sb nextPutAll: 'select,input{font-family:"Courier New",monospace;font-size:15px;background:#fffdf4;border:1px solid #2b2118;padding:7px 9px;color:#2b2118}'; nextPut: Character nl.
        sb nextPutAll: 'button{font-family:"Courier New",monospace;font-size:15px;font-weight:bold;background:#2b2118;color:#f7f1de;border:1px solid #2b2118;padding:9px 18px;margin-top:18px;cursor:pointer}'; nextPut: Character nl.
        sb nextPutAll: 'button:active{background:#b03a2e}'; nextPut: Character nl.
        sb nextPutAll: '#resultado{font-family:"Courier New",monospace;font-size:14px;line-height:1.6;background:#fffdf4;border:1px solid #b8a67e;padding:16px 18px;white-space:pre-wrap;min-height:72px;margin-top:20px}'; nextPut: Character nl.
        sb nextPutAll: '.carimbo{display:inline-block;border:3px solid #b03a2e;color:#b03a2e;font-family:"Courier New",monospace;font-weight:bold;font-size:17px;padding:6px 14px;transform:rotate(-6deg);margin:18px 0 4px}'; nextPut: Character nl.
        sb nextPutAll: '.rodape{font-family:"Courier New",monospace;font-size:13px;border-top:1px solid #b8a67e;margin-top:30px;padding-top:12px}'; nextPut: Character nl.
        sb nextPutAll: 'img{max-width:100%;border:1px solid #b8a67e}'; nextPut: Character nl.
        sb nextPutAll: '</style></head><body>'; nextPut: Character nl.
        sb nextPutAll: '<div class="ficha">'; nextPut: Character nl.
        sb nextPutAll: '<div class="cabecalho"><div class="etiqueta">Família ARA · ficha nº 359 · allyxzs</div>'; nextPut: Character nl.
        sb nextPutAll: '<h1>Teoria de Ramsey e geometria discreta</h1>'; nextPut: Character nl.
        sb nextPutAll: '<p class="slogan">"Ordem, queira ou não."</p></div>'; nextPut: Character nl.
        sb nextPutAll: '<p>Colora as arestas de um grafo completo de vermelho e azul, do jeito que quiser. A partir de certo tamanho, um triângulo de uma cor só aparece — não por azar, por necessidade. É esse o espírito da teoria de Ramsey: estrutura grande o bastante não consegue evitar padrão. Esta ficha reúne os casos clássicos pequenos, todos conferidos por busca exaustiva ou backtracking em Smalltalk, sem amostragem e sem chute.</p>'; nextPut: Character nl.
        sb nextPutAll: '<img src="/api/grafico.svg" alt="K5 sem triângulo monocromático e K6 forçando um">'; nextPut: Character nl.
        sb nextPutAll: '<h2>Catálogo de resultados</h2>'; nextPut: Character nl.
        sb nextPutAll: '<table><tr><th>problema</th><th>valor</th><th>como foi conferido</th></tr>'; nextPut: Character nl.
        sb nextPutAll: '<tr><td>R(3,3)</td><td>6</td><td>32.768 colorações de K6 enumeradas</td></tr>'; nextPut: Character nl.
        sb nextPutAll: '<tr><td>R(3,4)</td><td>9</td><td>exemplo em K8 + argumento de paridade</td></tr>'; nextPut: Character nl.
        sb nextPutAll: '<tr><td>W(2,3) van der Waerden</td><td>9</td><td>backtracking em {1..8} e {1..9}</td></tr>'; nextPut: Character nl.
        sb nextPutAll: '<tr><td>S(2), S(3) Schur</td><td>5, 14</td><td>backtracking completo</td></tr>'; nextPut: Character nl.
        sb nextPutAll: '<tr><td>Erdős–Szekeres (3,3)</td><td>5</td><td>120 permutações conferidas</td></tr>'; nextPut: Character nl.
        sb nextPutAll: '<tr><td>sem três colineares, grade 3×3</td><td>6</td><td>subconjuntos em ordem decrescente</td></tr>'; nextPut: Character nl.
        sb nextPutAll: '<tr><td>cap máximo em (Z/3)², (Z/3)³</td><td>4, 9</td><td>backtracking com pontos proibidos</td></tr>'; nextPut: Character nl.
        sb nextPutAll: '</table>'; nextPut: Character nl.
        sb nextPutAll: '<h2>Consultar a ficha</h2>'; nextPut: Character nl.
        sb nextPutAll: '<p>Escolha um problema e, quando houver, o parâmetro. A resposta vem da API local, calculada na hora pelo núcleo Smalltalk.</p>'; nextPut: Character nl.
        sb nextPutAll: '<form id="consulta">'; nextPut: Character nl.
        sb nextPutAll: '<label for="problema">Problema</label>'; nextPut: Character nl.
        sb nextPutAll: '<select id="problema" name="problema">'; nextPut: Character nl.
        sb nextPutAll: '<option value="ramsey">Ramsey R(3,3): colorações sem triângulo monocromático</option>'; nextPut: Character nl.
        sb nextPutAll: '<option value="vdw">van der Waerden W(2,3)</option>'; nextPut: Character nl.
        sb nextPutAll: '<option value="schur">Schur: cores sem x+y=z monocromático</option>'; nextPut: Character nl.
        sb nextPutAll: '<option value="cap">Cap set em (Z/3)^d</option>'; nextPut: Character nl.
        sb nextPutAll: '<option value="grade">Grade: retas ordinárias e colineares</option>'; nextPut: Character nl.
        sb nextPutAll: '</select>'; nextPut: Character nl.
        sb nextPutAll: '<label for="parametro" id="rotulo-parametro">Parâmetro (n do K_n: 5 ou 6)</label>'; nextPut: Character nl.
        sb nextPutAll: '<input id="parametro" name="parametro" type="number" value="6" min="2" max="6">'; nextPut: Character nl.
        sb nextPutAll: '<br><button type="submit">Consultar</button>'; nextPut: Character nl.
        sb nextPutAll: '</form>'; nextPut: Character nl.
        sb nextPutAll: '<div id="resultado">A ficha consultada aparece aqui, preenchida à máquina.</div>'; nextPut: Character nl.
        sb nextPutAll: '<div class="carimbo">conferido por busca exata</div>'; nextPut: Character nl.
        sb nextPutAll: '<div class="rodape">ARA 359 · GNU Smalltalk · servidor local em 127.0.0.1:3590 · API: /api/ramsey?n=6 · /api/vdw · /api/schur?cores=3 · /api/cap?d=3 · /api/grade?n=3 · /api/grafico.svg</div>'; nextPut: Character nl.
        sb nextPutAll: '</div>'; nextPut: Character nl.
        sb nextPutAll: '<script>'; nextPut: Character nl.
        sb nextPutAll: 'var rotulos={ramsey:"Parâmetro (n do K_n: 5 ou 6)",vdw:"Sem parâmetro",schur:"Parâmetro (cores: 2 ou 3)",cap:"Parâmetro (dimensão d: 2 ou 3)",grade:"Parâmetro (grade n×n: 3 ou 4)"};'; nextPut: Character nl.
        sb nextPutAll: 'var problema=document.getElementById("problema"),parametro=document.getElementById("parametro"),rotulo=document.getElementById("rotulo-parametro"),resultado=document.getElementById("resultado");'; nextPut: Character nl.
        sb nextPutAll: 'problema.addEventListener("change",function(){rotulo.textContent=rotulos[problema.value];parametro.disabled=(problema.value==="vdw");});'; nextPut: Character nl.
        sb nextPutAll: 'document.getElementById("consulta").addEventListener("submit",function(ev){ev.preventDefault();var p=problema.value,v=parametro.value,url;'; nextPut: Character nl.
        sb nextPutAll: 'if(p==="ramsey")url="/api/ramsey?n="+v;else if(p==="vdw")url="/api/vdw";else if(p==="schur")url="/api/schur?cores="+v;else if(p==="cap")url="/api/cap?d="+v;else url="/api/grade?n="+v;'; nextPut: Character nl.
        sb nextPutAll: 'resultado.textContent="consultando o fichário...";'; nextPut: Character nl.
        sb nextPutAll: 'fetch(url).then(function(r){return r.json();}).then(function(j){var linhas=[];for(var k in j){linhas.push(k+": "+(Array.isArray(j[k])?j[k].join(", "):j[k]));}resultado.textContent=linhas.join("\n");}).catch(function(e){resultado.textContent="erro na consulta: "+e;});});'; nextPut: Character nl.
        sb nextPutAll: '</script></body></html>'; nextPut: Character nl.
        ^sb contents
    ]
]
