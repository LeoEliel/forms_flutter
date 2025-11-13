import 'package:flutter/material.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<DetailsPage> {

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)!.
    settings.arguments as Map<String, String>;
    final String nomeCompleto = arguments['nomeCompleto'] ?? '';
    final String email = arguments['email'] ?? '';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Detalhes', style: TextStyle(
          
        )),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Text('Nome completo: $nomeCompleto'),
          Text('Email: $email'),
        ],
      )
    );
  }
}
