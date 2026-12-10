# Roadmap — Rede Católica

## v0.1 — Scaffold local (concluído)

- [x] App Flutter com 5 abas: Feed, Comunidades, Estudo, Oração, Perfil
- [x] Identidade visual sóbria (azul #004666, dourado #c98a2b, fundo papel)
- [x] Conteúdo de exemplo e persistência local com `shared_preferences`
- [x] Testes de modelo e de widget, `flutter analyze` limpo

## v0.2 — Contas e perfil real

- [ ] Autenticação (e-mail/senha e login social)
- [ ] Perfil editável com foto e comunidade de referência
- [ ] Criação de publicações pelo usuário (texto e imagem)

## v0.3 — Backend e feed real

- [ ] Backend (a definir: Firebase ou API própria) com banco de dados
- [ ] Feed real com paginação, comentários e notificações
- [ ] Comunidades com administradores e eventos
- [ ] Sincronização do progresso de estudo e das intenções entre aparelhos

## v0.4 — Moderação e segurança

- [ ] Moderação de conteúdo e denúncias
- [ ] Diretrizes da comunidade e termos de uso
- [ ] Bloqueio e privacidade por comunidade (aberta/fechada)

## v1.0 — Publicação

- [ ] Testes de integração e revisão de acessibilidade
- [ ] Publicação na Google Play e na App Store
- [ ] Conteúdo de estudo revisado por catequistas

## Decisões a tomar com o usuário

1. Backend: Firebase (rápido de começar) ou API própria (mais controle)?
2. A rede é aberta a todos os católicos ou com convite por comunidade?
3. Quem modera e quem revisa o conteúdo de estudo?
