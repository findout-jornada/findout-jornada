-- =====================================================================
-- Findout Jornada · Migration 0064 · Charadas mais difíceis
-- Rodar no SQL Editor do Supabase depois da 0063. Idempotente: pode rodar de novo.
-- Depois de rodar, abra o painel: ele publica a nova versão sozinho.
--
-- Troca as 96 questões da matéria Charadas (0063) por uma versão mais difícil,
-- mantendo seções, unidades e lições (o progresso dos alunos por lição fica).
-- Continua quase sem conta: a dificuldade vem de leitura atenta, suposições
-- escondidas, dedução com várias pistas, palíndromos, anagramas e códigos.
-- As questões antigas são apagadas: licao_questoes, questao_habilidades e erros
-- vão junto (cascade) e as tentativas já registradas ficam, com questao_id nulo.
-- Regra do seed: o id da questão vem de md5(lição + enunciado).
-- MC escritas com a resposta na posição A e embaralhadas no fim (molde da 0045).
-- =====================================================================

alter table public.questoes disable trigger auditoria_questoes;
delete from public.questoes where materia_id = 'cha';
alter table public.questoes enable trigger auditoria_questoes;

create or replace function public.fj_seed_q(p_mat text, p_uni text, p_lic text, p_ordem int, p_tipo text, p_enun text, p_dados jsonb, p_expl text, p_dif int default 2)
returns void language plpgsql as $$
declare uni uuid := md5('uni:' || p_uni)::uuid; lic uuid := md5('lic:' || p_lic)::uuid; qid uuid := md5('q:' || p_lic || '|' || p_enun)::uuid;
begin
  insert into public.questoes (id, materia_id, unidade_id, tipo, enunciado, dados, explicacao, status)
  values (qid, p_mat, uni, p_tipo, p_enun, p_dados || jsonb_build_object('dificuldade', p_dif), p_expl, 'publicada')
  on conflict (id) do nothing;
  insert into public.licao_questoes (licao_id, questao_id, ordem) values (lic, qid, p_ordem) on conflict do nothing;
end $$;

update public.licoes set descricao = d.descricao from (values
  ('cha:oque:1', 'Mapas sem água, segredos que somem e caixões.'),
  ('cha:oque:2', 'O futuro, o fogo, a montanha e o horizonte.'),
  ('cha:pal:1', 'Trocadilhos que só funcionam em voz alta.'),
  ('cha:pal:2', 'Palíndromos, anagramas e letras de lugar certo.'),
  ('cha:peg:1', 'Aniversários estranhos, ovelhas e fósforos.'),
  ('cha:peg:2', 'O urso branco, as sete irmãs e o nada.'),
  ('cha:lat:1', 'O soluço, o aquário e o elevador.'),
  ('cha:lat:2', 'Aviões parados, bolas no buraco e interruptores.'),
  ('cha:ded:1', 'Cadeiras, casas, profissões e idades com várias pistas.'),
  ('cha:ded:2', 'Cavaleiros, patifes, guardas e o paradoxo do mentiroso.'),
  ('cha:trav:1', 'O lobo, a cabra, o repolho e quem traz o barco.'),
  ('cha:trav:2', 'Balanças, meias de três cores e rótulos trocados.'),
  ('cha:pad:1', 'Letras que escondem listas e a sequência que se descreve.'),
  ('cha:pad:2', 'Coletivos, partes e todos, causas e remédios.'),
  ('cha:cod:1', 'César com deslocamento 3, vogais numeradas e língua do P.'),
  ('cha:cod:2', 'O retrato, a sogra da mãe e o bisavô.')
) d(chave, descricao) where public.licoes.id = md5('lic:' || d.chave)::uuid;

-- ---------------------------------------------------------------
-- cha:oque:1 · Objetos do dia a dia
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:1', 0, 'mc', $q$O que é, o que é? Quem faz, faz para vender; quem compra não usa; quem usa não vê.$q$, $j${"opts":["O caixão","O presente surpresa","A peruca","O ingresso"],"a":0}$j$, $q$O marceneiro vende, a família compra e quem 'usa' já morreu, então não vê. Cada trecho elimina uma alternativa.$q$, 3);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:1', 1, 'mc', $q$O que é, o que é? Se você tem, quer contar; se conta, deixa de ter.$q$, $j${"opts":["Um segredo","Uma dúvida","Dinheiro","Uma piada"],"a":0}$j$, $q$Contar um segredo faz ele deixar de ser segredo. Piada contada continua sendo piada.$q$, 3);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:1', 2, 'mc', $q$O que é, o que é? Tem cidades, mas não tem casas; tem florestas, mas não tem árvores; tem rios, mas não tem água.$q$, $j${"opts":["O mapa","O livro de história","O globo de neve","A maquete"],"a":0}$j$, $q$O mapa mostra cidades, florestas e rios só como desenho. Uma maquete teria casinhas e arvorezinhas.$q$, 2);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:1', 3, 'tf', $q$Julgue a afirmação sobre a charada dos passos$q$, $j${"stmt":"Na charada 'O que é, o que é? Quanto mais você tira, mais deixa para trás', a resposta pode ser 'passos'.","a":true}$j$, $q$Verdadeiro: quem 'tira' (dá) passos deixa pegadas para trás. A charada joga com dois sentidos de 'tirar' e 'deixar'.$q$, 3);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:1', 4, 'bank', $q$Complete a frase com as respostas das charadas$q$, $j${"parts":["Fica cheia de buracos e ainda assim segura água: é a ","; anda o dia inteiro e nunca sai do lugar: é o ","."],"a":["esponja","relógio"],"extra":["peneira","vento"]}$j$, $q$A peneira também tem buracos, mas deixa a água passar. Os ponteiros do relógio 'andam' sem que ele saia da parede.$q$, 2);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:1', 5, 'match', $q$Associe a charada à resposta$q$, $j${"pairs":[["Quanto mais seca, mais molhada fica","A toalha"],["Quebra quando você diz o nome dele","O silêncio"],["Sobe e desce sem sair do lugar","A escada"],["Vive cheio de palavras e não fala nenhuma","O dicionário"]]}$j$, $q$A toalha seca você e fica molhada; dizer 'silêncio' já quebra o silêncio; a escada leva gente para cima e para baixo parada.$q$, 3);

-- cha:oque:2 · Natureza e gente
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:2', 0, 'mc', $q$O que é, o que é? Está sempre à sua frente, mas você nunca consegue ver.$q$, $j${"opts":["O futuro","O nariz","O horizonte","O vento"],"a":0}$j$, $q$O futuro está 'à frente' no tempo, e ninguém o vê. O horizonte dá para ver; o nariz, de canto de olho, também.$q$, 3);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:2', 1, 'mc', $q$O que é, o que é? Dá para segurar sem usar as mãos nem os braços.$q$, $j${"opts":["A respiração","A sombra","O sono","A fome"],"a":0}$j$, $q$'Segurar a respiração' (prender o fôlego) não usa as mãos. Fome e sono a gente aguenta, mas não 'segura' no mesmo sentido.$q$, 3);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:2', 2, 'mc', $q$O que é, o que é? Quanto mais você alimenta, mais forte fica; se der água, morre.$q$, $j${"opts":["O fogo","A planta","O peixe","A preguiça"],"a":0}$j$, $q$O fogo se 'alimenta' de lenha e se apaga com água. A planta precisa justamente de água.$q$, 2);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:2', 3, 'tf', $q$Julgue a afirmação sobre a charada do vento$q$, $j${"stmt":"Na charada 'O que é, o que é? Corre, mas nunca anda; tem boca, mas nunca fala; tem cama, mas nunca dorme', a resposta é o vento.","a":false}$j$, $q$Falso: é o rio. Ele corre, tem boca (a foz) e cama (o leito). O vento corre, mas não tem boca nem leito.$q$, 3);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:2', 4, 'bank', $q$Complete a frase com as charadas da natureza$q$, $j${"parts":["Ninguém consegue alcançá-lo, porque ele recua quando você anda: é o ","; quanto mais cresce, menos se enxerga: é a ","."],"a":["horizonte","escuridão"],"extra":["vento","luz"]}$j$, $q$O horizonte é a linha onde céu e terra parecem se encontrar, e ela se afasta junto com você.$q$, 2);
select public.fj_seed_q('cha', 'cha:oque', 'cha:oque:2', 5, 'match', $q$Associe a charada da natureza à resposta$q$, $j${"pairs":[["Tem raízes que ninguém vê e é mais alta que as árvores","A montanha"],["Voa sem asas e chora sem olhos","A nuvem"],["Quanto mais quente, mais fresco","O pão"],["Nasce da água e na água desaparece","O sal"]]}$j$, $q$A primeira é de 'O Hobbit', de Tolkien. Pão quentinho é pão fresco, e o sal sai do mar e se dissolve na água.$q$, 3);

-- ---------------------------------------------------------------
-- cha:pal:1 · Duplo sentido
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:1', 0, 'mc', $q$Qual é o animal que anda com as patas?$q$, $j${"opts":["O pato","A centopeia","O cavalo","A aranha"],"a":0}$j$, $q$'Patas' são pés e também as fêmeas do pato. O pato anda junto com as patas.$q$, 3);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:1', 1, 'mc', $q$Qual é o doce preferido do átomo?$q$, $j${"opts":["Pé de molécula","Brigadeiro","Quindim","Paçoca"],"a":0}$j$, $q$Pé de moleque vira 'pé de molécula', e átomos formam moléculas.$q$, 3);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:1', 2, 'mc', $q$Qual é o contrário de 'volátil'?$q$, $j${"opts":["Vem cá, sobrinho","Sólido","Pesado","Parado"],"a":0}$j$, $q$Dito em voz alta, 'volátil' soa como 'vou lá, tio'. O contrário é 'vem cá, sobrinho'. As outras respostas seriam as da química.$q$, 3);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:1', 3, 'tf', $q$Julgue a afirmação sobre o trocadilho do café$q$, $j${"stmt":"Na piada 'Qual é o café mais perigoso do mundo? O ex-presso', o humor vem de uma palavra que soa como outra.","a":true}$j$, $q$Verdadeiro: 'expresso' soa como 'ex-preso'. Trocadilhos só funcionam quando são ditos em voz alta.$q$, 2);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:1', 4, 'bank', $q$Complete a frase sobre os trocadilhos$q$, $j${"parts":["Palavras com o mesmo som e escrita diferente, como 'concerto' e 'conserto', são ","; a piada que joga com isso é um ","."],"a":["homófonas","trocadilho"],"extra":["sinônimas","provérbio"]}$j$, $q$Homo (igual) + fono (som). Sinônimas têm sentido parecido; provérbio é um ditado popular.$q$, 3);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:1', 5, 'match', $q$Associe a pergunta ao trocadilho$q$, $j${"pairs":[["O que o zero disse para o oito?","Que cinto bonito!"],["Qual é a cidade brasileira que não tem táxi?","Uberlândia"],["O que uma impressora disse para a outra?","Essa folha é sua ou é impressão minha?"],["Por que o elefante não pega fogo?","Porque ele já é cinza"]]}$j$, $q$O 8 parece um 0 de cinto; Uber no nome da cidade; impressão (sensação e folha impressa); cinza (cor e resto do fogo).$q$, 2);

-- cha:pal:2 · Letras escondidas
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:2', 0, 'mc', $q$O que está no fim do amor, no começo da raiva e no meio da carta?$q$, $j${"opts":["A letra R","A saudade","O beijo","A letra A"],"a":0}$j$, $q$AMOR termina em R, RAIVA começa com R e CARTA tem o R bem no meio. O A está no começo de 'amor', não no fim.$q$, 3);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:2', 1, 'mc', $q$Qual destas palavras, lida de trás para a frente, vira outra palavra com outro sentido?$q$, $j${"opts":["Ator","Casa","Livro","Mesa"],"a":0}$j$, $q$ATOR ao contrário é ROTA. Casa vira 'asac', livro vira 'orvil' e mesa vira 'asem'.$q$, 3);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:2', 2, 'mc', $q$A frase 'Socorram-me, subi no ônibus em Marrocos' tem uma curiosidade. Qual?$q$, $j${"opts":["Sem espaços e acentos, ela é igual lida de trás para a frente","Tem todas as letras do alfabeto","Não tem nenhuma vogal repetida","Cada palavra começa com a letra seguinte"],"a":0}$j$, $q$É um palíndromo: SOCORRAMMESUBINOONIBUSEMMARROCOS é a mesma sequência nos dois sentidos.$q$, 3);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:2', 3, 'tf', $q$Julgue a afirmação sobre o palíndromo de Roma$q$, $j${"stmt":"A frase 'Roma me tem amor', sem os espaços, tem as mesmas letras na mesma ordem nos dois sentidos.","a":true}$j$, $q$Verdadeiro: ROMAMETEMAMOR de trás para a frente é ROMAMETEMAMOR.$q$, 2);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:2', 4, 'bank', $q$Complete a frase sobre o romance de José de Alencar$q$, $j${"parts":["Trocando a ordem das letras de 'Iracema', forma-se ","; esse tipo de troca de letras se chama ","."],"a":["América","anagrama"],"extra":["Iraque","palíndromo"]}$j$, $q$I-R-A-C-E-M-A tem as mesmas letras de A-M-E-R-I-C-A. Muita gente vê nisso um símbolo do encontro entre indígenas e europeus no romance.$q$, 3);
select public.fj_seed_q('cha', 'cha:pal', 'cha:pal:2', 5, 'match', $q$Associe a palavra ao seu anagrama$q$, $j${"pairs":[["Alegria","Alergia"],["Lâmina","Animal"],["Porta","Tropa"],["Ostra","Astro"]]}$j$, $q$As mesmas letras, em outra ordem, formam outra palavra (sem contar o acento).$q$, 3);

-- ---------------------------------------------------------------
-- cha:peg:1 · Leia com atenção
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:1', 0, 'mc', $q$Um homem diz: 'Anteontem eu tinha 17 anos e no ano que vem vou fazer 20'. Isso é possível?$q$, $j${"opts":["Sim, se ele faz aniversário em 31 de dezembro e disse isso em 1º de janeiro","Não, é impossível","Sim, se ele nasceu num ano bissexto","Só se ele estiver mentindo"],"a":0}$j$, $q$Em 30/12 tinha 17, fez 18 em 31/12, faz 19 em dezembro deste ano e 20 em dezembro do ano que vem.$q$, 3);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:1', 1, 'mc', $q$Um fazendeiro tinha 17 ovelhas. Todas morreram, menos 9. Quantas sobraram?$q$, $j${"opts":["9","8","17","Nenhuma"],"a":0}$j$, $q$'Todas, menos 9' quer dizer que 9 não morreram. A frase empurra você para fazer 17 − 9.$q$, 2);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:1', 2, 'mc', $q$Você entra num quarto escuro com um único fósforo. Lá há uma vela, um lampião e um fogão a lenha. O que você acende primeiro?$q$, $j${"opts":["O fósforo","A vela","O lampião","O fogão a lenha"],"a":0}$j$, $q$Sem acender o fósforo, não dá para acender mais nada.$q$, 2);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:1', 3, 'tf', $q$Julgue a afirmação sobre o casamento$q$, $j${"stmt":"Um homem não pode se casar com a irmã da sua viúva, porque, se ele tem viúva, já morreu.","a":true}$j$, $q$Verdadeiro: viúva é a esposa de um homem que morreu.$q$, 2);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:1', 4, 'bank', $q$Complete a frase sobre os comprimidos$q$, $j${"parts":["O médico manda tomar 3 comprimidos, um a cada meia hora. Eles acabam em "," hora, porque o primeiro é tomado logo no ","."],"a":["uma","início"],"extra":["uma e meia","fim"]}$j$, $q$Primeiro no minuto zero, segundo em 30 minutos, terceiro em 60. O palpite rápido diz uma hora e meia.$q$, 3);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:1', 5, 'match', $q$Associe a situação à resposta certa$q$, $j${"pairs":[["Numa corrida, você ultrapassa o segundo colocado","Fica em segundo"],["Numa corrida, você ultrapassa o último colocado","Impossível"],["Todas as ovelhas morreram, menos 9","Sobraram 9"],["Um galo bota um ovo no telhado","Galo não bota ovo"]]}$j$, $q$Ultrapassar o segundo coloca você no lugar dele; ninguém fica atrás do último para ultrapassá-lo.$q$, 3);

-- cha:peg:2 · A resposta óbvia engana
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:2', 0, 'mc', $q$Um homem constrói uma casa em que todas as quatro paredes têm janelas voltadas para o sul. Um urso passa perto da casa. De que cor é o urso?$q$, $j${"opts":["Branco","Marrom","Preto","Não dá para saber"],"a":0}$j$, $q$Só existe um lugar onde todas as direções apontam para o sul: o Polo Norte. Lá, o urso é o urso-polar.$q$, 3);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:2', 1, 'mc', $q$Uma mulher tem 7 filhas, e cada filha tem um irmão. Quantos filhos e filhas ela tem ao todo?$q$, $j${"opts":["8","14","7","15"],"a":0}$j$, $q$O irmão é o mesmo para as 7. São 7 filhas e 1 filho.$q$, 3);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:2', 2, 'mc', $q$Que palavra está sempre escrita errada no dicionário?$q$, $j${"opts":["A palavra 'errada'","A palavra 'exceção'","Nenhuma","A última palavra"],"a":0}$j$, $q$No dicionário, a palavra 'errada' aparece escrita assim: E-R-R-A-D-A. Ela está sempre escrita 'errada'.$q$, 2);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:2', 3, 'tf', $q$Julgue a afirmação sobre a charada do 'nada'$q$, $j${"stmt":"Na charada 'O que é maior que Deus, pior que o diabo, os pobres têm e os ricos precisam?', a resposta é 'nada'.","a":true}$j$, $q$Verdadeiro: nada é maior que Deus, nada é pior que o diabo, os pobres não têm nada e os ricos não precisam de nada.$q$, 3);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:2', 4, 'bank', $q$Complete a frase sobre o jeito de pensar$q$, $j${"parts":["Nas pegadinhas, a primeira resposta que vem à cabeça costuma ser uma ","; o segredo é reler o "," antes de responder."],"a":["armadilha","enunciado"],"extra":["certeza","título"]}$j$, $q$A pegadinha é montada para que o palpite rápido erre. Reler devagar mostra o detalhe escondido.$q$, 1);
select public.fj_seed_q('cha', 'cha:peg', 'cha:peg:2', 5, 'order', $q$Ordene o jeito de desarmar uma pegadinha$q$, $j${"items":["Ler a pergunta até o fim","Desconfiar da resposta imediata","Procurar a palavra que muda o sentido","Responder só o que foi perguntado"]}$j$, $q$A palavra que muda tudo costuma ser pequena: 'menos', 'viúva', 'cada'.$q$, 2);

-- ---------------------------------------------------------------
-- cha:lat:1 · Histórias misteriosas
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:1', 0, 'mc', $q$Um homem mora no 10º andar. Todo dia desce de elevador até o térreo, mas, na volta, sobe só até o 7º e segue de escada, exceto em dias de chuva. Por quê?$q$, $j${"opts":["Ele é baixo e só alcança o botão do 7º; com chuva, aperta o 10º com o guarda-chuva","Ele faz exercício só em dias secos","O elevador quebra no 8º andar","Ele visita um vizinho no 7º"],"a":0}$j$, $q$O detalhe da chuva é a pista: ela traz um objeto comprido para a mão dele.$q$, 3);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:1', 1, 'mc', $q$Um homem entra num bar e pede um copo d'água. O garçom aponta uma arma de brinquedo para ele. O homem agradece e vai embora satisfeito. Por quê?$q$, $j${"opts":["Ele estava com soluço, e o susto fez passar","Ele era ator e estava ensaiando","O garçom era seu amigo","Ele queria testar a segurança do bar"],"a":0}$j$, $q$Água e susto são remédios caseiros para soluço. O garçom resolveu o problema de um jeito mais rápido.$q$, 3);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:1', 2, 'mc', $q$Romeu e Julieta são encontrados mortos no chão da sala, entre cacos de vidro e uma poça d'água. Não há marcas nos corpos. O que aconteceu?$q$, $j${"opts":["São peixes: o aquário caiu e quebrou","Foram envenenados","Escorregaram na água","Uma janela se quebrou durante uma tempestade"],"a":0}$j$, $q$Ninguém disse que Romeu e Julieta eram pessoas. Vidro e água são o aquário.$q$, 3);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:1', 3, 'tf', $q$Julgue a afirmação sobre o pensamento lateral$q$, $j${"stmt":"Pensamento lateral é resolver um problema questionando suposições que o enunciado não fez.","a":true}$j$, $q$Verdadeiro: a expressão é do psicólogo Edward de Bono. A saída aparece quando se abandona o caminho óbvio.$q$, 1);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:1', 4, 'bank', $q$Complete a frase sobre os mistérios$q$, $j${"parts":["No pensamento lateral, o erro mais comum é "," algo que o enunciado não disse; a saída é fazer "," para testar cada ideia."],"a":["supor","perguntas"],"extra":["ler","contas"]}$j$, $q$Nos jogos de mistério em grupo, a turma faz perguntas de sim ou não até descobrir a história.$q$, 2);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:1', 5, 'match', $q$Associe o mistério à explicação$q$, $j${"pairs":[["Um homem passa 10 dias sem dormir e não fica cansado","Ele dorme à noite"],["Uma pessoa cai de uma escada de 10 metros e não se machuca","Caiu do primeiro degrau"],["Dois meninos nasceram no mesmo dia, da mesma mãe, e não são gêmeos","São trigêmeos"],["Um homem leva o carro até um hotel e descobre que está falido","Ele joga um jogo de tabuleiro"]]}$j$, $q$'Dias' não incluem as noites; o degrau é baixo; com um terceiro irmão, são trigêmeos; o hotel é uma casa do tabuleiro.$q$, 3);

-- cha:lat:2 · Saídas criativas
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:2', 0, 'mc', $q$Um homem foi empurrado para fora de um avião, sem paraquedas, e não teve nenhum arranhão. Como?$q$, $j${"opts":["O avião estava parado no chão","Ele caiu num lago","Ele caiu num monte de feno","Era um sonho"],"a":0}$j$, $q$Ninguém disse que o avião estava voando.$q$, 3);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:2', 1, 'mc', $q$Uma bola de pingue-pongue caiu num buraco estreito e fundo no chão. Sem ferramentas, como tirá-la?$q$, $j${"opts":["Enchendo o buraco de água para a bola boiar","Soprando dentro do buraco","Cavando outro buraco ao lado","Esperando o vento"],"a":0}$j$, $q$A bola é oca e leve: a água a empurra para cima até a boca do buraco.$q$, 2);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:2', 2, 'mc', $q$Numa sala há três interruptores. Só um acende a lâmpada de outra sala, e você só pode ir até lá uma vez. Qual é a ideia que resolve?$q$, $j${"opts":["Usar o calor da lâmpada, além da luz","Ligar os três ao mesmo tempo","Desligar a energia do prédio","Pedir ajuda a outra pessoa"],"a":0}$j$, $q$Lâmpada acesa há minutos fica quente mesmo depois de desligada: isso dá uma terceira informação.$q$, 3);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:2', 3, 'tf', $q$Julgue a afirmação sobre as regras do jogo$q$, $j${"stmt":"Em charadas de saída criativa, vale usar recursos que o enunciado não proíbe, como a temperatura da lâmpada.","a":true}$j$, $q$Verdadeiro: o enunciado diz o que é proibido; o resto está liberado para a sua criatividade.$q$, 1);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:2', 4, 'bank', $q$Complete a frase sobre as soluções criativas$q$, $j${"parts":["Para tirar a bola do buraco, usa-se a força da água que a faz ","; no enigma dos interruptores, a pista extra é o "," da lâmpada."],"a":["boiar","calor"],"extra":["afundar","brilho"]}$j$, $q$Duas soluções que usam a física do dia a dia em vez de contas.$q$, 2);
select public.fj_seed_q('cha', 'cha:lat', 'cha:lat:2', 5, 'order', $q$Ordene a solução dos três interruptores$q$, $j${"items":["Ligar o interruptor 1 e esperar alguns minutos","Desligar o 1 e ligar o 2","Ir até a sala da lâmpada","Acesa é o 2; apagada e quente é o 1; apagada e fria é o 3"]}$j$, $q$Uma única visita, três respostas possíveis: luz e calor separam os casos.$q$, 3);

-- ---------------------------------------------------------------
-- cha:ded:1 · Quem é quem
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:1', 0, 'mc', $q$Ana, Bruno, Carla e Davi sentam em fila, nas cadeiras 1 a 4. Davi está na cadeira 1. Ana não está numa ponta. Bruno senta logo depois de Carla (na cadeira seguinte). Quem está na cadeira 4?$q$, $j${"opts":["Bruno","Ana","Carla","Davi"],"a":0}$j$, $q$Ana fica na 2 ou na 3. Se Ana estivesse na 3, Carla e Bruno não teriam duas cadeiras seguidas livres. Então Ana está na 2, Carla na 3 e Bruno na 4.$q$, 3);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:1', 1, 'mc', $q$Eva, Fábio e Gil moram em três casas lado a lado. Eva mora à esquerda de Fábio. Gil não mora no meio. Fábio não mora na ponta direita. Quem mora no meio?$q$, $j${"opts":["Fábio","Eva","Gil","Não dá para saber"],"a":0}$j$, $q$Fábio não está na direita nem na esquerda (Eva está à esquerda dele): só sobra o meio. Eva fica na esquerda e Gil na direita.$q$, 3);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:1', 2, 'mc', $q$Hugo, Íris e Jonas são médico, advogado e professor, um de cada. O professor não tem irmãos. Íris é irmã de Jonas. Hugo é mais velho que o advogado. Quem é o professor?$q$, $j${"opts":["Hugo","Íris","Jonas","Não dá para saber"],"a":0}$j$, $q$Íris e Jonas são irmãos, então nenhum dos dois pode ser o professor. Sobra Hugo. A pista da idade só confirma que Hugo não é o advogado.$q$, 3);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:1', 3, 'tf', $q$Julgue a afirmação sobre os atletas$q$, $j${"stmt":"Se todo atleta da turma joga xadrez e Lia não joga xadrez, então Lia não é atleta da turma.","a":true}$j$, $q$Verdadeiro: se Lia fosse atleta, jogaria xadrez. Como não joga, não pode ser atleta.$q$, 2);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:1', 4, 'bank', $q$Complete a frase sobre o método$q$, $j${"parts":["Em problemas de quem é quem, montar uma "," ajuda muito; cada pista que exclui uma opção vira um "," na casa correspondente."],"a":["tabela","X"],"extra":["equação","ponto"]}$j$, $q$Com as linhas (pessoas) e colunas (opções), basta marcar X no que é impossível até sobrar uma casa por linha.$q$, 2);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:1', 5, 'match', $q$Resolva e associe: Kaio, Lara, Malu e Nil têm 13, 14, 15 e 16 anos. Malu é a mais velha. Kaio é mais novo que Nil e mais velho que Lara.$q$, $j${"pairs":[["Lara","13 anos"],["Kaio","14 anos"],["Nil","15 anos"],["Malu","16 anos"]]}$j$, $q$Malu fica com 16. Entre os outros, a ordem é Lara, Kaio, Nil, do mais novo para o mais velho.$q$, 3);

-- cha:ded:2 · Verdade ou mentira
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:2', 0, 'mc', $q$Numa ilha, cavaleiros sempre dizem a verdade e patifes sempre mentem. O morador A diz: 'Pelo menos um de nós dois é patife', falando dele e de B. O que são A e B?$q$, $j${"opts":["A é cavaleiro e B é patife","Os dois são patifes","Os dois são cavaleiros","A é patife e B é cavaleiro"],"a":0}$j$, $q$Se A fosse patife, a frase seria verdadeira, o que um patife não diz. Então A é cavaleiro, a frase é verdadeira e B tem de ser patife.$q$, 3);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:2', 1, 'mc', $q$Duas portas: uma leva à saída e a outra à prisão. Dois guardas, um que sempre mente e um que sempre diz a verdade, mas você não sabe quem é quem. Com uma só pergunta a um deles, o que fazer?$q$, $j${"opts":["Perguntar 'Que porta o outro guarda diria que é a saída?' e escolher a porta oposta","Perguntar 'Você mente?'","Perguntar qual é a saída e seguir a resposta","Perguntar o nome do outro guarda"],"a":0}$j$, $q$A resposta passa pelos dois guardas, então tem sempre uma mentira no caminho: ela aponta a prisão. Basta ir pela outra porta.$q$, 3);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:2', 2, 'mc', $q$Lucas diz: 'Marcos mente'. Marcos diz: 'Lucas e eu mentimos'. Cada um sempre mente ou sempre diz a verdade. Quem diz a verdade?$q$, $j${"opts":["Lucas","Marcos","Os dois","Nenhum dos dois"],"a":0}$j$, $q$Se Marcos dissesse a verdade, ele mentiria: contradição. Então Marcos mente, logo não é verdade que os dois mentem, e Lucas diz a verdade.$q$, 3);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:2', 3, 'tf', $q$Julgue a afirmação sobre o paradoxo do mentiroso$q$, $j${"stmt":"Na frase 'Esta frase é falsa', não é possível dizer que ela é verdadeira nem falsa sem cair em contradição.","a":true}$j$, $q$Verdadeiro: se é verdadeira, então é falsa; se é falsa, então é verdadeira. É o paradoxo do mentiroso, conhecido desde a Grécia antiga.$q$, 2);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:2', 4, 'bank', $q$Complete a frase sobre os cavaleiros e patifes$q$, $j${"parts":["Nenhum morador da ilha consegue dizer 'Eu sou ","', porque o cavaleiro estaria mentindo e o patife estaria dizendo a ","."],"a":["patife","verdade"],"extra":["cavaleiro","mentira"]}$j$, $q$Já 'Eu sou cavaleiro' qualquer um pode dizer: o cavaleiro com verdade, o patife mentindo.$q$, 3);
select public.fj_seed_q('cha', 'cha:ded', 'cha:ded:2', 5, 'order', $q$Ordene o raciocínio do enigma de Lucas e Marcos$q$, $j${"items":["Supor que Marcos diz a verdade","Perceber que então ele estaria mentindo: contradição","Concluir que Marcos mente","Concluir que Lucas diz a verdade"]}$j$, $q$Quando uma suposição se derruba sozinha, a contrária é a certa.$q$, 2);

-- ---------------------------------------------------------------
-- cha:trav:1 · Travessias clássicas
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:1', 0, 'mc', $q$Um fazendeiro precisa atravessar um rio com um lobo, uma cabra e um repolho. O barco leva ele e só mais um. O lobo come a cabra e a cabra come o repolho se ficarem sozinhos. O que ele leva primeiro?$q$, $j${"opts":["A cabra","O lobo","O repolho","Tanto faz"],"a":0}$j$, $q$Lobo e repolho podem ficar juntos. Se levasse o lobo ou o repolho, a cabra ficaria com seu par perigoso.$q$, 2);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:1', 1, 'mc', $q$Na mesma travessia, depois de levar a cabra, voltar sozinho e levar o lobo, o que o fazendeiro faz na volta?$q$, $j${"opts":["Traz a cabra de volta","Volta sozinho","Traz o lobo de volta","Leva o repolho junto"],"a":0}$j$, $q$Ele não pode deixar lobo e cabra juntos. Então traz a cabra, deixa-a na margem inicial e leva o repolho.$q$, 3);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:1', 2, 'mc', $q$Dois adultos e duas crianças precisam atravessar um rio num barco que leva um adulto OU duas crianças. Qual é o primeiro passo?$q$, $j${"opts":["As duas crianças atravessam juntas","Um adulto atravessa sozinho","Um adulto e uma criança atravessam","Os dois adultos atravessam"],"a":0}$j$, $q$Se um adulto fosse primeiro, ninguém traria o barco de volta para os outros. As crianças vão, uma volta, e só então um adulto atravessa.$q$, 3);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:1', 3, 'tf', $q$Julgue a afirmação sobre trazer algo de volta$q$, $j${"stmt":"É possível resolver a travessia do lobo, da cabra e do repolho sem nunca trazer nada de volta para a margem de origem.","a":false}$j$, $q$Falso: em algum momento a cabra precisa voltar. Sem esse passo, ela sempre fica sozinha com o lobo ou com o repolho.$q$, 3);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:1', 4, 'bank', $q$Complete a frase sobre a peça-chave$q$, $j${"parts":["O que nunca pode ficar sozinho com os outros é a ","; por isso ela é a única que faz uma viagem de "," para a margem de origem."],"a":["cabra","volta"],"extra":["lobo","ida"]}$j$, $q$O segredo do enigma é aceitar levar algo de volta, um passo que parece andar para trás.$q$, 2);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:1', 5, 'order', $q$Ordene a travessia do lobo, da cabra e do repolho$q$, $j${"items":["Levar a cabra","Voltar sozinho e levar o lobo","Trazer a cabra de volta e levar o repolho","Voltar sozinho e levar a cabra"]}$j$, $q$Também funciona trocando lobo e repolho de lugar nos passos 2 e 3.$q$, 2);

-- cha:trav:2 · Pesagens e escolhas
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:2', 0, 'mc', $q$Você tem 9 moedas iguais, mas uma é mais leve, e uma balança de dois pratos. Qual é a melhor primeira pesagem?$q$, $j${"opts":["Colocar 3 moedas em cada prato e deixar 3 de fora","Colocar 4 moedas em cada prato","Pesar uma moeda contra outra","Colocar todas no mesmo prato"],"a":0}$j$, $q$A balança tem três resultados (pende para um lado, para o outro ou equilibra). Dividir em três grupos aproveita todos eles.$q$, 3);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:2', 1, 'mc', $q$Numa gaveta escura há meias pretas, brancas e azuis misturadas. Quantas meias você precisa tirar, no mínimo, para garantir um par da mesma cor?$q$, $j${"opts":["4","3","2","6"],"a":0}$j$, $q$No pior caso, as três primeiras saem de cores diferentes. A quarta obrigatoriamente repete uma delas.$q$, 3);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:2', 2, 'mc', $q$Três caixas têm os rótulos 'Maçãs', 'Laranjas' e 'Mistura', e todos os rótulos estão errados. Tirando uma só fruta de uma só caixa, de qual você deve tirar para acertar tudo?$q$, $j${"opts":["Da caixa 'Mistura'","Da caixa 'Maçãs'","Da caixa 'Laranjas'","De qualquer uma"],"a":0}$j$, $q$Como o rótulo está errado, a caixa 'Mistura' tem só um tipo de fruta: a fruta tirada revela qual. As outras duas se resolvem por exclusão.$q$, 3);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:2', 3, 'tf', $q$Julgue a afirmação sobre as caixas com rótulos errados$q$, $j${"stmt":"Se a fruta tirada da caixa 'Mistura' for uma maçã, a caixa com o rótulo 'Laranjas' é a que tem a mistura.","a":true}$j$, $q$Verdadeiro: a caixa 'Mistura' tem só maçãs, e sobram laranjas e mistura para as outras duas. A caixa 'Laranjas' não pode ter laranjas (o rótulo está errado), então tem a mistura, e a caixa 'Maçãs' tem as laranjas.$q$, 3);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:2', 4, 'bank', $q$Complete a frase sobre a balança$q$, $j${"parts":["Na balança de dois pratos, se os pratos ficam ",", a moeda leve está fora deles; se um prato sobe, ela está no prato mais ","."],"a":["equilibrados","alto"],"extra":["vazios","baixo"]}$j$, $q$O lado mais leve sobe. Equilíbrio quer dizer que a diferente ficou de fora.$q$, 2);
select public.fj_seed_q('cha', 'cha:trav', 'cha:trav:2', 5, 'match', $q$Associe o enigma à primeira jogada$q$, $j${"pairs":[["9 moedas e uma mais leve","Pesar 3 contra 3"],["Rótulos todos errados","Abrir a caixa 'Mistura'"],["Meias de três cores no escuro","Tirar 4 meias"],["Lobo, cabra e repolho","Levar a cabra"]]}$j$, $q$Em todos, o primeiro movimento é o que dá mais informação ou elimina o maior risco.$q$, 2);

-- ---------------------------------------------------------------
-- cha:pad:1 · Sequências sem conta
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:1', 0, 'mc', $q$Qual é a próxima letra: U, D, T, Q, C, S, S, ?$q$, $j${"opts":["O","S","N","D"],"a":0}$j$, $q$Iniciais dos números por extenso: um, dois, três, quatro, cinco, seis, sete, oito.$q$, 3);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:1', 1, 'mc', $q$Qual é a próxima letra: M, V, T, M, J, S, U, ?$q$, $j${"opts":["N","P","M","S"],"a":0}$j$, $q$Iniciais dos planetas a partir do Sol: Mercúrio, Vênus, Terra, Marte, Júpiter, Saturno, Urano e Netuno.$q$, 3);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:1', 2, 'mc', $q$Cada termo descreve o anterior em voz alta: 1, 11, 21, 1211, 111221, ? Qual é o próximo?$q$, $j${"opts":["312211","1112221","122111","311221"],"a":0}$j$, $q$111221 se lê 'três 1, dois 2, um 1', ou seja, 3-1, 2-2, 1-1: 312211. Não tem conta, só descrição.$q$, 3);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:1', 3, 'tf', $q$Julgue a afirmação sobre os dias da semana$q$, $j${"stmt":"Na sequência D, S, T, Q, Q, S, S, a letra que vem depois do último S é D.","a":true}$j$, $q$Verdadeiro: depois de sábado vem domingo, e a semana recomeça.$q$, 2);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:1', 4, 'bank', $q$Complete a frase sobre as sequências conhecidas$q$, $j${"parts":["Na sequência 'janeiro, março, maio…', o próximo é ","; em 'sol, lá, si…', o próximo é ","."],"a":["julho","dó"],"extra":["junho","ré"]}$j$, $q$Os meses pulam de um em um. As notas musicais recomeçam no dó depois do si.$q$, 3);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:1', 5, 'order', $q$Ordene os grandes períodos da história, do mais antigo ao mais recente$q$, $j${"items":["Pré-História","Idade Antiga","Idade Média","Idade Moderna"]}$j$, $q$Depois da Idade Moderna vem a Contemporânea, que começa com a Revolução Francesa.$q$, 2);

-- cha:pad:2 · Analogias
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:2', 0, 'mc', $q$Escuridão está para lanterna assim como fome está para:$q$, $j${"opts":["Comida","Barriga","Prato","Sede"],"a":0}$j$, $q$A relação é 'problema e o que acaba com ele'. Barriga e prato têm a ver com fome, mas não a resolvem.$q$, 3);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:2', 1, 'mc', $q$Capítulo está para livro assim como cena está para:$q$, $j${"opts":["Filme","Ator","Câmera","Cinema"],"a":0}$j$, $q$A relação é 'parte e o todo'. O cinema é o lugar, não o todo de que a cena faz parte.$q$, 3);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:2', 2, 'mc', $q$Arquipélago está para ilha assim como constelação está para:$q$, $j${"opts":["Estrela","Céu","Planeta","Galáxia"],"a":0}$j$, $q$A relação é 'conjunto e o que o forma'. Uma constelação é um grupo de estrelas.$q$, 3);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:2', 3, 'tf', $q$Julgue a afirmação sobre a analogia do museu$q$, $j${"stmt":"Na analogia 'livro está para biblioteca assim como quadro está para museu', a relação é 'objeto e o lugar onde ele é guardado'.","a":true}$j$, $q$Verdadeiro. Achar a relação do primeiro par é sempre o primeiro passo.$q$, 2);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:2', 4, 'bank', $q$Complete a frase com os coletivos$q$, $j${"parts":["Cardume está para peixe assim como "," está para lobo; enxame está para abelha assim como "," está para ovelha."],"a":["alcateia","rebanho"],"extra":["manada","matilha"]}$j$, $q$Matilha é de cães, e manada é de bois, cavalos ou elefantes.$q$, 3);
select public.fj_seed_q('cha', 'cha:pad', 'cha:pad:2', 5, 'match', $q$Complete cada analogia$q$, $j${"pairs":[["Peixe está para guelra","Ser humano está para pulmão"],["Égua está para potro","Vaca está para bezerro"],["Pintor está para tela","Escultor está para pedra"],["Termômetro está para temperatura","Balança está para peso"]]}$j$, $q$Órgão da respiração, mãe e filhote, artista e material, instrumento e o que ele mede.$q$, 3);

-- ---------------------------------------------------------------
-- cha:cod:1 · Mensagens cifradas
-- ---------------------------------------------------------------
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:1', 0, 'mc', $q$Na cifra de César com deslocamento 3 (A vira D, B vira E…), a mensagem 'FKDUDGD' quer dizer:$q$, $j${"opts":["CHARADA","CHAMADA","CHAPADA","CHALEIRA"],"a":0}$j$, $q$Para decifrar, volte três letras: F→C, K→H, D→A, U→R, D→A, G→D, D→A.$q$, 3);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:1', 1, 'mc', $q$Na língua do P, em que se fala 'pe' antes de cada sílaba, 'pemipenha pecapesa' quer dizer:$q$, $j${"opts":["minha casa","mina cava","minha caixa","menina calma"],"a":0}$j$, $q$Tirando os 'pe': MI-NHA CA-SA.$q$, 2);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:1', 2, 'mc', $q$Num código, cada vogal vira um número: A=1, E=2, I=3, O=4, U=5. Que palavra é 'L3MP4'?$q$, $j${"opts":["LIMPO","LIMBO","LOMBO","LAMPA"],"a":0}$j$, $q$3 é I e 4 é O: L-I-M-P-O. As consoantes ficam como estão.$q$, 2);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:1', 3, 'tf', $q$Julgue a afirmação sobre a cifra de César$q$, $j${"stmt":"Na cifra de César com deslocamento 3, a palavra 'SOL' vira 'VRO'.","a":true}$j$, $q$Verdadeiro: S→V, O→R, L→O. O nome vem de Júlio César, que usava esse código em mensagens militares.$q$, 3);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:1', 4, 'bank', $q$Complete a frase sobre a mensagem cifrada$q$, $j${"parts":["Cada letra de uma palavra foi trocada pela seguinte do alfabeto, e ficou 'BNPS'; a palavra original era ","; voltar a mensagem ao normal é ","."],"a":["AMOR","decifrar"],"extra":["ROMA","cifrar"]}$j$, $q$B→A, N→M, P→O, S→R. Cifrar é esconder; decifrar é revelar.$q$, 3);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:1', 5, 'match', $q$Associe o código ao jeito de escrever$q$, $j${"pairs":[["Código Morse","Pontos e traços"],["Braille","Pontinhos em relevo"],["Cifra de César","Letras deslocadas no alfabeto"],["Língua do P","Sílabas com 'pe' na frente"]]}$j$, $q$O Morse surgiu para o telégrafo; o Braille permite que pessoas cegas leiam pelo tato.$q$, 1);

-- cha:cod:2 · Árvore da família
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:2', 0, 'mc', $q$Um homem olha um retrato e diz: 'Não tenho irmãos nem irmãs, mas o pai desse homem é filho do meu pai'. Quem está no retrato?$q$, $j${"opts":["O filho dele","Ele mesmo","O pai dele","O sobrinho dele"],"a":0}$j$, $q$Sem irmãos, 'o filho do meu pai' é ele mesmo. Então o pai do homem do retrato é ele: o retrato é do filho dele.$q$, 3);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:2', 1, 'mc', $q$Quem é o único filho da sogra da minha mãe?$q$, $j${"opts":["O meu pai","O meu tio","O meu avô","Eu mesmo"],"a":0}$j$, $q$A sogra da minha mãe é a mãe do meu pai. Se ela tem um único filho, ele é o meu pai.$q$, 3);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:2', 2, 'mc', $q$Ana olha uma foto e diz: 'A mãe dessa menina é a única filha da minha mãe'. Quem está na foto?$q$, $j${"opts":["A filha de Ana","A própria Ana","A irmã de Ana","A sobrinha de Ana"],"a":0}$j$, $q$A única filha da mãe de Ana é a própria Ana. Então a menina da foto é filha dela.$q$, 3);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:2', 3, 'tf', $q$Julgue a afirmação sobre o bisavô$q$, $j${"stmt":"Se Paulo é o pai do pai de Rita, e Rita é a mãe de Téo, então Paulo é bisavô de Téo.","a":true}$j$, $q$Verdadeiro: Paulo é avô de Rita, e Rita é mãe de Téo. Três gerações acima de Téo: bisavô.$q$, 3);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:2', 4, 'bank', $q$Complete a frase sobre o parentesco$q$, $j${"parts":["O filho da irmã do meu pai é meu ","; e eu sou, para a mãe dele, ","."],"a":["primo","sobrinho"],"extra":["irmão","neto"]}$j$, $q$A irmã do meu pai é minha tia: o filho dela é meu primo, e eu sou sobrinho (ou sobrinha) dela.$q$, 3);
select public.fj_seed_q('cha', 'cha:cod', 'cha:cod:2', 5, 'match', $q$Associe a descrição ao parentesco$q$, $j${"pairs":[["Pai do meu avô","Bisavô"],["Filho do meu sobrinho","Sobrinho-neto"],["Mãe do meu marido","Sogra"],["Irmã da minha esposa","Cunhada"]]}$j$, $q$Desenhar a árvore da família, com gerações em linhas, resolve qualquer charada de parentesco.$q$, 2);

-- Função auxiliar não é mais necessária
drop function if exists public.fj_seed_q(text, text, text, int, text, text, jsonb, text, int);

-- ---------------------------------------------------------------
-- Embaralha as alternativas de múltipla escolha desta matéria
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
-- Religa as questões novas às habilidades da 0063 (uma por unidade)
-- ---------------------------------------------------------------
alter table public.questao_habilidades disable trigger auditoria_questao_habilidades;
insert into public.questao_habilidades (questao_id, habilidade_id)
select q.id, h.id
from (values
  ('uni:cha:oque', 'CHA-OQUE'), ('uni:cha:pal', 'CHA-PAL'), ('uni:cha:peg', 'CHA-PEG'), ('uni:cha:lat', 'CHA-LAT'),
  ('uni:cha:ded', 'CHA-DED'), ('uni:cha:trav', 'CHA-TRAV'), ('uni:cha:pad', 'CHA-PAD'), ('uni:cha:cod', 'CHA-COD')
) m(uni, cod)
join public.questoes q on q.unidade_id = md5(m.uni)::uuid
join public.habilidades h on h.codigo = m.cod
on conflict do nothing;
alter table public.questao_habilidades enable trigger auditoria_questao_habilidades;

insert into public.schema_versao (versao) values (64) on conflict do nothing;
