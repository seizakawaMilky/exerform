class FormValidators {
  static String? nome(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe seu nome completo';
    }

    if (value.trim().length < 3) {
      return 'O nome deve ter pelo menos 3 caracteres';
    }

    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe seu e-mail';
    }

    final emailRegex = RegExp(
      r'^[\w\.-]+@[\w\.-]+\.\w+$',
    );

    if (!emailRegex.hasMatch(value.trim())) {
      return 'Informe um e-mail válido';
    }

    return null;
  }

  static String? cpf(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe seu CPF';
    }

    final numericCpf = value.replaceAll(RegExp(r'[^0-9]'), '');

    if (numericCpf.length != 11) {
      return 'CPF deve conter 11 dígitos';
    }

    if (RegExp(r'^(\d)\1*$').hasMatch(numericCpf)) {
      return 'CPF inválido';
    }

    return null;
  }

  static String? telefone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe seu telefone';
    }

    final numericPhone = value.replaceAll(RegExp(r'[^0-9]'), '');

    if (numericPhone.length < 10 || numericPhone.length > 11) {
      return 'Telefone deve ter 10 ou 11 dígitos';
    }

    return null;
  }

  static String? dataNascimento(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe sua data de nascimento';
    }

    final regex = RegExp(r'^\d{2}/\d{2}/\d{4}$');

    if (!regex.hasMatch(value)) {
      return 'Use o formato DD/MM/AAAA';
    }

    try {
      final parts = value.split('/');
      final day = int.parse(parts[0]);
      final month = int.parse(parts[1]);
      final year = int.parse(parts[2]);

      final date = DateTime(year, month, day);

      if (date.day != day ||
          date.month != month ||
          date.year != year) {
        return 'Data inválida';
      }

      final today = DateTime.now();

      if (date.isAfter(today)) {
        return 'Data não pode ser no futuro';
      }

    } catch (_) {
      return 'Data inválida';
    }

    return null;
  }

  static String? senha(String? value) {
    if (value == null || value.isEmpty) {
      return 'Informe uma senha';
    }

    if (value.length < 6) {
      return 'A senha deve ter pelo menos 6 caracteres';
    }

    return null;
  }

  static String? confirmarSenha(String? value, String senha) {
    if (value == null || value.isEmpty) {
      return 'Confirme sua senha';
    }

    if (value != senha) {
      return 'As senhas não coincidem';
    }

    return null;
  }
}