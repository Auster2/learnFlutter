import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '阅读test',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const BookShelfScreen(),
    );
  }
}

class BookShelfScreen extends StatelessWidget{
  const BookShelfScreen({super.key});

  final List<Map<String, String>> books = const [
    {
      'title': 'Flutter in Action',
      'cover': 'https://picsum.photos/seed/book1/120/180'
    },
    {
      'title': 'BBB',
      'cover': 'https://picsum.photos/seed/book2/120/180'
    },
    {
      'title': 'CCC',
      'cover': 'https://picsum.photos/seed/book3/120/180'
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(          //这个是啥
      appBar: AppBar(title: const Text('My BookShelf')),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          final book = books[index];          //居然不用类型
          return ListTile(
            leading: Image.network(
              book['cover']!,
              width: 60,
              height: 90,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 60,
                height: 90,
                color: Colors.grey[300],
                child: const Icon(Icons.book, color: Colors.grey),
              ),
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return SizedBox(
                  width: 60,
                  height: 90,
                  child: Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  ),
                );
              },
            ),
            title: Text(book['title']!), //!!!!!
            subtitle: const Text("最后阅读：2小时前"),
            onTap: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("打开 ${book['title']}")));
            }
          );
        }
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {

        },
        child: const Icon(Icons.add),
      ),
    );
  }
}