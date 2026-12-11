
import 'package:flutter/material.dart';

import '../models/movie.dart';
import '../core/api_service.dart';
import 'movie_detail_page.dart';

import 'package:cached_network_image/cached_network_image.dart';
import '../core/constants.dart';

class MoviesPage extends StatefulWidget {

  const MoviesPage({super.key});

  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {

  final ApiService apiService = ApiService();

  List<Movie> movies = [];

  bool isLoading = true;

  String? errorMessage;

  int selectedIndex = 0;

  bool showGrid = false;

  @override
  void initState() {
    super.initState();

    fetchMovies();
  }

  // Récupération des films depuis l'API
  Future<void> fetchMovies() async {

    try {

      final data = await apiService.getPopularMovies();

      if (!mounted) return;

      setState(() {

        movies = data;

        isLoading = false;

      });

    } catch (e) {

      if (!mounted) return;

      setState(() {

        isLoading = false;

        errorMessage = e.toString();

      });

      debugPrint("Erreur API : $e");

    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Movies App"),
      ),

      body: isLoading

          ? const Center(
        child: CircularProgressIndicator(),
      )

          : errorMessage != null

          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(errorMessage!),

            ElevatedButton(
              onPressed: () {

                setState(() {
                  isLoading = true;
                  errorMessage = null;
                });

                fetchMovies();

              },
              child: const Text("Réessayer"),
            ),

          ],
        ),
      )

          : movies.isEmpty

          ? const Center(
        child: Text("Aucun film disponible"),
      )

          : Column(

        children: [

          // Choix de l'affichage
          Padding(
            padding: const EdgeInsets.all(12),

            child: Row(

              children: [

                const Text(
                  "Affichage : ",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(

                  child: DropdownButton<bool>(

                    value: showGrid,

                    isExpanded: true,

                    items: const [

                      DropdownMenuItem(
                        value: false,
                        child: Text("Un seul film"),
                      ),

                      DropdownMenuItem(
                        value: true,
                        child: Text("Plusieurs films"),
                      ),

                    ],

                    onChanged: (value) {

                      setState(() {
                        showGrid = value!;
                      });

                    },
                  ),
                ),

              ],
            ),
          ),

          Expanded(

            child: showGrid

                ? _buildMovieGrid()

                : _buildSingleMovie(),

          ),

        ],
      ),
    );
  }

  // EXERCICE 1 : Un seul film

  Widget _buildSingleMovie() {

    return Padding(

      padding: const EdgeInsets.all(12),

      child: Column(

        children: [

          DropdownButton<int>(

            value: selectedIndex,

            isExpanded: true,

            items: List.generate(

              movies.length,

                  (index) {

                return DropdownMenuItem(

                  value: index,

                  child: Text(movies[index].title),

                );

              },
            ),

            onChanged: (value) {

              setState(() {
                selectedIndex = value!;
              });

            },
          ),

          const SizedBox(height: 10),

          Expanded(

            child: MovieCard(

              movie: movies[selectedIndex],

              onTap: () {
                _openMovieDetails(movies[selectedIndex]);
              },

            ),

          ),

        ],
      ),
    );
  }

  // EXERCICE 2 : Plusieurs films

  Widget _buildMovieGrid() {

    return GridView.builder(

      padding: const EdgeInsets.all(10),

      itemCount: movies.length,

      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(

        crossAxisCount: 2,

        crossAxisSpacing: 10,

        mainAxisSpacing: 10,

        childAspectRatio: 0.62,

      ),

      itemBuilder: (context, index) {

        return MovieCard(

          movie: movies[index],

          onTap: () {
            _openMovieDetails(movies[index]);
          },

        );

      },

    );
  }

  // Navigation vers les détails

  void _openMovieDetails(Movie movie) {

    Navigator.push(

      context,

      MaterialPageRoute(

        builder: (context) => MovieDetailPage(
          movie: movie,
        ),

      ),
    );
  }
}

// CARTE D'UN FILM

class MovieCard extends StatelessWidget {

  final Movie movie;

  final VoidCallback onTap;

  const MovieCard({

    super.key,

    required this.movie,

    required this.onTap,

  });

  @override
  Widget build(BuildContext context) {

    return Card(

      clipBehavior: Clip.antiAlias,

      elevation: 5,

      child: InkWell(

        onTap: onTap,

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Expanded(

              child: SizedBox(

                width: double.infinity,

                child: movie.posterPath.isEmpty

                    ? const Center(
                  child: Icon(Icons.movie, size: 50),
                )

                    : CachedNetworkImage(

                  imageUrl:
                  "${Constants.imageUrl}${movie.posterPath}",

                  fit: BoxFit.cover,

                  width: double.infinity,

                  placeholder: (context, url) {

                    return const Center(
                      child: CircularProgressIndicator(),
                    );

                  },

                  errorWidget: (context, url, error) {

                    return const Center(
                      child: Icon(Icons.broken_image, size: 50),
                    );

                  },

                ),
              ),
            ),

            Padding(

              padding: const EdgeInsets.all(8),

              child: Text(

                movie.title,

                maxLines: 2,

                overflow: TextOverflow.ellipsis,

                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),

              ),
            ),

          ],
        ),
      ),
    );
  }
}
