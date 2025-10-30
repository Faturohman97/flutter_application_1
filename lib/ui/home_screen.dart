import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

import '../widgets/movie_list.dart';

class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    List<Container> cards = [
      Container(
        alignment:Alignment.center,
        color: Colors.blueGrey,
        child: Image.asset('lib/images/got.jpg'),
      ),
      Container(
        alignment:Alignment.center,
        color: Colors.indigoAccent,
        child: Image.asset('lib/images/home_alone.jpg'),
      ),
      Container(
        alignment:Alignment.center,
        color: Colors.tealAccent,
        child: Image.asset('lib/images/gladiator.jpg'),
      ),
    ];
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 350,
              child: CardSwiper(
                cardBuilder:(context, index, horizontalOffsetPercentage, verticalOffsetPercentage) => cards [index],
                cardsCount: cards.length,
              )
            ),
            MovieList(),
            MovieList(),
            MovieList(),
          ],
        ),
      ), 
    );
  }
}