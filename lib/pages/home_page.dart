import 'package:flutter/material.dart';
import 'package:movie_app/widgets/TopCardMovie.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: Colors.brown.shade800,
                  child: const Text(
                    'AH',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    child: Text('Hello, Fahriz'),
                  ),
                  Container(
                    child: Text('Lets stream your favorite movie'),
                  )
                ],
              ),
              Container(
                  padding: EdgeInsets.all(8.0),
                  child: IconButton(
                    onPressed: () => {},
                    icon: Icon(Icons.add_link_rounded),
                  )),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.all(10.0),
          width: 60,
          height: 60,
          child: TextField(
            decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0)),
                prefixIcon: Icon(Icons.search),
                suffixIcon: IconButton(
                    onPressed: () {}, icon: Icon(Icons.filter_1_outlined))),
          ),
        ),
        SizedBox(height: 15.0),
        TopCardMove(
            title: 'Movie 1', subTitle: 'movie 2', dateMovie: '22-09-2025'),
        SizedBox(height: 15.0),
        Container(
          padding: EdgeInsets.all(8.0),
          child: Text('CATEGORIES'),
        )
      ],
    );
  }
}
