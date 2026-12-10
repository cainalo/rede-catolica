# Roadmap — Rede Católica

## v0.1 — Scaffold local (concluído)

- [x] App Flutter com 5 abas: Feed, Comunidades, Estudo, Oração, Perfil
- [x] Identidade visual sóbria (azul #004666, dourado #c98a2b, fundo papel)
- [x] Conteúdo de exemplo e persistência local com `shared_preferences`
- [x] Testes de modelo e de widget, `flutter analyze` limpo

## v1.1 — Visual novo e estudo completo (concluído)

- [x] Logo e wordmark próprias, navegação flutuante, ícones próprios
- [x] Estudo completo: 8 módulos, 26 lições com referências reais
- [x] APK com assinatura fixa no CI

## v1.2 — App católico geral (concluído)

- [x] Feed e Comunidades removidos: sem rede social
- [x] Visual minimalista e sóbrio, textos justificados, tudo centralizado
- [x] Cabeçalho flutuante translúcido com logo/wordmark; modo imersivo
- [x] Paleta da tradição da Igreja: vermelho e dourado; modo noturno
- [x] Motion design: Hero, entradas escalonadas, parallax, micro-interações
- [x] Hoje: calendário litúrgico de 2026, jejum, horas de oração, Angelus
- [x] Bíblia: cânone de 73 livros, 21 capítulos com texto integral (BPM),
      marcadores, destaques, anotações, fonte e modo noturno
- [x] Estudo: 4 módulos, 20 lições; Caminho virou um módulo
- [x] Documentos da Igreja: Catecismo, Vaticano II e 10 documentos
- [x] Oração: 16 orações clássicas, 14 com latim; terço, novena, horas,
      exame de consciência e guia de confissão
- [x] Santos: 32 santos com retrato, festa e biografia
- [x] Busca global, compartilhar, "continuar de onde parei"
- [x] 55 testes passando, análise limpa, build web

## v1.3 — Mais conteúdo (próxima fase, por prioridade)

1. **Mais texto bíblico** — ampliar a cobertura dos 21 capítulos com
   texto integral, buscando fonte pública verificável por livro;
   incluir os deuterocanônicos quando houver fonte (tradução de
   domínio público ou acordo de uso).
2. **Leituras da missa do dia** — leituras completas do Lecionário para
   cada dia (hoje só há referências onde conhecidas com certeza).
3. **Mais santos** — ampliar os 32 atuais: santos do mês, santos
   latino-americanos, beatos brasileiros; imagens geradas no mesmo
   estilo.
4. **Mais documentos na íntegra** — acrescentar documentos à seção
   (ex.: mais encíclicas, exortações e constituições), sempre com
   trechos com referência exata.
5. **Novenas por mês** — uma novena por mês do ano, com o mesmo formato
   da Novena ao Espírito Santo.

## v1.4 — Mais funções (depois)

- [ ] Terço com áudio (narração das orações e dos mistérios)
- [ ] Modo offline completo (nada de rede: hoje o texto bíblico já é local)
- [ ] Notificações do Angelus (6h, 12h, 18h) e das horas de oração
- [ ] Lembretes de novena e de festa de santos favoritos
- [ ] Calendário litúrgico de 2027 (hoje o calendário é de 2026)

## Mais tarde

- [ ] Conteúdo de estudo e oração revisado por catequistas
- [ ] Testes de integração e revisão de acessibilidade
- [ ] Publicação na Google Play e na App Store
- [ ] Sincronização do progresso entre aparelhos (se houver backend)

## Decisões a tomar com o usuário

1. O conteúdo de estudo e oração deve ser revisado por catequistas?
2. Há interesse em sincronização entre aparelhos (backup na nuvem)?
3. Publicação nas lojas: quando e com qual conta de desenvolvedor?
4. Backend (Firebase vs. API própria) e moderação do conteúdo de
   estudo — pendentes desde a fase 2; com a remoção da rede social,
   o peso dessas decisões diminuiu.
5. Fixar a impressão digital da chave de assinatura no workflow do CI,
   para builds futuros falharem em vez de trocar a assinatura se o
   cache for perdido.
