import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {

    //MediaQuery

    final Size size = MediaQuery.of(context).size;
    final double alturaTela = tamanhoTela.height;

    TextEditingController nomeCompleto = TextEditingController();
    //TextEditingController cpf = TextEditingController();
    //TextEditingController idade = TextEditingController();
    TextEditingController email = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Formulário', style: TextStyle()),
      ),
      body: Padding(
        padding: const EdgeInsetsGeometry.all(8.0),
        child: 
          Column(
            children: [
              Text('Ficha de Cadastro'),
              SizedBox(height: 20),
              TextField(
                decoration: InputDecoration(label: Text('Nome Completo')),
                controller: nomeCompleto,
              ),
              TextField(
                decoration: InputDecoration(label: Text('Email')),
                controller: email,
              ),
              ElevatedButton(onPressed: (){
                Navigator.pushNamed(context, '/detailsPage', arguments: {
                  'nome': nomeCompleto.text,
                  'email': email.text,
                });
              }, child:Text('Enviar')),
            ],
          ),
        
      ),
    );
  }
}