import 'package:simpsons_lista/models/episodio_response.dart';
import 'package:simpsons_lista/models/personaje_response.dart';
import 'package:http/http.dart';

class SimpsonsService {
  final String _url = "https://thesimpsonsapi.com/api";

  Future<List<Personaje>> getPersonaje() async {
    List<Personaje> personajes = [];

    Uri uri = Uri.parse('$_url/characters');

    await Future.delayed(Duration(seconds: 1));

    Response response = await get(uri);

    final personajeResponse = personajeResponseFromJson(response.body);

    personajes = personajeResponse.personaje;

    return personajes;
  }

  Future<List<Episodio>> getEpisodios() async {
    List<Episodio> episodios = [];

    Uri uri = Uri.parse('$_url/episodes');

    await Future.delayed(Duration(seconds: 1));

    Response response = await get(uri);

    final episodioResponse = episodioResponseFromJson(response.body);

    episodios = episodioResponse.episodios;

    return episodios;
  }
}
