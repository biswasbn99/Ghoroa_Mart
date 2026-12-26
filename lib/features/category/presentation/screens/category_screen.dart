import 'package:flutter/material.dart';
import 'package:ghoroa_mart/features/shared/presentation/providers/main_nav_holder_provider.dart';
import 'package:ghoroa_mart/features/shared/presentation/widgets/category_item.dart';
import 'package:provider/provider.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, _) => _backTohome(),
      child: Scaffold(
        appBar: AppBar(
          title: Text('Category'),
          leading: IconButton(
            onPressed: () => _backTohome(),
            icon: Icon(Icons.arrow_back_ios),
          ),
        ),

        body: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            return FittedBox(child: CategoryItem());
          },
        ),
      ),
    );
  }

  void _backTohome() {
    context.read<MainNavHolderProvider>().backToHome();
  }
}
