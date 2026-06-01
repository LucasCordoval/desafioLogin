import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TelaPricipal extends StatefulWidget {
  const TelaPricipal({super.key});

  @override
  State<TelaPricipal> createState() => _TelaPricipalState();
}

class _TelaPricipalState extends State<TelaPricipal> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LOGIN'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Bem Vindo',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 20),
              const TextEditingControllerExample(),
            ],
          ),
        ),
      ),
    );
  }
}

//https://api.flutter.dev/flutter/widgets/TextEditingController-class.html

class TextEditingControllerExample extends StatefulWidget {
  const TextEditingControllerExample({super.key});

  @override
  State<TextEditingControllerExample> createState() =>
      _TextEditingControllerExampleState();
}

class _TextEditingControllerExampleState
    extends State<TextEditingControllerExample> {
  final TextEditingController _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  String? mensagem;

  final RegExp _emailRegex = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

//Eu ia e pesquisa

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Container(
        padding: const EdgeInsets.all(6),
        child: Column(
          children: [
            TextFormField(
              controller: _emailController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'erro';
                }
                if (!_emailRegex.hasMatch(value)) {
                  return 'erro';
                }
                return null;
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Email',
              ),
            ),
            const SizedBox(height: 10),
             if (mensagem != null)
            Text(
              mensagem!,
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  setState(() {
                    mensagem = "Sucesso";
                  });
                }
              },
              child: Text('Enviar'),
            ),
          ],
        ),
      ),
    );
  }
}
