import 'package:bloc_training/features/cart/bloc/cart_bloc.dart';
import 'package:bloc_training/features/cart/ui/cart_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  final CartBloc _cartBloc = CartBloc();

  @override
  void initState() {
    super.initState();
    _cartBloc.add(CartInitialEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cart")),
      body: BlocConsumer<CartBloc, CartState>(
        bloc: _cartBloc,
        listener: (context, state) {},
        listenWhen: (context, state) => state is CartActionState,
        buildWhen: (context, state) => state is! CartActionState,
        builder: (context, state) {
          switch (state.runtimeType) {
            case const (CartSuccessState):
              final success = state as CartSuccessState;
              return ListView.builder(
                itemCount: success.cartItems.length,
                itemBuilder: (ctx, index) {
                  return CartTileWidget(
                    homeBloc: _cartBloc,
                    productDataModel: success.cartItems[index],
                  );
                },
              );

            default:
              return SizedBox();
          }
        },
      ),
    );
  }
}
