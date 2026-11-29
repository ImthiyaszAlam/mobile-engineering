import 'package:bazaar/viewmodel/product_view_model.dart';
import 'package:bazaar/widget/product_card.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:provider/provider.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() =>
      _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductViewModel>().fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProductViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
      ),

body: viewModel.isLoading
    ? const Center(child: CircularProgressIndicator())
    : viewModel.errorMessage != null
        ? Center(child: Text(viewModel.errorMessage!))
        : GridView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: viewModel.products.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.68,
            ),
            itemBuilder: (context, index) {
              final product = viewModel.products[index];

              return ProductCard(product: product);
            },
          ),
    
    
    );
  }
}