// To parse this JSON data, do
//
//     final episodioResponse = episodioResponseFromJson(jsonString);

import 'dart:convert';

EpisodioResponse episodioResponseFromJson(String str) =>
    EpisodioResponse.fromJson(json.decode(str));

String episodioResponseToJson(EpisodioResponse data) =>
    json.encode(data.toJson());

class EpisodioResponse {
  int count;
  String next;
  dynamic prev;
  int pages;
  List<Episodio> episodios;

  EpisodioResponse({
    required this.count,
    required this.next,
    required this.prev,
    required this.pages,
    required this.episodios,
  });

  factory EpisodioResponse.fromJson(Map<String, dynamic> json) =>
      EpisodioResponse(
        count: json["count"],
        next: json["next"],
        prev: json["prev"],
        pages: json["pages"],
        episodios: List<Episodio>.from(
          json["results"].map((x) => Episodio.fromJson(x)),
        ),
      );

  Map<String, dynamic> toJson() => {
    "count": count,
    "next": next,
    "prev": prev,
    "pages": pages,
    "results": List<dynamic>.from(episodios.map((x) => x.toJson())),
  };
}

class Episodio {
  int id;
  String airdate;
  int episodeNumber;
  String imagePath;
  String name;
  int season;
  String synopsis;

  Episodio({
    required this.id,
    required this.airdate,
    required this.episodeNumber,
    required this.imagePath,
    required this.name,
    required this.season,
    required this.synopsis,
  });

  String getUrlImage() {
    return 'https://cdn.thesimpsonsapi.com/200${imagePath}';
  }

  factory Episodio.fromJson(Map<String, dynamic> json) => Episodio(
    id: json["id"],
    airdate: json["airdate"],
    episodeNumber: json["episode_number"],
    imagePath: json["image_path"],
    name: json["name"],
    season: json["season"],
    synopsis: json["synopsis"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "airdate": airdate,
    "episode_number": episodeNumber,
    "image_path": imagePath,
    "name": name,
    "season": season,
    "synopsis": synopsis,
  };
}
