-- =====================================================================
-- Findout Jornada · Migration 0063 · Matéria Charadas
-- (4 seções, 8 unidades, 16 lições, 96 questões)
-- Rodar no SQL Editor do Supabase depois da 0062. Idempotente: pode rodar de novo.
-- Depois de rodar, abra o painel: ele publica a nova versão sozinho.
-- Matéria comum, fora do Mapa do ENEM como Raciocínio Lógico: a constante
-- FORA_DO_MAPA em app/index.html ganha 'cha'.
-- Proposta: raciocínio lógico pelo lado da brincadeira, QUASE SEM CONTA.
-- Charadas clássicas, jogos de palavras, pegadinhas, pensamento lateral,
-- dedução, travessias, padrões de letras, analogias, códigos e parentesco.
-- As únicas questões com número são de garantia/estratégia (meias no escuro,
-- primeira pesagem das moedas), sem operação para fazer.
-- Regra do seed: o id da questão vem de md5(lição + enunciado); por isso cada enunciado é único dentro da lição.
-- As alternativas de múltipla escolha são escritas com a resposta na posição A e
-- embaralhadas no fim do arquivo (mesmo molde da 0019/0039/0045).
-- No fim, cadastra uma habilidade por unidade (molde da 0051).
-- =====================================================================

create or replace function public.fj_seed_q(p_mat text, p_uni text, p_lic text, p_ordem int, p_tipo text, p_enun text, p_dados jsonb, p_expl text, p_dif int default 2)
returns void language plpgsql as $$
declare uni uuid := md5('uni:' || p_uni)::uuid; lic uuid := md5('lic:' || p_lic)::uuid; qid uuid := md5('q:' || p_lic || '|' || p_enun)::uuid;
begin
  insert into public.questoes (id, materia_id, unidade_id, tipo, enunciado, dados, explicacao, status)
  values (qid, p_mat, uni, p_tipo, p_enun, p_dados || jsonb_build_object('dificuldade', p_dif), p_expl, 'publicada')
  on conflict (id) do nothing;
  insert into public.licao_questoes (licao_id, questao_id, ordem) values (lic, qid, p_ordem) on conflict do nothing;
end $$;

insert into public.materias (id, nome, sigla, cor, ativa, ordem) values
('cha', 'Charadas', 'CH', '#E67700', true, 21)
on conflict (id) do nothing;

insert into public.secoes (id, materia_id, titulo, ordem) values
(md5('sec:cha:classicas')::uuid, 'cha', 'Charadas clássicas', 0),
(md5('sec:cha:pegadinhas')::uuid, 'cha', 'Pegadinhas e pensamento lateral', 1),
(md5('sec:cha:enigmas')::uuid, 'cha', 'Enigmas de lógica', 2),
(md5('sec:cha:padroes')::uuid, 'cha', 'Padrões, códigos e relações', 3)
on conflict (id) do nothing;

insert into public.unidades (id, secao_id, titulo, ordem) values
(md5('uni:cha:oque')::uuid, md5('sec:cha:classicas')::uuid, 'O que é, o que é?', 0),
(md5('uni:cha:pal')::uuid, md5('sec:cha:classicas')::uuid, 'Jogos de palavras', 1),
(md5('uni:cha:peg')::uuid, md5('sec:cha:pegadinhas')::uuid, 'Pegadinhas', 0),
(md5('uni:cha:lat')::uuid, md5('sec:cha:pegadinhas')::uuid, 'Pensamento lateral', 1),
(md5('uni:cha:ded')::uuid, md5('sec:cha:enigmas')::uuid, 'Dedução', 0),
(md5('uni:cha:trav')::uuid, md5('sec:cha:enigmas')::uuid, 'Travessias e estratégias', 1),
(md5('uni:cha:pad')::uuid, md5('sec:cha:padroes')::uuid, 'Padrões e analogias', 0),
(md5('uni:cha:cod')::uuid, md5('sec:cha:padroes')::uuid, 'Códigos e parentesco', 1)
on conflict (id) do nothing;

insert into public.licoes (id, unidade_id, titulo, descricao, ordem) values
(md5('lic:cha:oque:1')::uuid, md5('uni:cha:oque')::uuid, 'Objetos do dia a dia', 'Tem dente e não morde, tem asa e não voa.', 0),
(md5('lic:cha:oque:2')::uuid, md5('uni:cha:oque')::uuid, 'Natureza e gente', 'Chuva, sombra, sal e a charada da Esfinge.', 1),
(md5('lic:cha:pal:1')::uuid, md5('uni:cha:pal')::uuid, 'Duplo sentido', 'Quando uma palavra quer dizer duas coisas.', 0),
(md5('lic:cha:pal:2')::uuid, md5('uni:cha:pal')::uuid, 'Letras escondidas', 'Letras, palíndromos e anagramas.', 1),
(md5('lic:cha:peg:1')::uuid, md5('uni:cha:peg')::uuid, 'Leia com atenção', 'O detalhe do enunciado que muda tudo.', 0),
(md5('lic:cha:peg:2')::uuid, md5('uni:cha:peg')::uuid, 'A resposta óbvia engana', 'Desconfie do primeiro palpite.', 1),
(md5('lic:cha:lat:1')::uuid, md5('uni:cha:lat')::uuid, 'Histórias misteriosas', 'Situações estranhas com explicação simples.', 0),
(md5('lic:cha:lat:2')::uuid, md5('uni:cha:lat')::uuid, 'Saídas criativas', 'Interruptores, bolas no buraco e outras ideias.', 1),
(md5('lic:cha:ded:1')::uuid, md5('uni:cha:ded')::uuid, 'Quem é quem', 'Pistas, exclusões e a tabela que resolve.', 0),
(md5('lic:cha:ded:2')::uuid, md5('uni:cha:ded')::uuid, 'Verdade ou mentira', 'Cavaleiros, patifes e dois guardas.', 1),
(md5('lic:cha:trav:1')::uuid, md5('uni:cha:trav')::uuid, 'Travessias clássicas', 'O lobo, a cabra, o repolho e um barco pequeno.', 0),
(md5('lic:cha:trav:2')::uuid, md5('uni:cha:trav')::uuid, 'Pesagens e escolhas', 'Balanças, meias no escuro e rótulos trocados.', 1),
(md5('lic:cha:pad:1')::uuid, md5('uni:cha:pad')::uuid, 'Sequências sem conta', 'Dias, meses, notas e planetas em fila.', 0),
(md5('lic:cha:pad:2')::uuid, md5('uni:cha:pad')::uuid, 'Analogias', 'A está para B assim como C está para…', 1),
(md5('lic:cha:cod:1')::uuid, md5('uni:cha:cod')::uuid, 'Mensagens cifradas', 'Cifra de César, língua do P e escrita ao contrário.', 0),
(md5('lic:cha:cod:2')::uuid, md5('uni:cha:cod')::uuid, 'Árvore da família', 'Quem é o filho da sogra da minha mãe?', 1)
on conflict (id) do nothing;

-- ---------------------------------------------------------------
-- cha:oque:1 · Objetos do dia a dia
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:1', 0, 'mc', $q$O que é, o que é? Tem dentes, mas não morde.$q$, $j${"opts":["O pente","A colher","A tesoura","O copo"],"a":0}$j$, $q$Os 'dentes' do pente são as pontinhas que desembaraçam o cabelo. A charada brinca com o sentido figurado de dente.$q$, 1);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:1', 1, 'mc', $q$O que é, o que é? Quanto mais se tira, maior fica.$q$, $j${"opts":["O buraco","A pilha de livros","O cabelo","A fila do banco"],"a":0}$j$, $q$Cada pá de terra tirada aumenta o buraco. Na maioria das coisas, tirar diminui; aqui é o contrário.$q$, 1);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:1', 2, 'mc', $q$O que é, o que é? Tem cabeça, tem dente, tem barba, não é bicho nem é gente.$q$, $j${"opts":["O alho","O pente","A vassoura","O martelo"],"a":0}$j$, $q$A cabeça de alho é formada por dentes, e as raízes finas na base parecem uma barba.$q$, 2);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:1', 3, 'tf', $q$Julgue a afirmação sobre a charada do piolho$q$, $j${"stmt":"Na charada 'O que é, o que é? Anda com os pés na cabeça', a resposta é o piolho.","a":true}$j$, $q$Verdadeiro: o piolho vive na cabeça das pessoas, então 'anda com os pés na cabeça'.$q$, 1);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:1', 4, 'bank', $q$Complete a frase com as respostas das charadas$q$, $j${"parts":["Tem pescoço, mas não tem cabeça: é a ","; tem coroa, mas não é rei: é o ","."],"a":["garrafa","abacaxi"],"extra":["mesa","rainha"]}$j$, $q$O gargalo é o 'pescoço' da garrafa; as folhas no topo do abacaxi formam a 'coroa'.$q$, 1);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:1', 5, 'match', $q$Associe a charada à resposta$q$, $j${"pairs":[["Tem asa, mas não voa","A xícara"],["Tem olho, mas não enxerga","A agulha"],["Tem boca, mas não fala","O rio"],["Tem pernas, mas não anda","A mesa"]]}$j$, $q$Asa da xícara, olho (buraco) da agulha, boca (foz) do rio e pernas da mesa: o truque é sempre o sentido figurado.$q$, 1);

-- cha:oque:2 · Natureza e gente
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:2', 0, 'mc', $q$O que é, o que é? Cai em pé e corre deitada.$q$, $j${"opts":["A chuva","A folha seca","A sombra","O vento"],"a":0}$j$, $q$A gota cai 'em pé', de cima para baixo, e depois escorre 'deitada' pelo chão.$q$, 1);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:2', 1, 'mc', $q$O que é, o que é? É seu, mas os outros usam mais do que você.$q$, $j${"opts":["O seu nome","O seu celular","A sua roupa","O seu cabelo"],"a":0}$j$, $q$Quase ninguém chama a si mesmo pelo nome; os outros o usam o tempo todo para falar com você.$q$, 2);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:2', 2, 'mc', $q$O que é, o que é? Anda sempre com você, mas some quando a luz se apaga.$q$, $j${"opts":["A sombra","O coração","A respiração","O pensamento"],"a":0}$j$, $q$A sombra só existe quando há luz. No escuro total, ela desaparece.$q$, 1);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:2', 3, 'tf', $q$Julgue a afirmação sobre a charada da escuridão$q$, $j${"stmt":"Na charada 'O que é, o que é? Quanto mais cresce, menos se vê', a resposta é a escuridão.","a":true}$j$, $q$Verdadeiro: quanto maior a escuridão, menos enxergamos.$q$, 2);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:2', 4, 'bank', $q$Complete a frase sobre a charada da Esfinge$q$, $j${"parts":["De manhã anda com quatro pés, ao meio-dia com dois e à tarde com três: a resposta da Esfinge é o ","; na velhice, o terceiro pé é a ","."],"a":["ser humano","bengala"],"extra":["cavalo","cadeira"]}$j$, $q$É a charada do mito de Édipo: o bebê engatinha, o adulto anda em dois pés e o idoso se apoia numa bengala. Manhã, meio-dia e tarde são as fases da vida.$q$, 2);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:2', 5, 'match', $q$Associe a charada da natureza à resposta$q$, $j${"pairs":[["Tem leito, mas não dorme","O rio"],["Nasce da água e na água desaparece","O sal"],["Voa sem asas e chora sem olhos","A nuvem"],["Quanto mais quente, mais fresco","O pão"]]}$j$, $q$O leito é o caminho do rio; o sal sai da água do mar e se dissolve nela; a nuvem 'chora' chuva; pão quentinho é pão fresco.$q$, 2);

-- ---------------------------------------------------------------
-- cha:pal:1 · Duplo sentido
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:1', 0, 'mc', $q$O que a vaca foi fazer no espaço?$q$, $j${"opts":["Visitar a Via Láctea","Procurar capim","Fugir do fazendeiro","Ver a Lua de perto"],"a":0}$j$, $q$Láctea vem de leite, e a vaca dá leite. A Via Láctea é a nossa galáxia.$q$, 1);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:1', 1, 'mc', $q$Por que o livro de matemática vive triste?$q$, $j${"opts":["Porque tem muitos problemas","Porque ninguém o abre","Porque perdeu a capa","Porque é pesado"],"a":0}$j$, $q$Problema é exercício de matemática e também é dificuldade na vida: duplo sentido.$q$, 1);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:1', 2, 'mc', $q$O que o tomate foi fazer no banco?$q$, $j${"opts":["Tirar extrato","Abrir uma conta","Pagar um boleto","Pedir empréstimo"],"a":0}$j$, $q$Extrato de tomate é um molho concentrado; extrato bancário é o resumo da conta.$q$, 1);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:1', 3, 'tf', $q$Julgue a afirmação sobre o duplo sentido$q$, $j${"stmt":"Muitas charadas funcionam porque uma palavra tem dois significados, como 'problema' (exercício e dificuldade).","a":true}$j$, $q$Verdadeiro: esse recurso se chama ambiguidade, e o humor nasce quando a resposta usa o sentido inesperado.$q$, 1);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:1', 4, 'bank', $q$Complete a frase sobre o recurso das charadas$q$, $j${"parts":["Quando a graça vem de uma palavra com dois sentidos, há ","; palavras com a mesma forma e sentidos diferentes, como 'manga' (fruta e parte da camisa), são ","."],"a":["ambiguidade","homônimas"],"extra":["rima","sinônimas"]}$j$, $q$Sinônimas têm formas diferentes e sentidos parecidos, o contrário das homônimas.$q$, 2);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:1', 5, 'match', $q$Associe a pergunta à resposta de duplo sentido$q$, $j${"pairs":[["Por que a planta não responde?","Porque é muda"],["Qual é o rei dos queijos?","O requeijão"],["Por que o jacaré tirou o filho da escola?","Porque ele réptil de ano"],["O que o pato disse para a pata?","Vem quá"]]}$j$, $q$Muda (planta jovem e quem não fala), re-queijão (rei + queijão), réptil soa como 'repetiu' e 'quá' soa como 'cá'.$q$, 1);

-- cha:pal:2 · Letras escondidas
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:2', 0, 'mc', $q$O que é, o que é? Está bem no meio do ovo.$q$, $j${"opts":["A letra V","A gema","A clara","A casca"],"a":0}$j$, $q$A palavra OVO tem três letras, e a do meio é o V. A charada fala da palavra, não do ovo de verdade.$q$, 2);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:2', 1, 'mc', $q$O que está no começo da rua, no meio da cara e no fim do mar?$q$, $j${"opts":["A letra R","O asfalto","O nariz","A areia"],"a":0}$j$, $q$Rua começa com R, cara tem R no meio e mar termina em R. A pergunta é sobre as palavras.$q$, 2);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:2', 2, 'mc', $q$Que letra aparece uma vez na palavra 'minuto', duas na palavra 'momento' e nenhuma na palavra 'século'?$q$, $j${"opts":["A letra M","A letra O","A letra T","A letra N"],"a":0}$j$, $q$Minuto tem um M, momento tem dois M e século não tem nenhum. O O também aparece em momento, mas duas vezes em 'momento' e uma em 'século'.$q$, 2);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:2', 3, 'tf', $q$Julgue a afirmação sobre a palavra ao contrário$q$, $j${"stmt":"A palavra 'amor' lida de trás para a frente forma 'Roma'.","a":true}$j$, $q$Verdadeiro: A-M-O-R ao contrário é R-O-M-A.$q$, 1);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:2', 4, 'bank', $q$Complete a frase sobre palíndromos$q$, $j${"parts":["Palavra que se lê igual nos dois sentidos, como 'osso' e 'radar', é um ","; um nome de pessoa que também é assim é ","."],"a":["palíndromo","Ana"],"extra":["anagrama","Maria"]}$j$, $q$Anagrama é outra coisa: trocar a ordem das letras para formar uma palavra nova.$q$, 2);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:2', 5, 'match', $q$Associe a palavra ao seu anagrama$q$, $j${"pairs":[["Pedra","Padre"],["Lago","Gola"],["Saco","Caso"],["Amor","Ramo"]]}$j$, $q$Anagramas usam exatamente as mesmas letras em outra ordem.$q$, 2);

-- ---------------------------------------------------------------
-- cha:peg:1 · Leia com atenção
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:1', 0, 'mc', $q$Um avião cai exatamente na fronteira entre o Brasil e a Argentina. Em que país enterram os sobreviventes?$q$, $j${"opts":["Em nenhum: sobreviventes não são enterrados","No Brasil","Na Argentina","No país de origem do voo"],"a":0}$j$, $q$Quem sobreviveu está vivo. A pegadinha distrai você com a fronteira.$q$, 1);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:1', 1, 'mc', $q$Quantos animais de cada espécie Moisés levou na arca?$q$, $j${"opts":["Nenhum: quem construiu a arca foi Noé","Dois","Sete","Um"],"a":0}$j$, $q$Na história bíblica, a arca é de Noé. O cérebro lê o nome errado sem perceber.$q$, 1);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:1', 2, 'mc', $q$O pai de Maria tem cinco filhas: Lalá, Lelé, Lili, Lolô e…$q$, $j${"opts":["Maria","Lulu","Lalá de novo","Não dá para saber"],"a":0}$j$, $q$O enunciado começa dizendo que ele é pai de Maria. O padrão das vogais é a isca.$q$, 1);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:1', 3, 'tf', $q$Julgue a afirmação sobre os meses$q$, $j${"stmt":"Todos os meses do ano têm 28 dias.","a":true}$j$, $q$Verdadeiro: todos têm pelo menos 28 dias. A pergunta não diz 'só 28'.$q$, 2);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:1', 4, 'bank', $q$Complete a frase sobre a corrida$q$, $j${"parts":["Se você ultrapassa o segundo colocado numa corrida, passa a ficar em "," lugar; ultrapassar o último colocado é ","."],"a":["segundo","impossível"],"extra":["primeiro","fácil"]}$j$, $q$Você toma o lugar de quem ultrapassou: o segundo. E ninguém está atrás do último para ultrapassá-lo.$q$, 2);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:1', 5, 'match', $q$Associe a pegadinha à resposta certa$q$, $j${"pairs":[["O que pesa mais: 1 kg de algodão ou 1 kg de ferro?","Pesam o mesmo"],["De que cor era o cavalo branco de Napoleão?","Branco"],["Um galo bota um ovo no telhado. Para que lado ele cai?","Galo não bota ovo"],["Que fruta nasce no pé de laranja?","A laranja"]]}$j$, $q$Em todas, a resposta já está na pergunta. A pressa faz a gente procurar algo difícil.$q$, 1);

-- cha:peg:2 · A resposta óbvia engana
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:2', 0, 'mc', $q$Um homem pode se casar com a irmã da sua viúva?$q$, $j${"opts":["Não, porque se ele tem viúva, ele já morreu","Sim, a lei permite","Só com autorização da família","Só depois de um ano"],"a":0}$j$, $q$Viúva é a mulher de um homem que morreu. Quem tem viúva não pode casar com mais ninguém.$q$, 2);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:2', 1, 'mc', $q$Que palavra está sempre escrita errada no dicionário?$q$, $j${"opts":["A palavra 'errada'","A palavra 'exceção'","Nenhuma","A primeira palavra"],"a":0}$j$, $q$No dicionário, a palavra 'errada' aparece escrita assim, E-R-R-A-D-A: ela está sempre escrita 'errada'.$q$, 2);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:2', 2, 'mc', $q$Um motorista de ônibus segue na contramão de uma rua de mão única, passa por um guarda e não é multado. Por quê?$q$, $j${"opts":["Ele estava andando a pé","O guarda estava distraído","Era domingo","O ônibus era da prefeitura"],"a":0}$j$, $q$Ser motorista é a profissão dele, não o que ele fazia naquele momento. Pedestre pode andar na calçada em qualquer sentido.$q$, 2);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:2', 3, 'tf', $q$Julgue a afirmação sobre a charada do 'nada'$q$, $j${"stmt":"Na charada 'O que é maior que Deus, pior que o diabo, os pobres têm e os ricos precisam?', a resposta é 'nada'.","a":true}$j$, $q$Verdadeiro: nada é maior que Deus, nada é pior que o diabo, os pobres não têm nada e os ricos não precisam de nada.$q$, 3);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:2', 4, 'bank', $q$Complete a frase sobre o jeito de pensar$q$, $j${"parts":["Nas pegadinhas, a primeira resposta que vem à cabeça costuma ser uma ","; o segredo é reler o "," antes de responder."],"a":["armadilha","enunciado"],"extra":["certeza","título"]}$j$, $q$A pegadinha é montada para que o palpite rápido erre. Reler devagar mostra o detalhe escondido.$q$, 1);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:2', 5, 'order', $q$Ordene o jeito de desarmar uma pegadinha$q$, $j${"items":["Ler a pergunta até o fim","Desconfiar da resposta imediata","Procurar a palavra que muda o sentido","Responder só o que foi perguntado"]}$j$, $q$A palavra que muda tudo costuma ser pequena: 'sobreviventes', 'viúva', 'a pé'.$q$, 2);

-- ---------------------------------------------------------------
-- cha:lat:1 · Histórias misteriosas
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:1', 0, 'mc', $q$Um homem mora no 10º andar. Todo dia desce de elevador até o térreo, mas, na volta, sobe só até o 7º e segue de escada, exceto em dias de chuva. Por quê?$q$, $j${"opts":["Ele é baixo e só alcança o botão do 7º; com chuva, aperta o 10º com o guarda-chuva","Ele faz exercício só em dias secos","O elevador quebra no 8º andar","Ele visita um vizinho no 7º"],"a":0}$j$, $q$O detalhe da chuva é a pista: ela traz um objeto comprido para a mão dele.$q$, 3);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:1', 1, 'mc', $q$Um pai e o filho sofrem um acidente. O pai morre e o menino vai para o hospital. A pessoa que vai operar diz: 'Não posso operá-lo, ele é meu filho!'. Como é possível?$q$, $j${"opts":["Quem vai operar é a mãe do menino","O pai não morreu de verdade","É o padrasto","É um engano do hospital"],"a":0}$j$, $q$Muita gente imagina um cirurgião homem sem perceber. A charada mostra como uma suposição esconde a resposta.$q$, 2);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:1', 2, 'mc', $q$Dois meninos nasceram no mesmo dia, mês e ano, da mesma mãe, mas não são gêmeos. Como?$q$, $j${"opts":["São trigêmeos: há um terceiro irmão","Um deles é adotado","Nasceram em hospitais diferentes","Um nasceu antes da meia-noite"],"a":0}$j$, $q$Gêmeos são dois. Se nasceram três juntos, são trigêmeos, e qualquer par deles 'não é gêmeo'.$q$, 3);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:1', 3, 'tf', $q$Julgue a afirmação sobre o pensamento lateral$q$, $j${"stmt":"Pensamento lateral é resolver um problema questionando suposições que o enunciado não fez.","a":true}$j$, $q$Verdadeiro: a expressão é do psicólogo Edward de Bono. A saída aparece quando se abandona o caminho óbvio.$q$, 1);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:1', 4, 'bank', $q$Complete a frase sobre os mistérios$q$, $j${"parts":["No pensamento lateral, o erro mais comum é "," algo que o enunciado não disse; a saída é fazer "," para testar cada ideia."],"a":["supor","perguntas"],"extra":["ler","contas"]}$j$, $q$Nos jogos de mistério em grupo, a turma faz perguntas de sim ou não até descobrir a história.$q$, 2);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:1', 5, 'match', $q$Associe o mistério à explicação$q$, $j${"pairs":[["Um homem passa 10 dias sem dormir e não fica cansado","Ele dorme à noite"],["Uma pessoa cai de uma escada de 10 metros e não se machuca","Caiu do primeiro degrau"],["Um homem olha um retrato e diz: não tenho irmãos, mas o pai dele é filho do meu pai","É o retrato do filho dele"],["Um homem leva o carro até um hotel e descobre que está falido","Ele joga um jogo de tabuleiro"]]}$j$, $q$'Dias' não incluem as noites; o degrau é baixo; 'o filho do meu pai', sem irmãos, sou eu; e o hotel é casa do tabuleiro.$q$, 3);

-- cha:lat:2 · Saídas criativas
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:2', 0, 'mc', $q$Um homem ficou na chuva sem guarda-chuva e sem chapéu, e nenhum fio de cabelo dele se molhou. Como?$q$, $j${"opts":["Ele é careca","Choveu pouco","Ele correu muito","Usou um saco plástico"],"a":0}$j$, $q$Sem cabelo, nenhum fio de cabelo se molha. A pergunta não disse que ele tinha cabelo.$q$, 1);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:2', 1, 'mc', $q$Uma bola de pingue-pongue caiu num buraco estreito e fundo no chão. Sem ferramentas, como tirá-la?$q$, $j${"opts":["Enchendo o buraco de água para a bola boiar","Soprando dentro do buraco","Cavando outro buraco ao lado","Esperando o vento"],"a":0}$j$, $q$A bola é oca e leve: a água a empurra para cima até a boca do buraco.$q$, 2);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:2', 2, 'mc', $q$Numa sala há três interruptores. Só um acende a lâmpada de outra sala, e você só pode ir até lá uma vez. Qual é a ideia que resolve?$q$, $j${"opts":["Usar o calor da lâmpada, além da luz","Ligar os três ao mesmo tempo","Desligar a energia do prédio","Pedir ajuda a outra pessoa"],"a":0}$j$, $q$Lâmpada acesa há minutos fica quente mesmo depois de desligada: isso dá uma terceira informação.$q$, 3);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:2', 3, 'tf', $q$Julgue a afirmação sobre as regras do jogo$q$, $j${"stmt":"Em charadas de saída criativa, vale usar recursos que o enunciado não proíbe, como a temperatura da lâmpada.","a":true}$j$, $q$Verdadeiro: o enunciado diz o que é proibido; o resto está liberado para a sua criatividade.$q$, 1);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:2', 4, 'bank', $q$Complete a frase sobre as soluções criativas$q$, $j${"parts":["Para tirar a bola do buraco, usa-se a força da água que a faz ","; no enigma dos interruptores, a pista extra é o "," da lâmpada."],"a":["boiar","calor"],"extra":["afundar","brilho"]}$j$, $q$Duas soluções que usam a física do dia a dia em vez de contas.$q$, 2);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:2', 5, 'order', $q$Ordene a solução dos três interruptores$q$, $j${"items":["Ligar o interruptor 1 e esperar alguns minutos","Desligar o 1 e ligar o 2","Ir até a sala da lâmpada","Acesa é o 2; apagada e quente é o 1; apagada e fria é o 3"]}$j$, $q$Uma única visita, três respostas possíveis: luz e calor separam os casos.$q$, 3);

-- ---------------------------------------------------------------
-- cha:ded:1 · Quem é quem
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:1', 0, 'mc', $q$Ana, Bia e Caio têm um gato, um cachorro e um peixe, um animal cada. Bia tem alergia a pelo e Caio não tem gato. Quem tem o cachorro?$q$, $j${"opts":["Caio","Ana","Bia","Não dá para saber"],"a":0}$j$, $q$Bia só pode ter o peixe. Caio não tem gato, então fica com o cachorro, e Ana com o gato.$q$, 2);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:1', 1, 'mc', $q$Lia, Mel e Nina vestem azul, verde e vermelho, uma cor cada. Mel está de verde e Lia não está de azul. Quem está de azul?$q$, $j${"opts":["Nina","Lia","Mel","Ninguém"],"a":0}$j$, $q$Mel fica com o verde. Lia não está de azul, então está de vermelho. Sobra o azul para Nina.$q$, 1);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:1', 2, 'mc', $q$Numa fila, Davi está atrás de Eva, e Eva está atrás de Fábio. Quem está no meio?$q$, $j${"opts":["Eva","Davi","Fábio","Não dá para saber"],"a":0}$j$, $q$A ordem é Fábio, Eva, Davi. Desenhar a fila resolve na hora.$q$, 1);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:1', 3, 'tf', $q$Julgue a afirmação sobre a ordem de chegada$q$, $j${"stmt":"Se Gil chegou antes de Hugo e Hugo chegou antes de Íris, então Íris chegou antes de Gil.","a":false}$j$, $q$Falso: a ordem é Gil, Hugo, Íris. Íris foi a última, depois de Gil.$q$, 1);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:1', 4, 'bank', $q$Complete a frase sobre o método$q$, $j${"parts":["Em problemas de quem é quem, montar uma "," ajuda muito; cada pista que exclui uma opção vira um "," na casa correspondente."],"a":["tabela","X"],"extra":["equação","ponto"]}$j$, $q$Com as linhas (pessoas) e colunas (opções), basta marcar X no que é impossível até sobrar uma casa por linha.$q$, 2);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:1', 5, 'match', $q$Resolva e associe: Rui, Sol, Téo e Uma praticam futebol, vôlei, xadrez e natação. Sol não usa bola nem entra na água, Uma é a única que entra na piscina e Rui não joga vôlei.$q$, $j${"pairs":[["Rui","Futebol"],["Sol","Xadrez"],["Téo","Vôlei"],["Uma","Natação"]]}$j$, $q$Sol: sem bola e sem água, só xadrez. Uma: natação. Rui não joga vôlei, então futebol. Sobra vôlei para Téo.$q$, 3);

-- cha:ded:2 · Verdade ou mentira
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:2', 0, 'mc', $q$Numa ilha, cavaleiros sempre dizem a verdade e patifes sempre mentem. Um morador diz: 'Eu sou patife'. Isso é possível?$q$, $j${"opts":["Não: nenhum morador da ilha conseguiria dizer isso","Sim, se ele for patife","Sim, se ele for cavaleiro","Só às vezes"],"a":0}$j$, $q$Um cavaleiro estaria mentindo, e um patife estaria dizendo a verdade. Os dois casos são impossíveis.$q$, 3);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:2', 1, 'mc', $q$Duas portas: uma leva à saída e a outra à prisão. Dois guardas, um que sempre mente e um que sempre diz a verdade, mas você não sabe quem é quem. Com uma só pergunta a um deles, o que fazer?$q$, $j${"opts":["Perguntar 'Que porta o outro guarda diria que é a saída?' e escolher a porta oposta","Perguntar 'Você mente?'","Perguntar qual é a saída e seguir a resposta","Perguntar o nome do outro guarda"],"a":0}$j$, $q$A resposta passa pelos dois guardas, então tem sempre uma mentira no caminho: ela aponta a prisão. Basta ir pela outra porta.$q$, 3);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:2', 2, 'mc', $q$Lucas diz: 'Marcos mente'. Marcos diz: 'Lucas e eu mentimos'. Cada um sempre mente ou sempre diz a verdade. Quem diz a verdade?$q$, $j${"opts":["Lucas","Marcos","Os dois","Nenhum dos dois"],"a":0}$j$, $q$Se Marcos dissesse a verdade, ele mentiria: contradição. Então Marcos mente, logo não é verdade que os dois mentem, e Lucas diz a verdade.$q$, 3);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:2', 3, 'tf', $q$Julgue a afirmação sobre o paradoxo do mentiroso$q$, $j${"stmt":"Na frase 'Esta frase é falsa', não é possível dizer que ela é verdadeira nem falsa sem cair em contradição.","a":true}$j$, $q$Verdadeiro: se é verdadeira, então é falsa; se é falsa, então é verdadeira. É o paradoxo do mentiroso, conhecido desde a Grécia antiga.$q$, 2);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:2', 4, 'bank', $q$Complete a frase sobre os cavaleiros e patifes$q$, $j${"parts":["Um cavaleiro sempre diz a ","; se uma suposição leva a uma ",", ela deve ser descartada."],"a":["verdade","contradição"],"extra":["mentira","resposta"]}$j$, $q$Supor, deduzir e procurar contradição: é o método de todos esses enigmas.$q$, 1);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:2', 5, 'order', $q$Ordene o raciocínio do enigma de Lucas e Marcos$q$, $j${"items":["Supor que Marcos diz a verdade","Perceber que então ele estaria mentindo: contradição","Concluir que Marcos mente","Concluir que Lucas diz a verdade"]}$j$, $q$Quando uma suposição se derruba sozinha, a contrária é a certa.$q$, 2);

-- ---------------------------------------------------------------
-- cha:trav:1 · Travessias clássicas
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:1', 0, 'mc', $q$Um fazendeiro precisa atravessar um rio com um lobo, uma cabra e um repolho. O barco leva ele e só mais um. O lobo come a cabra e a cabra come o repolho se ficarem sozinhos. O que ele leva primeiro?$q$, $j${"opts":["A cabra","O lobo","O repolho","Tanto faz"],"a":0}$j$, $q$Lobo e repolho podem ficar juntos. Se levasse o lobo ou o repolho, a cabra ficaria com seu par perigoso.$q$, 2);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:1', 1, 'mc', $q$Na mesma travessia, depois de levar a cabra, voltar sozinho e levar o lobo, o que o fazendeiro faz na volta?$q$, $j${"opts":["Traz a cabra de volta","Volta sozinho","Traz o lobo de volta","Leva o repolho junto"],"a":0}$j$, $q$Ele não pode deixar lobo e cabra juntos. Então traz a cabra, deixa-a na margem inicial e leva o repolho.$q$, 3);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:1', 2, 'mc', $q$Dois adultos e duas crianças precisam atravessar um rio num barco que leva um adulto OU duas crianças. Qual é o primeiro passo?$q$, $j${"opts":["As duas crianças atravessam juntas","Um adulto atravessa sozinho","Um adulto e uma criança atravessam","Os dois adultos atravessam"],"a":0}$j$, $q$Se um adulto fosse primeiro, ninguém traria o barco de volta para os outros. As crianças vão, uma volta, e só então um adulto atravessa.$q$, 3);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:1', 3, 'tf', $q$Julgue a afirmação sobre o lobo e o repolho$q$, $j${"stmt":"Na travessia do lobo, da cabra e do repolho, o lobo e o repolho podem ficar sozinhos juntos.","a":true}$j$, $q$Verdadeiro: o lobo não come repolho. Por isso a cabra é a peça que nunca pode ficar desacompanhada.$q$, 1);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:1', 4, 'bank', $q$Complete a frase sobre a peça-chave$q$, $j${"parts":["O que nunca pode ficar sozinho com os outros é a ","; por isso ela é a única que faz uma viagem de "," para a margem de origem."],"a":["cabra","volta"],"extra":["lobo","ida"]}$j$, $q$O segredo do enigma é aceitar levar algo de volta, um passo que parece andar para trás.$q$, 2);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:1', 5, 'order', $q$Ordene a travessia do lobo, da cabra e do repolho$q$, $j${"items":["Levar a cabra","Voltar sozinho e levar o lobo","Trazer a cabra de volta e levar o repolho","Voltar sozinho e levar a cabra"]}$j$, $q$Também funciona trocando lobo e repolho de lugar nos passos 2 e 3.$q$, 2);

-- cha:trav:2 · Pesagens e escolhas
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:2', 0, 'mc', $q$Você tem 9 moedas iguais, mas uma é mais leve, e uma balança de dois pratos. Qual é a melhor primeira pesagem?$q$, $j${"opts":["Colocar 3 moedas em cada prato e deixar 3 de fora","Colocar 4 moedas em cada prato","Pesar uma moeda contra outra","Colocar todas no mesmo prato"],"a":0}$j$, $q$A balança tem três resultados (pende para um lado, para o outro ou equilibra). Dividir em três grupos aproveita todos eles.$q$, 3);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:2', 1, 'mc', $q$Numa gaveta escura há meias pretas e brancas misturadas. Quantas meias você precisa tirar, no mínimo, para garantir um par da mesma cor?$q$, $j${"opts":["3","2","4","Metade da gaveta"],"a":0}$j$, $q$Com duas cores, as duas primeiras podem ser diferentes; a terceira obrigatoriamente repete uma delas.$q$, 2);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:2', 2, 'mc', $q$Três caixas têm os rótulos 'Maçãs', 'Laranjas' e 'Mistura', e todos os rótulos estão errados. Tirando uma só fruta de uma só caixa, de qual você deve tirar para acertar tudo?$q$, $j${"opts":["Da caixa 'Mistura'","Da caixa 'Maçãs'","Da caixa 'Laranjas'","De qualquer uma"],"a":0}$j$, $q$Como o rótulo está errado, a caixa 'Mistura' tem só um tipo de fruta: a fruta tirada revela qual. As outras duas se resolvem por exclusão.$q$, 3);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:2', 3, 'tf', $q$Julgue a afirmação sobre as caixas com rótulos errados$q$, $j${"stmt":"Se a fruta tirada da caixa 'Mistura' for uma maçã, essa caixa tem só maçãs.","a":true}$j$, $q$Verdadeiro: ela não pode ter mistura (o rótulo está errado), então tem só o tipo de fruta que saiu.$q$, 2);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:2', 4, 'bank', $q$Complete a frase sobre a balança$q$, $j${"parts":["Na balança de dois pratos, se os pratos ficam ",", a moeda leve está fora deles; se um prato sobe, ela está no prato mais ","."],"a":["equilibrados","alto"],"extra":["vazios","baixo"]}$j$, $q$O lado mais leve sobe. Equilíbrio quer dizer que a diferente ficou de fora.$q$, 2);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:2', 5, 'match', $q$Associe o enigma à primeira jogada$q$, $j${"pairs":[["9 moedas e uma mais leve","Pesar 3 contra 3"],["Rótulos todos errados","Abrir a caixa 'Mistura'"],["Meias de duas cores no escuro","Tirar 3 meias"],["Lobo, cabra e repolho","Levar a cabra"]]}$j$, $q$Em todos, o primeiro movimento é o que dá mais informação ou elimina o maior risco.$q$, 2);

-- ---------------------------------------------------------------
-- cha:pad:1 · Sequências sem conta
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:1', 0, 'mc', $q$Qual é a próxima letra: D, S, T, Q, Q, S, ?$q$, $j${"opts":["S","D","T","O"],"a":0}$j$, $q$São as iniciais dos dias da semana: domingo, segunda, terça, quarta, quinta, sexta e sábado.$q$, 2);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:1', 1, 'mc', $q$Qual é a próxima letra: J, F, M, A, M, J, ?$q$, $j${"opts":["J","A","S","M"],"a":0}$j$, $q$Iniciais dos meses: janeiro, fevereiro, março, abril, maio, junho e julho.$q$, 2);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:1', 2, 'mc', $q$Qual é a próxima letra: U, D, T, Q, C, ?$q$, $j${"opts":["S","D","O","N"],"a":0}$j$, $q$Iniciais dos números por extenso: um, dois, três, quatro, cinco, seis.$q$, 2);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:1', 3, 'tf', $q$Julgue a afirmação sobre a sequência de cores$q$, $j${"stmt":"Na sequência vermelho, laranja, amarelo, verde, azul…, o padrão são as cores do arco-íris.","a":true}$j$, $q$Verdadeiro: depois vêm anil e violeta. Nem todo padrão é numérico.$q$, 1);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:1', 4, 'bank', $q$Complete a frase sobre as sequências conhecidas$q$, $j${"parts":["A sequência 'dó, ré, mi, fá…' continua com ","; a sequência 'Mercúrio, Vênus, Terra…' continua com ","."],"a":["sol","Marte"],"extra":["lá","Júpiter"]}$j$, $q$Notas musicais: dó, ré, mi, fá, sol, lá, si. Planetas a partir do Sol: Mercúrio, Vênus, Terra, Marte.$q$, 1);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:1', 5, 'order', $q$Ordene as fases da Lua a partir da Lua nova$q$, $j${"items":["Nova","Crescente","Cheia","Minguante"]}$j$, $q$O ciclo dura cerca de 29 dias e recomeça na Lua nova.$q$, 1);

-- cha:pad:2 · Analogias
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:2', 0, 'mc', $q$Pássaro está para ninho assim como abelha está para:$q$, $j${"opts":["Colmeia","Mel","Flor","Ferrão"],"a":0}$j$, $q$A relação é 'animal e a casa que ele constrói'. Mel e flor têm a ver com a abelha, mas com outra relação.$q$, 1);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:2', 1, 'mc', $q$Pé está para sapato assim como mão está para:$q$, $j${"opts":["Luva","Anel","Dedo","Braço"],"a":0}$j$, $q$A relação é 'parte do corpo e o que a veste por inteiro'.$q$, 1);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:2', 2, 'mc', $q$Livro está para ler assim como música está para:$q$, $j${"opts":["Ouvir","Cantar","Dançar","Tocar"],"a":0}$j$, $q$A relação é 'obra e o sentido com que a recebemos'. Cantar e tocar são jeitos de fazer música, não de recebê-la.$q$, 2);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:2', 3, 'tf', $q$Julgue a afirmação sobre a analogia de opostos$q$, $j${"stmt":"Na analogia 'quente está para frio assim como alto está para baixo', a relação é de oposição.","a":true}$j$, $q$Verdadeiro: são pares de antônimos. Achar a relação do primeiro par é o passo principal.$q$, 1);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:2', 4, 'bank', $q$Complete a frase com as analogias$q$, $j${"parts":["Médico está para hospital assim como professor está para ","; dia está para Sol assim como noite está para ","."],"a":["escola","Lua"],"extra":["livro","sombra"]}$j$, $q$Profissional e local de trabalho; período e astro que aparece nele.$q$, 1);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:2', 5, 'match', $q$Complete cada analogia$q$, $j${"pairs":[["Peixe está para água","Pássaro está para ar"],["Vaca está para bezerro","Égua está para potro"],["Pintor está para pincel","Escritor está para caneta"],["Semente está para árvore","Ovo está para pássaro"]]}$j$, $q$Onde vive, mãe e filhote, profissional e ferramenta, origem e ser adulto.$q$, 2);

-- ---------------------------------------------------------------
-- cha:cod:1 · Mensagens cifradas
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:1', 0, 'mc', $q$No código em que cada letra vira a seguinte do alfabeto (A vira B, B vira C…), a mensagem 'GPHP' quer dizer:$q$, $j${"opts":["FOGO","JOGO","FOCO","GOLO"],"a":0}$j$, $q$Para decifrar, volte uma letra: G→F, P→O, H→G, P→O. É uma cifra de César com deslocamento 1.$q$, 2);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:1', 1, 'mc', $q$Na língua do P, em que se fala 'pe' antes de cada sílaba, 'pebopela' quer dizer:$q$, $j${"opts":["bola","bela","pele","bolo"],"a":0}$j$, $q$Tirando os 'pe': pe-BO + pe-LA = BO-LA.$q$, 1);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:1', 2, 'mc', $q$Lida de trás para a frente, a mensagem 'OGIMA' é:$q$, $j${"opts":["AMIGO","AMIGA","MAGIA","IMAGO"],"a":0}$j$, $q$O-G-I-M-A ao contrário é A-M-I-G-O.$q$, 1);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:1', 3, 'tf', $q$Julgue a afirmação sobre a cifra de César$q$, $j${"stmt":"A cifra de César troca cada letra por outra que fica um número fixo de posições à frente no alfabeto.","a":true}$j$, $q$Verdadeiro: o nome vem de Júlio César, que usava esse código em mensagens militares.$q$, 2);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:1', 4, 'bank', $q$Complete a frase sobre os códigos$q$, $j${"parts":["Trocar as letras por uma regra é "," uma mensagem; desfazer a regra para lê-la é ","."],"a":["cifrar","decifrar"],"extra":["apagar","copiar"]}$j$, $q$A criptografia dos aplicativos de mensagem faz a mesma coisa, com regras muito mais difíceis.$q$, 1);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:1', 5, 'match', $q$Associe o código ao jeito de escrever$q$, $j${"pairs":[["Código Morse","Pontos e traços"],["Braille","Pontinhos em relevo"],["Cifra de César","Letras deslocadas no alfabeto"],["Língua do P","Sílabas com 'pe' na frente"]]}$j$, $q$O Morse surgiu para o telégrafo; o Braille permite que pessoas cegas leiam pelo tato.$q$, 1);

-- cha:cod:2 · Árvore da família
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:2', 0, 'mc', $q$A irmã da minha mãe é minha:$q$, $j${"opts":["Tia","Prima","Avó","Sobrinha"],"a":0}$j$, $q$Irmãos dos pais são tios.$q$, 1);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:2', 1, 'mc', $q$Quem é o único filho da sogra da minha mãe?$q$, $j${"opts":["O meu pai","O meu tio","O meu avô","Eu mesmo"],"a":0}$j$, $q$A sogra da minha mãe é a mãe do meu pai. Se ela tem um único filho, ele é o meu pai.$q$, 3);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:2', 2, 'mc', $q$Ana olha uma foto e diz: 'A mãe dessa menina é a única filha da minha mãe'. Quem está na foto?$q$, $j${"opts":["A filha de Ana","A própria Ana","A irmã de Ana","A sobrinha de Ana"],"a":0}$j$, $q$A única filha da mãe de Ana é a própria Ana. Então a menina da foto é filha dela.$q$, 3);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:2', 3, 'tf', $q$Julgue a afirmação sobre o filho do tio$q$, $j${"stmt":"O filho do meu tio é meu sobrinho.","a":false}$j$, $q$Falso: o filho do meu tio é meu primo. Sobrinho é o filho do meu irmão ou da minha irmã.$q$, 1);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:2', 4, 'bank', $q$Complete a frase sobre o parentesco$q$, $j${"parts":["O pai do meu pai é meu ","; a filha do meu irmão é minha ","."],"a":["avô","sobrinha"],"extra":["tio","prima"]}$j$, $q$Subir uma geração a partir dos pais dá os avós; descer a partir dos irmãos dá os sobrinhos.$q$, 1);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:2', 5, 'match', $q$Associe a descrição ao parentesco$q$, $j${"pairs":[["Mãe da minha mãe","Avó"],["Irmão do meu pai","Tio"],["Filha da minha tia","Prima"],["Marido da minha irmã","Cunhado"]]}$j$, $q$Desenhar a árvore da família, com gerações em linhas, resolve qualquer charada de parentesco.$q$, 1);

-- Função auxiliar não é mais necessária
drop function if exists public.fj_seed_q(text, text, text, int, text, text, jsonb, text, int);

-- ---------------------------------------------------------------
-- Embaralha as alternativas de múltipla escolha desta matéria
-- (escritas acima com a resposta na posição A; mesmo molde da 0019/0039)
-- ---------------------------------------------------------------
alter table public.questoes disable trigger auditoria_questoes;
do $$
declare q record; n int; perm int[]; novo jsonb; na int;
begin
  for q in select id, dados from public.questoes where tipo = 'mc' and materia_id = 'cha' loop
    n := coalesce(jsonb_array_length(q.dados->'opts'), 0);
    if n < 2 then continue; end if;
    select array_agg(i order by random()) into perm from generate_series(0, n - 1) i;
    select jsonb_agg(q.dados->'opts'->perm[i] order by i) into novo from generate_series(1, n) i;
    na := coalesce(array_position(perm, coalesce((q.dados->>'a')::int, 0)), 1) - 1;
    update public.questoes set dados = dados || jsonb_build_object('opts', novo, 'a', na) where id = q.id;
  end loop;
end $$;
alter table public.questoes enable trigger auditoria_questoes;

-- ---------------------------------------------------------------
-- Habilidades: uma por unidade (molde da 0051), referencial 'propria'
-- ---------------------------------------------------------------
alter table public.habilidades disable trigger auditoria_habilidades;
alter table public.questao_habilidades disable trigger auditoria_questao_habilidades;

insert into public.habilidades (id, codigo, nome, descricao, materia_id, referencial) values
(md5('hab:CHA-OQUE')::uuid, 'CHA-OQUE', 'Charadas de sentido figurado', 'Resolver charadas do tipo "o que é, o que é?" reconhecendo o sentido figurado das palavras.', 'cha', 'propria'),
(md5('hab:CHA-PAL')::uuid,  'CHA-PAL',  'Jogos de palavras', 'Perceber duplo sentido, letras escondidas, palíndromos e anagramas.', 'cha', 'propria'),
(md5('hab:CHA-PEG')::uuid,  'CHA-PEG',  'Leitura atenta de pegadinhas', 'Identificar no enunciado a palavra que muda o sentido e desconfiar da resposta imediata.', 'cha', 'propria'),
(md5('hab:CHA-LAT')::uuid,  'CHA-LAT',  'Pensamento lateral', 'Questionar suposições não ditas e encontrar saídas criativas para situações estranhas.', 'cha', 'propria'),
(md5('hab:CHA-DED')::uuid,  'CHA-DED',  'Dedução e verdade ou mentira', 'Resolver associações com tabelas e enigmas de quem mente por suposição e contradição.', 'cha', 'propria'),
(md5('hab:CHA-TRAV')::uuid, 'CHA-TRAV', 'Travessias e estratégias', 'Planejar sequências de movimentos e escolher a jogada que dá mais informação.', 'cha', 'propria'),
(md5('hab:CHA-PAD')::uuid,  'CHA-PAD',  'Padrões e analogias', 'Reconhecer padrões não numéricos e a relação entre pares de palavras.', 'cha', 'propria'),
(md5('hab:CHA-COD')::uuid,  'CHA-COD',  'Códigos e parentesco', 'Cifrar e decifrar mensagens simples e resolver relações de parentesco.', 'cha', 'propria')
on conflict (id) do nothing;

insert into public.questao_habilidades (questao_id, habilidade_id)
select q.id, h.id
from (values
  ('uni:cha:oque', 'CHA-OQUE'), ('uni:cha:pal', 'CHA-PAL'), ('uni:cha:peg', 'CHA-PEG'), ('uni:cha:lat', 'CHA-LAT'),
  ('uni:cha:ded', 'CHA-DED'), ('uni:cha:trav', 'CHA-TRAV'), ('uni:cha:pad', 'CHA-PAD'), ('uni:cha:cod', 'CHA-COD')
) m(uni, cod)
join public.questoes q on q.unidade_id = md5(m.uni)::uuid
join public.habilidades h on h.codigo = m.cod
on conflict do nothing;

alter table public.habilidades enable trigger auditoria_habilidades;
alter table public.questao_habilidades enable trigger auditoria_questao_habilidades;

insert into public.schema_versao (versao) values (63) on conflict do nothing;
