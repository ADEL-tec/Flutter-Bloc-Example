import 'package:bloc_training/features/home/bloc/home_bloc.dart';
import 'package:bloc_training/features/home/ui/product_tile_widget.dart';
import 'package:bloc_training/features/favorite/ui/favorite.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cart/ui/cart.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final HomeBloc _homeBloc = HomeBloc();

  @override
  void initState() {
    super.initState();

    _homeBloc.add(HomeInitialEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Grocery App"),
        actions: [
          IconButton(
            onPressed: () {
              _homeBloc.add(HomeFavoriteButtonNavigationClickedEvent());
            },
            icon: Icon(Icons.favorite),
          ),
          IconButton(
            onPressed: () {
              _homeBloc.add(HomeCartButtonNavigationClickedEvent());
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: BlocConsumer<HomeBloc, HomeState>(
        bloc: _homeBloc,
        listenWhen: (previous, current) => current is HomeActionState,
        buildWhen: (previous, current) => current is! HomeActionState,
        listener: (context, state) {
          if (state is HomeNavigateToCartActionState) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Cart()),
            );
          } else if (state is HomeNavigateToFavoriteActionState) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Favorite()),
            );
          } else if (state is HomeProductLikedActionState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Item Liked")));
          } else if (state is HomeProductCartedActionState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Item Added to Cart")));
          }
        },
        builder: (context, state) {
          switch (state.runtimeType) {
            case const (HomeLoadingState):
              return Center(child: CircularProgressIndicator());
            case const (HomeLoadedSuccessState):
              final success = state as HomeLoadedSuccessState;
              return ListView.builder(
                itemCount: success.products.length,
                itemBuilder: (ctx, index) {
                  return ProductTileWidget(
                    homeBloc: _homeBloc,
                    productDataModel: success.products[index],
                  );
                },
              );
            case const (HomeErrorState):
              return Center(child: Text("error"));
            default:
              return SizedBox();
          }
        },
      ),
    );
  }
}
