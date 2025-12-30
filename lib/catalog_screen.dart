import 'package:flutter/material.dart';
import 'detail_screen.dart';


class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Каталог'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          final title = 'Item ${index + 1}';
          final description = 'Короткое описание элемента ${index + 1}';

          return ListTile(
            leading: const Icon(Icons.folder),
            title: Text(title),
            subtitle: Text(description),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(
                    title: title,
                    description: description,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
