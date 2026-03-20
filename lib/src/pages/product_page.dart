import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:rest_api_playground/src/pages/product_detail_page.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Products Catalog')),
      body: FutureBuilder(
        future: get(Uri.parse('https://dummyjson.com/products')),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Erra ao consultar productos.'));
          }
          if (!snapshot.hasData) {
            return Center(child: Text('Não existem produtos cadastrados'));
          }

          final json = jsonDecode(snapshot.data!.body);
          final products = json['products'] as List;

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage(products[index]['thumbnail']),
                ),
                title: Text(products[index]['title']),
                subtitle: Text(products[index]['brand'] ?? 'Sem Marca'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
