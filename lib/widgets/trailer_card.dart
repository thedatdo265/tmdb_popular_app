import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class TrailerCard extends StatelessWidget {
  final String keyYoutube;
  final String name;

  const TrailerCard({super.key, required this.keyYoutube, required this.name});

  @override
  Widget build(BuildContext context) {
    final thumbnailUrl = 'https://img.youtube.com/vi/$keyYoutube/0.jpg';
    final videoUrl = 'https://www.youtube.com/watch?v=$keyYoutube';

    return GestureDetector(
      onTap: () async {
        final uri = Uri.parse(videoUrl);
        if (!await launchUrl(uri)) {
          throw 'Could not launch $videoUrl';
        }
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              thumbnailUrl,
              width: 200,
              height: 120,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            width: 200,
            height: 120,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.black26,
            ),
          ),
          const Icon(
            Icons.play_circle_fill,
            color: Colors.white,
            size: 50,
          ),
          Positioned(
            bottom: 8,
            left: 8,
            right: 8,
            child: Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
