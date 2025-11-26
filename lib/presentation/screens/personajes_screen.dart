import 'package:flutter/material.dart';
import 'package:simpsons_lista/models/personaje_response.dart';
import 'package:simpsons_lista/services/simpsons_service.dart';

class PersonajesScreen extends StatelessWidget {
  const PersonajesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SimpsonsService simpsonsService = SimpsonsService();
    return Scaffold(
      body: Center(
        child: FutureBuilder(
          future: simpsonsService.getPersonaje(),
          builder:
              (BuildContext context, AsyncSnapshot<List<Personaje>> snapshot) {
                return snapshot.hasData
                    ? ListaPersonajesWidget(personajes: snapshot.data!)
                    : CircularProgressIndicator();
              },
        ),
      ),
    );
  }
}

class ListaPersonajesWidget extends StatelessWidget {
  final List<Personaje> personajes;
  const ListaPersonajesWidget({super.key, required this.personajes});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: personajes.length,
      itemBuilder: (context, index) {
        return Card(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Image.network(personajes[index].getUrlImage()),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 40),
                      child: Text(personajes[index].name),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 40),
                      child: Text('${personajes[index].age} years old'),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 40),
                      child: Text(personajes[index].occupation),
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
