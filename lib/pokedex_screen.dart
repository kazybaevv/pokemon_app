import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pokemon_app/app_text_style.dart';
import 'package:pokemon_app/baseStats.dart';
import 'package:pokemon_app/pokemon_detail_screen.dart';
import 'package:pokemon_app/pokemon_model.dart';

class PokedexScreen extends StatefulWidget {
  const PokedexScreen({super.key});

  @override
  State<PokedexScreen> createState() => _PokedexScreenState();
}

String formatNumber(int n) => n.toString().padLeft(3, '0');

class _PokedexScreenState extends State<PokedexScreen> {
  final bulbaUrl =
      'https://i.pinimg.com/originals/e2/44/3d/e2443d9017d005260988daaa839d768e.png';
  final charmaUrl =
      'https://static.wikia.nocookie.net/parody/images/0/0b/Charmander_trinamousespokemonjourneys.png/revision/latest/scale-to-width-down/180?cb=20220703191856';
  final squirtleUrl =
      'https://resized-images.crazylister.com/68747470733a2f2f696d672e6372617a796c69737465722e636f6d2f33393233352f696d616765732f7371756972746c652e706e673f76657273696f6e49643d354f6c626144764176327559474d30394345314d2e6e69374344584650434853/auto/354.png';
  final butterfreeUrl =
      'https://www.pokemoncenter-online.com/a/img/pokemon/00000000000000000000000000000012.png';
  final pikachuUrl =
      'https://purepng.com/public/uploads/thumbnail/purepng.com-pokemonpokemonpocket-monsterspokemon-franchisefictional-speciesone-pokemonmany-pokemonone-pikachu-1701527785326t1iux.png';
  final gastlyUrl =
      'https://static.wikia.nocookie.net/allspecies/images/c/c1/Gastly.png/revision/latest?cb=20200118122734';
  final dittoUrl =
      'https://static.wikia.nocookie.net/0a981769-ccc4-44b3-94b8-e7e54417235d/scale-to-width/755';
  final mewUrl =
      'https://i0.wp.com/www.pngmart.com/files/22/Mew-Pokemon-PNG-Transparent-Picture.png';
  final aronUrl =
      'https://i.pinimg.com/originals/43/6e/06/436e06d876cbdb28f4c98d4fd9a2f258.png';
  late List<PokedexModel> listPokemon;
  @override
  void initState() {
    super.initState();
    listPokemon = [
      PokedexModel(
        name: 'Bulbasaur',
        number: 001,
        imageUrl: bulbaUrl,
        color: Colors.lightGreen,
        types: ['Grass', 'Poison'],
        baseStats: const BaseStats(
          hp: 45,
          atk: 49,
          def: 49,
          satk: 65,
          sdef: 65,
          spd: 45,
        ),
        description:
        'There is a plant seed on its back right from the day this Pokémon is born. The seed slowly grows larger.',
        height: 0.7,
        weight: 6.9,
        move: 'Chlorophyll Overgrow',
      ),
      PokedexModel(
        name: 'Charmander',
        number: 004,
        imageUrl: charmaUrl,
        color: Colors.deepOrangeAccent,
        types: ['Fire'],
        baseStats: const BaseStats(
          hp: 39,
          atk: 52,
          def: 43,
          satk: 60,
          sdef: 50,
          spd: 65,
        ),
        description:
        'It has a preference for hot things. When it rains, steam is said to spout from the tip of its tail',
        height: 0.6,
        weight: 8.5,
        move: 'Mega-Punch Fire-Punch',
      ),
      PokedexModel(
        name: 'Squirtle',
        number: 007,
        imageUrl: squirtleUrl,
        color: Colors.blue,
        types: ['Water'],
        baseStats: const BaseStats(
          hp: 44,
          atk: 48,
          def: 65,
          satk: 50,
          sdef: 64,
          spd: 43,
        ),
        description:
        'When it retracts its long neck into its shell, it squirts out water with vigorous force',
        height: 0.5,
        weight: 9.0,
        move: 'Torrent Rain-Dish',
      ),
      PokedexModel(
        name: 'Butterfree',
        number: 012,
        imageUrl: butterfreeUrl,
        color: Colors.lime,
        types: ['Bug', 'Flying'],
        baseStats: const BaseStats(
          hp: 60,
          atk: 45,
          def: 50,
          satk: 90,
          sdef: 80,
          spd: 70,
        ),
        description:
        'In battle, it flaps its wings at great speed to release highly toxic dust into the air',
        height: 1.1,
        weight: 32.0,
        move: 'Compound-Eye Tinted-Lens',
      ),
      PokedexModel(
        name: 'Pikachu',
        number: 025,
        imageUrl: pikachuUrl,
        color: Colors.yellow,
        types: ['Electric'],
        baseStats: const BaseStats(
          hp: 35,
          atk: 55,
          def: 40,
          satk: 50,
          sdef: 50,
          spd: 90,
        ),
        description:
        'Pikachu that can generate powerful electricity have cheek sacs that are extra soft and super stretchy.',
        height: 0.4,
        weight: 6.0,
        move: 'Mega-Punch Pay-Day',
      ),
      PokedexModel(
        name: 'Gastly',
        number: 92,
        imageUrl: gastlyUrl,
        color: Colors.deepPurple,
        types: ['Ghost', 'Type'],
        height: 1.3,
        weight: 0.1,
        move: 'Levitate',
        description:
        'Born from gases, anyone would faint if engulfed by its gaseous body.',
        baseStats: const BaseStats(
          hp: 30,
          atk: 35,
          def: 30,
          satk: 100,
          sdef: 35,
          spd: 80,
        ),
      ),
      PokedexModel(
        name: 'Ditto',
        number: 132,
        imageUrl: dittoUrl,
        color: Colors.brown,
        types: ['Normal'],
        description:
        'It can reconstitute its entire cellular structure to change into what it sees, but it returns to normal when it relaxes.',
        height: 0.3,
        weight: 4.0,
        move: 'Limber Imposter',
        baseStats: const BaseStats(
          hp: 48,
          atk: 48,
          def: 48,
          satk: 48,
          sdef: 48,
          spd: 48,
        ),
      ),
      PokedexModel(
        name: 'Mew',
        number: 152,
        imageUrl: mewUrl,
        color: Colors.pinkAccent,
        types: ['Psychic'],
        height: 0.4,
        weight: 4.0,
        move: 'Synchronize',
        description:
        'When viewed through a microscope, this Pokémon’s short, fine, delicate hair can be seen.',
        baseStats: const BaseStats(
          hp: 100,
          atk: 100,
          def: 100,
          satk: 100,
          sdef: 100,
          spd: 100,
        ),
      ),
      PokedexModel(
        name: 'Aron',
        number: 304,
        imageUrl: aronUrl,
        color: Colors.blueGrey,
        types: ['Steel', 'Rock'],
        description:
        'It eats iron ore - and sometimes railroad tracks - to build up the steel armor that protects its body.',
        height: 0.4,
        weight: 60.0,
        move: 'Sturdy Rock-Head',
        baseStats: const BaseStats(
          hp: 50,
          atk: 70,
          def: 100,
          satk: 40,
          sdef: 40,
          spd: 30,
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: Column(
            children: [
              buildToolbar(),
              SizedBox(
                height: MediaQuery
                    .of(context)
                    .size
                    .height * 0.8,
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    final item = listPokemon[index];
                    return pokemonCard(context, item);
                  },
                  itemCount: listPokemon.length,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget pokemonCard(BuildContext context, PokedexModel model) {
    return GestureDetector(
      onTap: () {
        final index = listPokemon.indexOf(model);

        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) =>
                PokemonDetailScreen(pokemons: listPokemon, index: index),
          ),
        );
      },
      child: Container(
        height: 120,
        width: 120,
        decoration: BoxDecoration(
          border: Border.all(color: model.color, width: 4),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '#${formatNumber(model.number)}',
              style: TextStyle(color: model.color, fontSize: 12),
            ),
            Center(child: Image.network(model.imageUrl, height: 68, width: 68)),
            Spacer(),
            Container(
              width: MediaQuery
                  .of(context)
                  .size
                  .width,
              color: model.color,
              child: Text(
                model.name,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Row buildToolbar() {
    return Row(
      children: [Icon(Icons.catching_pokemon, size: 50,),
        SizedBox(width: space16),
        Text('Pokedex', style: AppTextStyle().text24Bold),
        Spacer(),
        Text('#', style: AppTextStyle().text24Bold),
        Icon(Icons.arrow_downward_sharp,size: 30,)
      ],
    );
  }
}
