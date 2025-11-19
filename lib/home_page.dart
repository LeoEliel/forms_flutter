import 'package:flutter/material.dart';
import 'package:shimmr/shimmer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {

    //MediaQuery

    final Size tamanhoTela   = MediaQuery.of(context).size;
    final double alturaTela  = tamanhoTela.height;
    final double larguraTela = tamanhoTela.width;
    final String orientacao  = larguraTela > alturaTela
    ? 'horizontal' 
    : 'vertical';

    final orientacaoDireta = MediaQuery.of(context).orientation;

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
              ElevatedButton(onPressed: (){
                print('Altura da Tela: $alturaTela');
                print('Largura da Tela: $larguraTela');
                print('Orientação da Tela: $orientacao');
                print('Orientação Direta da Tela: $larguraTela');
              }, child:Text('Testar Tamanho da Tela')),
            ],
          ),
      ),
    );
  }
}