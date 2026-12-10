# Rede Católica

Uma rede social para católicos, com foco no **Caminho Neocatecumenal**:
estudo, interação e oração em um só lugar.

> **Versão 0.1.0** — scaffold inicial. Tudo funciona localmente, sem conta
> e sem servidor. O conteúdo exibido é de exemplo, para demonstrar o app.

## Visão

Criar um espaço digital sóbrio e acolhedor para a vida de fé: acompanhar as
comunidades, estudar a Palavra e a liturgia, e rezar juntos — sem o ruído
das redes sociais comuns.

## Funcionalidades (v0.1)

- **Feed** — publicações das comunidades (curtir, comentar, partilhar).
- **Comunidades** — lista de comunidades do Caminho e grupos de estudo,
  com participação local.
- **Estudo** — trilhas de formação (Palavra, Liturgia, História da Igreja,
  Caminho Neocatecumenal) com aulas e progresso salvo no aparelho.
- **Oração** — oração do dia, contador do terço e intenções de oração
  (adicionar e remover localmente).
- **Perfil** — dados locais, estatísticas e informações do projeto.

## Como rodar

Pré-requisitos: Flutter SDK (stable) instalado.

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

Para gerar o APK Android:

```bash
flutter build apk --release
```

## Estrutura

```
lib/
  main.dart            # ponto de entrada (fino)
  app.dart             # MaterialApp + navegação inferior (5 abas)
  theme/app_theme.dart # identidade visual: azul #004666, dourado #c98a2b
  models/models.dart   # Post, Community, StudyTrack, Lesson, PrayerIntention
  data/sample_data.dart# conteúdo de exemplo (não são dados reais)
  data/store.dart      # persistência local com shared_preferences (JSON)
  screens/             # Feed, Comunidades, Estudo, Oração, Perfil
test/
  model_test.dart
  widget_test.dart
```

## Roadmap

Ver [ROADMAP.md](ROADMAP.md): backend com autenticação, feed real,
moderação, notificações e publicação nas lojas.

## Licença

MIT — ver [LICENSE](LICENSE).
