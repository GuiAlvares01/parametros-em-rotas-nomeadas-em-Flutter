import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class Argumentos{
  final int id;
  final String nome;

  Argumentos(this.id, this.nome);
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/tela1',

      routes: {
        Tela1.routeName: (context) => Tela1(),
        '/tela2': (context) => Tela2(),
        '/tela3': (context) => Tela3()
      },
    );
  }
}

int valor = 1;
String nome = 'Guilherme';

class Tela1 extends StatelessWidget {
  static const routeName = '/tela1';
  const Tela1({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tela 1',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 255, 0, 179),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ElevatedButton(
              onPressed: (){
                print('Na tela 1, clicou no botão de Ir para a tela 2');

                Navigator.pushNamed(
                  context, 
                  '/tela2',
                  arguments: Argumentos(valor, '$nome $valor')
                );
                valor++;
              }, 
              child: Text('Ir para a tela 2')
            ),
            ElevatedButton(
              onPressed: (){
                print('Na tela 1, clicou no botão de Ir para a tela 3');

                Navigator.pushNamed(context, '/tela3');
              }, 
              child: Text('Ir para a tela 3')
            )
          ],
        ),
      ),
    );
  }
}

class Tela2 extends StatelessWidget {
  static const routeName = '/tela2';
  const Tela2({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    final argumentos = ModalRoute.of(context)?.settings.arguments as Argumentos;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tela 2 - ${argumentos.nome}',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 0, 255, 136),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ElevatedButton(
              onPressed: (){
                print('Na tela 2, clicou no botão de Ir para a tela 1');

                Navigator.pushNamed(context, '/tela1');
              }, 
              child: Text('Ir para a tela 1')
            ),
            ElevatedButton(
              onPressed: (){
                print('Na tela 2, clicou no botão de Ir para a tela 3');

                Navigator.pushNamed(context, '/tela3');
              }, 
              child: Text('Ir para a tela 3')
            )
          ],
        ),
      ),
    );
  }
}

class Tela3 extends StatelessWidget {
  static const routeName = '/tela3';
  const Tela3({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tela 3',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 255, 136, 0),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ElevatedButton(
              onPressed: (){
                print('Na tela 3, clicou no botão de Ir para a tela 1');

                Navigator.pushNamed(context, '/tela1');
              }, 
              child: Text('Ir para a tela 1')
            ),
            ElevatedButton(
              onPressed: (){
                print('Na tela 3, clicou no botão de Ir para a tela 2');

                Navigator.pushNamed(
                  context, 
                  '/tela2',
                  arguments: Argumentos(valor, '$nome $valor')
                );
                valor++;
              }, 
              child: Text('Ir para a tela 2')
            )
          ],
        ),
      ),
    );
  }
}