
import 'package:flutter/material.dart';
import 'package:ghoroa_mart/features/products/presentation/widgets/product_details/price_and_add_to_cart_section.dart';
import 'package:ghoroa_mart/features/products/presentation/widgets/product_details/product_image_carousel.dart';


class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});
  static const String name = '/product-details';

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product Details')),
      body: Column(
        children: [
          Expanded(
            child: Column(
              children: [
                ProductImageCarousel()
              ],
            ),
          ),
          PriceAndAddToCartSection(),
          

        ],
      ),
    );
  }
}

