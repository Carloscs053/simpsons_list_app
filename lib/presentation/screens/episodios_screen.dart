import 'package:flutter/material.dart';
import 'package:simpsons_lista/services/simpsons_service.dart';
import 'package:simpsons_lista/models/episodio_response.dart';

class EpisodiosScreen extends StatelessWidget {
  const EpisodiosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SimpsonsService simpsonsService = SimpsonsService();
    return Scaffold(
      body: Center(
        child: FutureBuilder(
          future: simpsonsService.getEpisodios(),
          builder:
              (BuildContext context, AsyncSnapshot<List<Episodio>> snapshot) {
                return snapshot.hasData
                    ? ListaEpisodiosWidget(episodios: snapshot.data!)
                    : CircularProgressIndicator();
              },
        ),
      ),
    );
  }
}

class ListaEpisodiosWidget extends StatelessWidget {
  final List<Episodio> episodios;
  const ListaEpisodiosWidget({super.key, required this.episodios});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: episodios.length,
      itemBuilder: (context, index) {
        return Card(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Image.network(episodios[index].getUrlImage()),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 40),
                      child: Text(episodios[index].name),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 40),
                      child: Text('Season ${episodios[index].season}'),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 40),
                      child: Text('Episode: ${episodios[index].episodeNumber}'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
