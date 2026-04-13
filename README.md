# CRUD Usuários — Trabalho Bimestral

**Turma:** 4 ESW
**Disciplina:** Programação para Dispositivos Móveis  
**Professor:** Gustavo Machado  

## Integrantes

Mateus Scacco Da Silva Lisboa - RA: 235307-2024

## Descrição

Aplicativo Flutter que realiza um CRUD completo de **usuários**, consumindo a API REST do MockAPI.io como backend. Implementa a arquitetura Service-Provider-UI com GoRouter para navegação.

## API Utilizada

- **MockAPI.io**
- **URL base:** `https://69dbf987560857310a082cea.mockapi.io/api/v1`
- **Endpoint:** `/users`

## Funcionalidades

- Listar todos os usuários (GET)
- Criar novo usuário (POST)
- Editar usuário existente (PUT)
- Excluir usuário (DELETE)

## Estrutura do Projeto

```
lib/
├── main.dart                          # Entry point, GoRouter, injeção de dependências
├── models/
│   └── user.dart                      # Classe com fromJson() e toJson()
├── services/
│   └── user_service.dart              # Chamadas HTTP via Dio
├── providers/
│   └── user_provider.dart             # ChangeNotifier com estado, loading e error
└── ui/
    ├── screens/
    │   ├── user_list_screen.dart      # Tela de listagem
    │   └── user_form_screen.dart      # Tela de formulário (criar/editar)
    └── widgets/
        └── user_avatar_widget.dart    # Widget reutilizável de avatar
```

## Como rodar

```bash
flutter pub get
flutter run
```

> Certifique-se de ter o Flutter 3.x instalado e um emulador/dispositivo conectado.
