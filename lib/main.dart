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

  var favoritos = <WordPair>[];

  void toggleFavorito() {
    if (favoritos.contains(atual)) {
      favoritos.remove(atual);
    } else {
      favoritos.add(atual);
    }
    notifyListeners();
  }
}

class MinhaHomePage extends StatefulWidget {
  @override
  State<MinhaHomePage> createState() => _MinhaHomePageState();
}

class _MinhaHomePageState extends State<MinhaHomePage> {

  var selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    Widget page;
    switch (selectedIndex) {
      case 0:
        page = GeradorPage();
        break;
      case 1:
        page = FavoritosPage();
        break;
      default:
      throw UnimplementedError('no widget for $selectedIndex');
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          body: Row(
            children: [
              SafeArea(
                child: NavigationRail(
                  extended: constraints.maxWidth >= 500,
                  destinations: [
                    NavigationRailDestination(
                      icon: Icon(Icons.home),
                      label: Text('Início'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.favorite),
                      label: Text('Favoritos'),
                    ),
                  ],
                  selectedIndex: selectedIndex,
                  onDestinationSelected: (value) {
                    setState(() {
                      selectedIndex = value;
                    });
                  },
                ),
              ),
              Expanded(
                child: Container(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  child: page,
                )
              )
            ],
          ),
        );
      }
    );
  }
}

class GeradorPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var estadoApp = context.watch<MeuAppState>();
    var palavra = estadoApp.atual;

    IconData icone;
    if (estadoApp.favoritos.contains(palavra)) {
      icone = Icons.favorite;
    } else {
      icone = Icons.favorite_border;
    }
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Uma palavra aleatória:'),
          BigCard(palavra: palavra),
          SizedBox(height: 10),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  estadoApp.toggleFavorito();
                },
                icon: Icon(icone),
                label: Text('Gostei'),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {
                  estadoApp.obterProximo();
                },
                child: Text('Próxima'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class BigCard extends StatelessWidget {
  const BigCard({super.key, required this.palavra});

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
          semanticsLabel: "${palavra.first} ${palavra.second}",
        ),
      ),
    );
  }
}

class FavoritosPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var estadoApp = context.watch<MeuAppState>();

    if (estadoApp.favoritos.isEmpty) {
      return Center(
        child: Text('Nenhum favorito ainda.')
      );
    }

    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Text('Você favoritou ${estadoApp.favoritos.length} palavras:')
        ),

        for (var palavra in estadoApp.favoritos)
          ListTile(
            leading: Icon(Icons.favorite),
            title: Text(palavra.asLowerCase),
            onTap: () {
              print('Deseja remover?');
            }
          )

      ],
    );
  }
}