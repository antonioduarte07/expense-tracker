# 💰 Expense Tracker

Aplicativo mobile desenvolvido em Flutter para controle de gastos pessoais. Este projeto demonstra habilidades em desenvolvimento mobile, gerenciamento de estado, persistência de dados e UI/UX moderna.

## 🚀 Tecnologias Utilizadas

- **Flutter 3.x**
- **Dart**
- **Provider** - Gerenciamento de estado
- **Hive** - Banco de dados local
- **Charts** - Visualizações gráficas

## 📦 Funcionalidades

- ✅ Adicionar/Editar/Remover despesas
- ✅ Categorização de gastos
- ✅ Visualização de gráficos e estatísticas
- ✅ Filtros por período e categoria
- ✅ Armazenamento local persistente
- ✅ Interface moderna e intuitiva
- ✅ Suporte a múltiplas moedas
- ✅ Exportação de relatórios

## 🛠️ Como Executar

### Pré-requisitos

- Flutter SDK 3.0 ou superior
- Android Studio / Xcode (para emuladores)
- VS Code ou Android Studio (IDE)

### Instalação

```bash
# Clone o repositório
git clone https://github.com/antonioduarte07/expense-tracker.git
cd expense-tracker

# Instale as dependências
flutter pub get

# Execute o app
flutter run
```

## 📱 Funcionalidades

### Adicionar Despesa
- Título e descrição
- Valor monetário
- Categoria (Alimentação, Transporte, Lazer, etc.)
- Data da despesa

### Visualizações
- Gráfico de pizza por categoria
- Gráfico de barras por período
- Lista de despesas recentes
- Total de gastos do mês

### Filtros
- Por categoria
- Por período (semana, mês, ano)
- Por valor mínimo/máximo

## 🎨 Screenshots

*Adicione screenshots do app aqui*

## 📁 Estrutura do Projeto

```
expense-tracker/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── expense.dart
│   ├── providers/
│   │   └── expense_provider.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── add_expense_screen.dart
│   │   └── statistics_screen.dart
│   ├── widgets/
│   │   ├── expense_card.dart
│   │   └── chart_widget.dart
│   └── utils/
│       └── database_helper.dart
├── pubspec.yaml
└── README.md
```

## 📄 Licença

Este projeto está sob a licença MIT.

## 👨‍💻 Autor

**Antonio Davi Duarte**

- GitHub: [@antonioduarte07](https://github.com/antonioduarte07)
- LinkedIn: [Antonio Davi](https://www.linkedin.com/in/antonio-davi-a830b433a/)

