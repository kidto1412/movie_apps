import 'package:flutter/material.dart';

class TopCardMove extends StatelessWidget {
  final String title;
  final String subTitle;
  final String dateMovie;
  TopCardMove(
      {required this.title, required this.subTitle, required this.dateMovie});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: Image.network(
                  'https://i.ytimg.com/vi/bEtIA-ap1aM/maxresdefault.jpg'),
            ),
          ),
          Container(
            child: Text(this.title),
          ),
          Container(
            child: Text(this.subTitle),
          ),
          Container(
            child: Text(this.dateMovie),
          )
        ],
      ),
    );
  }
}
