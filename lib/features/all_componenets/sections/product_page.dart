// ─── 6. PAGE ──────────────────────────────────────────────────────────────────
// lib/features/products/presentation/pages/products_page.dart

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infodesk/core/widgets/network_image_chache.dart';
import 'package:infodesk/features/all_componenets/cubit/product_cubit.dart';
import 'package:infodesk/features/all_componenets/data/models/product_model.dart';
import 'package:shimmer/shimmer.dart';

// ─── Const values ────────────────────────────────────────────────────────────
const _kGridDelegate = SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 0.72);

const _kCardRadius = BorderRadius.all(Radius.circular(12));
const _kCardDecoration = BoxDecoration(
  color: Colors.white,
  borderRadius: _kCardRadius,
  boxShadow: [BoxShadow(color: Color(0x14000000), blurRadius: 8, offset: Offset(0, 2))],
);

@RoutePage()
class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  @override
  void initState() {
    super.initState();
    context.read<ProductCubit>().fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) => switch (state) {
          ProductInitial() || ProductLoading() => const _ProductShimmerGrid(),
          ProductLoaded(:final products) => _ProductGrid(products: products),
          ProductError(:final message) => _ErrorView(message: message),
        },
      ),
    );
  }
}

// ─── Grid ─────────────────────────────────────────────────────────────────────

class _ProductGrid extends StatelessWidget {
  const _ProductGrid({required this.products});
  final List<ProductModel> products;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: _kGridDelegate,
      itemCount: products.length,
      // addRepaintBoundaries: true — default, GridView itemlarni izolatsiya qiladi
      itemBuilder: (context, index) => _ProductCard(product: products[index]),
    );
  }
}

// ─── Card ─────────────────────────────────────────────────────────────────────

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product});
  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: _kCardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Rasm
          ClipRRect(
            borderRadius: _kCardRadius,
            child: NetworkImageCache(imgUrl: product.image, heightH: 140, widthW: double.infinity, fit: BoxFit.contain),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nomi
                Text(
                  product.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                // Narxi
                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF2E7D32)),
                ),
                const SizedBox(height: 4),
                // Rating
                _RatingRow(rate: product.ratingRate, count: product.ratingCount),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Rating ───────────────────────────────────────────────────────────────────

class _RatingRow extends StatelessWidget {
  const _RatingRow({required this.rate, required this.count});
  final double rate;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.star_rounded, size: 14, color: Color(0xFFFFA726)),
        const SizedBox(width: 2),
        Text(rate.toString(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500)),
        const SizedBox(width: 4),
        Text('($count)', style: const TextStyle(fontSize: 10, color: Colors.grey)),
      ],
    );
  }
}

// ─── Shimmer ──────────────────────────────────────────────────────────────────

class _ProductShimmerGrid extends StatelessWidget {
  const _ProductShimmerGrid();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: _kGridDelegate,
      itemCount: 6, // skeleton uchun 8 ta
      itemBuilder: (_, _) => RepaintBoundary(child: const _ShimmerItem()),
    );
  }
}

class _ShimmerItem extends StatelessWidget {
  const _ShimmerItem();

  static const _boxDecoration = BoxDecoration(color: Colors.white, borderRadius: _kCardRadius);

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: _kCardDecoration,
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 140,
                width: double.infinity,
                child: DecoratedBox(decoration: _boxDecoration), //
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 12,
                    width: double.infinity,
                    child: DecoratedBox(decoration: _boxDecoration),
                  ),
                  SizedBox(height: 4),
                  SizedBox(height: 12, width: 100, child: DecoratedBox(decoration: _boxDecoration)),
                  SizedBox(height: 6),
                  SizedBox(height: 10, width: 60, child: DecoratedBox(decoration: _boxDecoration)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Error ────────────────────────────────────────────────────────────────────

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 12),
          Text(message, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: () => context.read<ProductCubit>().fetchProducts(), child: const Text('Qayta urinish')),
        ],
      ),
    );
  }
}
