import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Test App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'Aplicación de Prueba'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _nameController = TextEditingController();
  String _message = '';

  void _showWelcomeMessage() {
    final name = _nameController.text;
    
    setState(() {
      if (name.isEmpty) {
        _message = 'Por favor ingresa tu nombre';
      } else {
        _message = '¡Bienvenido, $name!';
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              key: const Key('nameTextField'),
              controller: _nameController,
              decoration: InputDecoration(
                hintText: 'Ingresa tu nombre',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                labelText: 'Nombre',
              ),
            ),
            const SizedBox(height: 20.0),
            ElevatedButton(
              key: const Key('submitButton'),
              onPressed: _showWelcomeMessage,
              child: const Text('Enviar'),
            ),
            const SizedBox(height: 20.0),
            if (_message.isNotEmpty)
              Container(
                key: const Key('messageBox'),
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.lightBlue[100],
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: Text(
                  _message,
                  key: const Key('messageText'),
                  style: const TextStyle(
                    fontSize: 18.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
