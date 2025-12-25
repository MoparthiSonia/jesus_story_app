import 'package:flutter/material.dart';
import 'story_data.dart';

class StoryPage extends StatelessWidget {
  final int pageIndex;
  const StoryPage({super.key, required this.pageIndex});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Image
            Image.network(
              storyPages[pageIndex]['image']!,
              height: 260,
              width: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return const Center(child: CircularProgressIndicator());
              },
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(Icons.image_not_supported, size: 50),
                );
              },
            ),

            // Text
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                storyPages[pageIndex]['text']!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, height: 1.6),
              ),
            ),

            Text(
              'Page ${pageIndex + 1} of ${storyPages.length}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            const Spacer(),

            // Navigation
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  if (pageIndex > 0)
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                StoryPage(pageIndex: pageIndex - 1),
                          ),
                        );
                      },
                      child: const Text('Previous'),
                    ),

                  const Spacer(),

                  if (pageIndex < storyPages.length - 1)
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                StoryPage(pageIndex: pageIndex + 1),
                          ),
                        );
                      },
                      child: const Text('Next'),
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
