import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _senha = TextEditingController();

  void login(){
    if(!_formKey.currentState!.validate()) return;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),
      body: SingleChildScrollView(
       padding: const EdgeInsets.all(24),
       child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.lock_outline_rounded , size: 80,),
            const SizedBox(height: 20,),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Digite o seu E-mail',
                prefixIcon: const Icon(Icons.email_outlined),
                border: OutlineInputBorder()
              ),
              validator: (value){
                if(value == null || value.isEmpty){
                  return "Infome seu email por favor";
                }

                if(!value.contains('@')){
                  return "Informe um email válido";
                }
                return null;
              },
            ),
            const SizedBox(height: 20,),

            TextFormField(
              controller: _senha,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Digite a sua senha',
                prefixIcon: const Icon(Icons.lock_outline),
                border: OutlineInputBorder()
              ),
              validator: (value) {
                if(value == null || value.isEmpty){
                  return "Informe a sua senha";
                }

                if(value.length < 6){
                  return "A senha deve ter no mínimo 6 caracteres";
                }
                return null;

              },
            ),
            const SizedBox(height: 20,),

            ElevatedButton(
              onPressed: login,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 20),
              ),
              child: const Text('Entrar'),
            )
          ],
        ),
       ),
      ),
    );
  }
}