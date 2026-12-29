# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users
Alunos do ensino médio de escolas parceiras (entre elas o Colégio Plenus, em Petrolina) que se preparam para o ENEM. Usam o app em sessões curtas de estudo gamificado, no celular e também no computador: notebook em casa ou laboratório da escola. Por isso o desktop é de primeira classe, não uma moldura de celular. Usuários secundários do mesmo app: alunos em turmas criadas por professores, que recebem atividades com prazo.

## Product Purpose
Findout Jornada é o módulo gamificado de estudo para o ENEM do ecossistema Findout. O aluno estuda por trilhas de matérias com lições de cinco tipos de exercício e ganha XP, moedas, coroas e ofensiva. Também cumpre missões, disputa a liga semanal, abre baús e compra na loja. Sucesso é o aluno voltar todo dia, concluir lições e chegar ao ENEM tendo percorrido as áreas da prova (a "volta ao mundo" do Mapa do ENEM).

## Positioning
O conteúdo é o do ENEM, organizado pelas áreas da prova. Foram 1.900 questões validadas em 16 matérias, e o Mapa do ENEM é um arquipélago com uma ilha por área e o castelo do ENEM no centro. O app está ligado às turmas e às atividades dos professores da escola do aluno.

## Operating Context
Sites estáticos (HTML + JS puro, sem build) na Vercel, com Supabase (Postgres, Auth, RLS, Edge Functions). O app é um PWA com service worker. O conteúdo é publicado pelo painel como pacote JSON versionado. O painel de gestão é uma superfície separada (`painel/`) e fica fora deste escopo.

## Capabilities and Constraints
- Abas principais: Jornada (trilha da matéria), Treinar, Turma, Missões, Ligas, Perfil. Há ainda Suas matérias, Mapa do ENEM, lição, loja, baús, roleta, avatar e as telas de login e erro.
- O app inteiro mora em `app/index.html` (render por template strings, ações por `data-a`). O avatar SVG fica entre `AV-START` e `AV-END` e é copiado igual no painel.
- `prefers-reduced-motion` é respeitado em todas as animações.
- O push na `main` publica direto em produção pela Vercel.
- O lançamento do piloto é até 31/12/2026.

## Brand Commitments
- Nome: Findout Jornada (no aparelho, "Jornada").
- Mascote: a Rapozinha, com sprites `.webp` em `app/` (feliz, triste, pensando, reverência, romana, eletricidade, Einstein…), que trocam de fantasia a cada dia na trilha.
- Voz: português do Brasil, próxima e encorajadora, falando com o aluno por "você".

## Evidence on Hand
Conteúdo real no banco (16 matérias, 1.900 questões), sprites da Rapozinha, ícones `icone-192.png` e `icone-512.png`, Mapa do ENEM em SVG e avatar em SVG. Não há depoimentos, números de uso nem imprensa: não inventar.

## Product Principles
1. Estudar para o ENEM tem que caber em poucos minutos e dar vontade de voltar amanhã.
2. A recompensa vem do progresso real nas áreas da prova, não do enfeite.
3. Funciona igualmente bem no celular e no computador da escola.
4. Nada trava o aluno: a viagem pelo mapa é opcional e qualquer matéria abre a qualquer hora.

## Accessibility & Inclusion
Respeitar `prefers-reduced-motion`, foco visível e contraste legível. Os alunos usam aparelhos modestos e redes lentas, então o desempenho importa.
