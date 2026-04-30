import 'package:flutter/material.dart';
import '../validators/form_validators.dart';

class CadastroScreen extends StatefulWidget {
  const CadastroScreen({super.key});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nomeController = TextEditingController();
  final _emailController = TextEditingController();
  final _cpfController = TextEditingController();
  final _telefoneController = TextEditingController();
  final _dataNascimentoController = TextEditingController();
  final _senhaController = TextEditingController();
  final _confirmarSenhaController = TextEditingController();

  final _nomeFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _cpfFocus = FocusNode();
  final _telefoneFocus = FocusNode();
  final _dataFocus = FocusNode();
  final _senhaFocus = FocusNode();
  final _confirmarSenhaFocus = FocusNode();

  bool _aceitouTermos = false;
  bool _enviando = false;

  @override
  void dispose() {
    _nomeController.dispose();
    _emailController.dispose();
    _cpfController.dispose();
    _telefoneController.dispose();
    _dataNascimentoController.dispose();
    _senhaController.dispose();
    _confirmarSenhaController.dispose();

    _nomeFocus.dispose();
    _emailFocus.dispose();
    _cpfFocus.dispose();
    _telefoneFocus.dispose();
    _dataFocus.dispose();
    _senhaFocus.dispose();
    _confirmarSenhaFocus.dispose();

    super.dispose();
  }

  void _submit() async {
    final isValid = _formKey.currentState!.validate();

    if (!isValid || !_aceitouTermos) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha todos os campos corretamente'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _enviando = true);

    await Future.delayed(const Duration(seconds: 2));

    setState(() => _enviando = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Cadastro realizado com sucesso!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.disabled,
          child: Column(
            children: [
              TextFormField(
                controller: _nomeController,
                focusNode: _nomeFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.name,
                decoration: _inputDecoration(
                  hint: 'Nome completo',
                  icon: Icons.person,
                ),
                validator: FormValidators.nome,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(_emailFocus);
                },
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _emailController,
                focusNode: _emailFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.emailAddress,
                decoration: _inputDecoration(
                  hint: 'email@exemplo.com',
                  icon: Icons.email,
                ),
                validator: FormValidators.email,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(_cpfFocus);
                },
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _cpfController,
                focusNode: _cpfFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                decoration: _inputDecoration(
                  hint: '000.000.000-00',
                  icon: Icons.badge,
                ),
                validator: FormValidators.cpf,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(_telefoneFocus);
                },
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _telefoneController,
                focusNode: _telefoneFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                decoration: _inputDecoration(
                  hint: '(00) 00000-0000',
                  icon: Icons.phone,
                ),
                validator: FormValidators.telefone,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(_dataFocus);
                },
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _dataNascimentoController,
                focusNode: _dataFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.number,
                decoration: _inputDecoration(
                  hint: 'DD/MM/AAAA',
                  icon: Icons.calendar_today,
                ),
                validator: FormValidators.dataNascimento,
                onFieldSubmitted: (_) {
                  FocusScope.of(context).requestFocus(_senhaFocus);
                },
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _senhaController,
                focusNode: _senhaFocus,
                textInputAction: TextInputAction.next,
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                decoration: _inputDecoration(
                  hint: 'Senha (mínimo 6 caracteres)',
                  icon: Icons.lock,
                ),
                validator: FormValidators.senha,
                onFieldSubmitted: (_) {
                  FocusScope.of(context)
                      .requestFocus(_confirmarSenhaFocus);
                },
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: _confirmarSenhaController,
                focusNode: _confirmarSenhaFocus,
                textInputAction: TextInputAction.done,
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                decoration: _inputDecoration(
                  hint: 'Confirme a senha',
                  icon: Icons.lock_outline,
                ),
                validator: (value) => FormValidators.confirmarSenha(
                  value,
                  _senhaController.text,
                ),
                onFieldSubmitted: (_) {
                  _submit();
                },
              ),
              const SizedBox(height: 16),

              CheckboxListTile(
                value: _aceitouTermos,
                onChanged: (value) {
                  setState(() {
                    _aceitouTermos = value ?? false;
                  });
                },
                title: const Text('Aceito os termos de uso'),
                controlAffinity: ListTileControlAffinity.leading,
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _enviando ? null : _submit,
                  child: _enviando
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text('Cadastrar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}