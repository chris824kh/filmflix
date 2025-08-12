// lib/home_screen.dart 파일 전체 코드

import 'package:film/screens/widgets/movie_list_item.dart';
import 'package:film/screens/widgets/popular_movie_card.dart';
import 'package:film/services/api_service.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      appBar: AppBar(
        title: const Text(
          'Popular Movies',
          style: TextStyle(
            color: Color(0xFF232B42),
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
        backgroundColor: const Color(0xFFF6F6F6),
        foregroundColor: const Color(0xFF232B42),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Popular Movies'),
            _buildPopularMovies(),
            const SizedBox(height: 20),
            _buildSectionTitle('Now in Cinemas'),
            _buildNowInCinemas(),
            const SizedBox(height: 20),
            _buildSectionTitle('Coming soon'),
            _buildComingSoon(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Color(0xFF232B42),
        ),
      ),
    );
  }

  Widget _buildPopularMovies() {
    return SizedBox(
      height: 250,
      child: FutureBuilder(
        future: ApiService.getPopularMovies(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                var movie = snapshot.data![index];
                return PopularMovieCard(
                  title: movie.title,
                  posterPath: movie.posterPath,
                  id: movie.id,
                  listName: 'popular',
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _buildNowInCinemas() {
    return SizedBox(
      height: 200,
      child: FutureBuilder(
        future: ApiService.getNowPlayingMovies(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                var movie = snapshot.data![index];
                return MovieListItem(
                  title: movie.title,
                  posterPath: movie.posterPath,
                  id: movie.id,
                  listName: 'now-playing',
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _buildComingSoon() {
    return SizedBox(
      height: 200,
      child: FutureBuilder(
        future: ApiService.getComingSoonMovies(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                var movie = snapshot.data![index];
                return MovieListItem(
                  title: movie.title,
                  posterPath: movie.posterPath,
                  id: movie.id,
                  listName: 'coming-soon',
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
