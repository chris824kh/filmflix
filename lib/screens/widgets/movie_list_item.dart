import 'package:film/screens/detail_screen.dart';
import 'package:film/services/api_service.dart';
import 'package:flutter/material.dart';

class MovieListItem extends StatelessWidget {
  final String title, posterPath, listName;
  final int id;

  const MovieListItem({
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
      child: Padding(
        padding: const EdgeInsets.only(right: 15),
        child: Column(
          children: [
            Hero(
              tag: '$listName-$id',
              child: Container(
                width: 120,
                height: 150,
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
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
