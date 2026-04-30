# App de Cadastro de Usuário (Flutter)

Este projeto consiste em um aplicativo desenvolvido em Flutter que implementa um formulário completo de cadastro de usuário, com foco em boas práticas de validação, usabilidade e experiência do usuário.

O objetivo principal é demonstrar a criação de formulários robustos utilizando validações personalizadas, navegação inteligente entre campos e feedback visual claro para o usuário.

---

## Funcionalidades

O aplicativo possui um formulário completo de cadastro utilizando o widget `Form` com `GlobalKey<FormState>`, permitindo validar todos os campos simultaneamente no momento do envio.

Foram implementados os seguintes campos obrigatórios:
- Nome completo  
- E-mail  
- CPF  
- Telefone  
- Data de nascimento  
- Senha  
- Confirmação de senha  
- Aceite de termos de uso  

---

## Validações

As validações foram centralizadas no arquivo `lib/validators/form_validators.dart`, promovendo reutilização e organização do código.

As regras aplicadas são:

- Nome deve ter no mínimo 3 caracteres  
- E-mail deve conter formato válido com `@` e domínio  
- CPF deve conter 11 dígitos numéricos (com ou sem máscara)  
- Telefone deve possuir 10 ou 11 dígitos  
- Data de nascimento deve estar no formato `DD/MM/AAAA` e ser válida  
- Senha deve ter no mínimo 6 caracteres  
- Confirmação de senha deve ser igual à senha  
- O usuário deve aceitar os termos de uso  

As funções de validação seguem o padrão:
- Retornam `null` quando o valor é válido  
- Retornam uma `String` com mensagem de erro quando inválido  

---

## Navegação entre campos

Foi implementado um sistema de navegação inteligente para melhorar a experiência do usuário:

- Uso de `FocusNode` para cada campo  
- Configuração de `TextInputAction.next`  
- Avanço automático com `onFieldSubmitted`  
- Liberação de recursos com `dispose()`  

Isso permite que o usuário navegue facilmente pelo formulário sem precisar tocar manualmente em cada campo.

---

## Feedback visual

O aplicativo fornece feedback visual claro e intuitivo:

- Campos com `hintText` para orientação de preenchimento  
- Ícones (`prefixIcon`) para identificação visual  
- Mensagens de erro amigáveis e objetivas  
- SnackBar de sucesso (verde) ao cadastrar corretamente  
- SnackBar de erro (vermelho) quando o formulário está inválido  

---

## Estado de envio

Durante o envio do formulário:

- O botão é desabilitado para evitar múltiplos cliques  
- Um `CircularProgressIndicator` é exibido  
- O envio é simulado com `Future.delayed`  
- O usuário recebe feedback ao final da operação  

---

## Termos de uso

O formulário inclui um `CheckboxListTile` obrigatório para aceite dos termos.  
O envio só é permitido quando o checkbox está marcado.

---

## Interface

A interface foi construída com foco em usabilidade:

- Uso de `SingleChildScrollView` para evitar problemas com teclado  
- Estilização global com `ThemeData`  
- Campos com bordas arredondadas e preenchimento consistente  
- Botão de ação com largura total  
- Layout limpo e responsivo  

---

## Estrutura do Projeto
lib/
├── main.dart
├── screens/
│ └── cadastro_screen.dart
└── validators/
└── form_validators.dart


---

## Tecnologias utilizadas

- Flutter  
- Dart  
- Material Design 