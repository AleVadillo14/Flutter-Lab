import 'package:flutter/material.dart';
import 'hero_model.dart';
import 'hero_base_screen.dart';

class ListViewScreen extends StatelessWidget {
  const ListViewScreen({super.key});

  // =========================
  // LISTA DE SUPERHÉROES
  // =========================
  final List<HeroModel> heroes = const [
    HeroModel(
      nombre: "Superman",
      imagen: "assets/superman.jpg",
      poderes: "Vuelo, super fuerza, velocidad, resistencia y visión de calor.",
      descripcion:
          "Superman es uno de los superhéroes más conocidos del mundo. "
          "Proveniente del planeta Krypton, utiliza sus habilidades para "
          "proteger a las personas y luchar por la justicia.",
    ),

    HeroModel(
      nombre: "Batman",
      imagen: "assets/batman.jpg",
      poderes:
          "Inteligencia, estrategia, habilidades de combate y herramientas tecnológicas.",
      descripcion:
          "Batman es el alter ego de Bruce Wayne, un héroe de Gotham City "
          "que utiliza su inteligencia, entrenamiento y tecnología para "
          "combatir el crimen.",
    ),

    HeroModel(
      nombre: "Spider-Man",
      imagen: "assets/spiderman.jpg",
      poderes:
          "Sentido arácnido, agilidad, super fuerza y capacidad para lanzar telarañas.",
      descripcion:
          "Spider-Man es el héroe conocido como Peter Parker. Después de "
          "adquirir habilidades especiales, decide utilizar sus poderes "
          "para ayudar a los demás y proteger su ciudad.",
    ),

    HeroModel(
      nombre: "Iron Man",
      imagen: "assets/ironman.jpg",
      poderes:
          "Inteligencia, tecnología avanzada, armadura y diversos sistemas de combate.",
      descripcion:
          "Iron Man es el alter ego de Tony Stark, un inventor y empresario "
          "que utiliza su conocimiento tecnológico para crear una avanzada "
          "armadura y convertirse en superhéroe.",
    ),

    HeroModel(
      nombre: "Flash",
      imagen: "assets/flash.jpg",
      poderes:
          "Super velocidad, reflejos extraordinarios y capacidad para desplazarse a través del tiempo.",
      descripcion:
          "Flash es un superhéroe conocido por su increíble velocidad. "
          "Gracias a sus poderes puede recorrer grandes distancias en muy "
          "poco tiempo y enfrentarse a amenazas extraordinarias.",
    ),

    HeroModel(
      nombre: "Thor",
      imagen: "assets/thor.jpg",
      poderes:
          "Super fuerza, control del trueno y el rayo, resistencia y dominio de Mjolnir.",
      descripcion:
          "Thor es un poderoso héroe de Asgard relacionado con el trueno y "
          "el relámpago. Es conocido por su fuerza, valentía y por utilizar "
          "su legendario martillo Mjolnir.",
    ),

    HeroModel(
      nombre: "Capitan America",
      imagen: "assets/capitan.jpg",
      poderes:
          "Fuerza, resistencia, agilidad, habilidades de combate y dominio del escudo.",
      descripcion:
          "Capitán América es Steve Rogers, un héroe que representa la "
          "valentía y el compromiso. Utiliza sus habilidades y su escudo "
          "para proteger a los demás.",
    ),

    HeroModel(
      nombre: "Hulk",
      imagen: "assets/hulk.jpg",
      poderes:
          "Fuerza extraordinaria, resistencia, regeneración y gran capacidad de combate.",
      descripcion:
          "Hulk es la transformación de Bruce Banner. Cuando experimenta "
          "emociones intensas puede transformarse en una criatura de enorme "
          "fuerza y resistencia.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      // =========================
      // APP BAR
      // =========================
      appBar: AppBar(
        title: const Text(
          "Lista de Superhéroes",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      // =========================
      // BODY
      // =========================
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          // =========================
          // ENCABEZADO
          // =========================
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.deepPurple.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.groups_rounded,
                  size: 35,
                  color: Colors.deepPurple,
                ),
              ),

              const SizedBox(width: 15),

              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Conoce algunos superhéroes",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Explora algunas de sus habilidades",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          // =========================
          // LISTA
          // =========================
          ...List.generate(
            heroes.length,
            (index) {
              final hero = heroes[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HeroBaseScreen(
                          hero: hero,
                        ),
                      ),
                    );
                  },

                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),

                  // =========================
                  // ICONO
                  // =========================
                  leading: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      color: Colors.deepPurple,
                      size: 28,
                    ),
                  ),

                  // =========================
                  // NOMBRE
                  // =========================
                  title: Text(
                    hero.nombre,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),

                  // =========================
                  // PODERES
                  // =========================
                  subtitle: Text(
                    hero.poderes,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.blueGrey,
                      fontSize: 15,
                    ),
                  ),

                  // =========================
                  // FLECHA
                  // =========================
                  trailing: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Colors.deepPurple,
                    size: 18,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}