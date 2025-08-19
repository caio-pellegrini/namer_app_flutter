import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MeuApp());
}

class MeuApp extends StatelessWidget {
  // widget sem estado, não será alterado
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MeuAppState(),
      child: MaterialApp(
        title: 'Namer App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        ),
        home: MinhaHomePage(),
      ),
    );
  }
}

class MeuAppState extends ChangeNotifier {
  var atual = WordPair.random();

  void obterProximo() {
    atual = WordPair.random();
    notifyListeners();
  }
}

class MinhaHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var estadoApp = context.watch<MeuAppState>();
    var palavra = estadoApp.atual;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('A random idea:'),
            BigCard(palavra: palavra),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                estadoApp.obterProximo();
              },
              child: Text('Next'),
            ),
          ],
        ),
      ),
    );
  }
}

class BigCard extends StatelessWidget {
  const BigCard({
    super.key,
    required this.palavra,
  });

  final WordPair palavra;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final estilo = tema.textTheme.displayMedium!.copyWith(
      color: tema.colorScheme.onPrimary,
    );

    return Card(
      color: tema.colorScheme.primary,
      
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Text(
          palavra.asLowerCase,
          style: estilo,
          semanticsLabel: "${palavra.first} ${palavra.second}",),
      ),
    );
  }
}
