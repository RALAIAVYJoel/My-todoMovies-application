
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../models/movie.dart';
import '../core/constants.dart';

class MovieDetailPage extends StatelessWidget {

  final Movie movie;

  const MovieDetailPage({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(movie.title),
      ),

      body: SingleChildScrollView(

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // Affiche du film
            movie.posterPath.isEmpty

                ? const SizedBox(
              height: 400,
              child: Center(
                child: Icon(Icons.movie, size: 80),
              ),
            )

                : CachedNetworkImage(

              imageUrl:
              "${Constants.imageUrl}${movie.posterPath}",

              width: double.infinity,

              height: 400,

              fit: BoxFit.cover,

              placeholder: (context, url) {
                return const SizedBox(
                  height: 400,
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              },

              errorWidget: (context, url, error) {
                return const SizedBox(
                  height: 400,
                  child: Center(
                    child: Icon(Icons.broken_image, size: 80),
                  ),
                );
              },
            ),

            Padding(

              padding: const EdgeInsets.all(20),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  // Titre
                  Text(

                    movie.title,

                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Note
                  Row(

                    children: [

                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        "${movie.rating.toStringAsFixed(1)}/10",
                      ),

                    ],
                  ),

                  const SizedBox(height: 25),

                  // Synopsis
                  const Text(

                    "Synopsis",

                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(

                    movie.overview,

                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),

                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
