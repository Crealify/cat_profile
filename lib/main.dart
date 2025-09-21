// Flutter Cat Info Card
// File: lib/main.dart
// Copy this into a new Flutter project's lib/main.dart and run.

import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cat Info Card Demo',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: Scaffold(
        appBar: AppBar(title: const Text('Cat Info Card')),
        body: const Center(child: CatInfoCard()),
      ),
    );
  }
}

class CatInfoCard extends StatelessWidget {
  const CatInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    // You can replace this URL with any image service such as
    // https://placekitten.com/ or https://cataas.com/cat to get random cat images.
    // const imageUrl =
    //     'https://cdn.pixabay.com/photo/2015/11/16/14/43/cat-1045782_1280.jpg';
    const imageUrl = 'assets/image/cat.jpg';

    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Cat image
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: AspectRatio(
                aspectRatio: 4 / 3,
                child: Image.asset(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey[200],
                    alignment: Alignment.center,
                    child: const Icon(Icons.pets, size: 60, color: Colors.grey),
                  ),
                ),
              ),
            ),

            // Info & actions
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Luna',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Chip(
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.star, size: 16),
                            SizedBox(width: 6),
                            Text('4.8'),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Breed: Domestic Shorthair',
                    style: TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  const Text('Age: 2 years', style: TextStyle(fontSize: 14)),
                  const SizedBox(height: 8),

                  const Text(
                    'A playful and affectionate cat who loves sunspots and feather toys. Good with other pets and litter-trained.',
                    style: TextStyle(fontSize: 13, color: Colors.black87),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton.icon(
                        onPressed: () {
                          // Add action: navigate to details or open contact dialog
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Message owner tapped'),
                            ),
                          );
                        },
                        icon: const Icon(Icons.message),
                        label: const Text('Message'),
                      ),

                      const SizedBox(width: 8),

                      ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Adopt request sent')),
                          );
                        },
                        icon: const Icon(Icons.pets),
                        label: const Text('Adopt'),
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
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

/*
Notes and customization ideas:
- To show a random cat image each time, use: https://cataas.com/cat?random=${DateTime.now().millisecondsSinceEpoch}
- To use a local asset image, add an image to pubspec.yaml and replace Image.network with Image.asset.
- This widget is intentionally small and reusable; embed it in lists or detail pages.
*/
