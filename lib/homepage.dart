import 'package:flutter/material.dart';

import 'controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    Apiclass apiclass = Apiclass();

    return Scaffold(
      appBar: AppBar(title: Text("API Data")),
      body: FutureBuilder<List<dynamic>>(
        future: apiclass.fetchData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator()); // loading
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}')); // error
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No data available')); // empty
          } else {
            final data = snapshot.data!;
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index];
                return ListTile(
                  title: Text(item['title']),
                  subtitle: Text(item['body']),
                );
              },
            );
          }
        },
      ),
    );
  }
}