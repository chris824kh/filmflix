import 'package:film/screens/detail_screen.dart';
import 'package:film/services/api_service.dart';
import 'package:flutter/material.dart';

class PopularMovieCard extends StatelessWidget {
  final String title, posterPath, listName;
  final int id;

  const PopularMovieCard({
    super.key,
    required this.title,
    required this.posterPath,
    required this.id,
    required this.listName,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailScreen(
              id: id,
              posterPath: ApiService.imageBaseUrl + posterPath,
              listName: listName,
            ),
          ),
        );
      },
      child: Hero(
        tag: '$listName-$id',
        child: Container(
          width: 180,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Image.network(
            ApiService.imageBaseUrl + posterPath,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
