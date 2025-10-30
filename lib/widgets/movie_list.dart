import 'package:flutter/material.dart';

class MovieList extends StatelessWidget{
  const MovieList({super.key});

  @override
  Widget build(BuildContext context){
    return Column(
      children: [
        Container(
          height: 50,
          padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
          color: Colors.orange,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Trending',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)
              ),
              Text('More'),
            ]
          )
        ),
        Container(
          height: 150,
          color: Colors.limeAccent,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) => Container(
              height: double.maxFinite,
              width: 100,
              color: Colors.cyan,
              child: Row(
                children: [
                  Image.asset('lib/images/stranger_things.jpg', width: 100, height:double.maxFinite, ),
                  Image.asset('lib/images/catch_me.jpg', width: 100, height:double.maxFinite,),
                  Image.asset('lib/images/se7en.jpg',width: 100, height:double.maxFinite,),
                  Image.asset('lib/images/the_immitation_game.jpg',width: 100, height:double.maxFinite,),
                  Image.asset('lib/images/pulp_fiction.jpg',width: 100, height:double.maxFinite,),
                  Image.asset('lib/images/ratatouille.jpg',width: 100, height:double.maxFinite,),
                  Image.asset('lib/images/the_shining.jpg',width: 100, height:double.maxFinite,)
                ],
              ),
            ),
            separatorBuilder: (context, index) => SizedBox(width: 10),
            itemCount: 7,
          ),
        ),
      ],
    );
  }
}