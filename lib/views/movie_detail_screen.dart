import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../viewmodels/movie_detail_viewmodel.dart';
import '../models/movie.dart';
import '../widgets/trailer_card.dart';

class MovieDetailScreen extends StatelessWidget {
  final Movie movie;

  const MovieDetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final vm = MovieDetailViewModel();
        vm.loadMovieDetail(movie);
        return vm;
      },
      child: Consumer<MovieDetailViewModel>(
        builder: (context, vm, child) {
          if (vm.isLoading || vm.movie == null) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // Format release date
          String formattedDate = '';
          if (vm.movie!.releaseDate.isNotEmpty) {
            try {
              final date = DateTime.parse(vm.movie!.releaseDate);
              formattedDate = DateFormat('dd/MM/yyyy').format(date);
            } catch (e) {
              formattedDate = vm.movie!.releaseDate;
            }
          }

          return Scaffold(
            appBar: AppBar(title: Text(vm.movie!.title)),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Poster
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      'https://image.tmdb.org/t/p/w500${vm.movie!.posterPath}',
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Title
                  Text(
                    vm.movie!.title,
                    style: const TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  // Overview
                  Text(
                    vm.movie!.overView,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 8),

                  // Release & Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Release: $formattedDate',
                        style:
                            const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      Text(
                        'Rating: ${vm.movie!.voteAverage}',
                        style:
                            const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Cast
                  const Text(
                    'Cast:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 140,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: vm.cast.length,
                      itemBuilder: (context, index) {
                        final c = vm.cast[index];
                        return Container(
                          width: 90,
                          margin: const EdgeInsets.only(right: 8),
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  c.profilePath.isNotEmpty
                                      ? 'https://image.tmdb.org/t/p/w200${c.profilePath}'
                                      : 'https://via.placeholder.com/90x120',
                                  width: 90,
                                  height: 90,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                c.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                c.character,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Trailers
                  const Text(
                    'Trailers:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 140,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: vm.trailers.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final t = vm.trailers[index];
                        if (t.site.toLowerCase() == 'youtube') {
                          return TrailerCard(
                            keyYoutube: t.key,
                            name: t.name,
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
