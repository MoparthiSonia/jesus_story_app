import 'package:flutter/material.dart';
import 'story_page.dart';

void main() {
  runApp(const JesusStoriesApp());
}

class JesusStoriesApp extends StatelessWidget {
  const JesusStoriesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jesus Stories',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        fontFamily: 'Georgia',
      ),
      home: const StoryListPage(),
    );
  }
}

class StoryListPage extends StatelessWidget {
  const StoryListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            // ✅ Force full screen background
            Positioned.fill(
              child: Image.network(
                'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4a/Jesus_Christ_Pantocrator.jpg/1024px-Jesus_Christ_Pantocrator.jpg',
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(
                      Icons.image_not_supported,
                      size: 60,
                      color: Colors.white,
                    ),
                  );
                },
              ),
            ),

            // Dark overlay
            Container(color: Colors.black.withOpacity(0.45)),

            // Content
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Jesus Stories',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'A peaceful journey through His life',
                    style: TextStyle(fontSize: 18, color: Colors.white70),
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 36, vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const StoryPage(pageIndex: 0),
                        ),
                      );
                    },
                    child: const Text(
                      'Start Reading',
                      style: TextStyle(fontSize: 18),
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
