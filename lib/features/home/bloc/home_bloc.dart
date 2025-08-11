import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bloc_training/data/cart_items.dart';
import 'package:bloc_training/data/makeup_data.dart';
import 'package:bloc_training/data/favorite_items.dart';
import 'package:bloc_training/features/home/models/product_data_model.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeInitialEvent>(homeInitialEvent);
    on<HomeCartButtonNavigationClickedEvent>(
      homeCartButtonNavigationClickedEvent,
    );
    on<HomeFavoriteButtonNavigationClickedEvent>(
      homeFavoriteButtonNavigationClickedEvent,
    );
    on<HomeCartButtonClickedEvent>(homeCartButtonClickedEvent);
    on<HomeFavoriteButtonClickedEvent>(homeFavoriteButtonClickedEvent);
  }

  FutureOr<void> homeCartButtonNavigationClickedEvent(
    HomeCartButtonNavigationClickedEvent event,
    Emitter<HomeState> emit,
  ) {
    print('cart Clicked');
    emit(HomeNavigateToCartActionState());
  }

  FutureOr<void> homeFavoriteButtonNavigationClickedEvent(
    HomeFavoriteButtonNavigationClickedEvent event,
    Emitter<HomeState> emit,
  ) {
    print('wishlist Clicked');
    emit(HomeNavigateToFavoriteActionState());
  }

  FutureOr<void> homeCartButtonClickedEvent(
    HomeCartButtonClickedEvent event,
    Emitter<HomeState> emit,
  ) {
    cartItems.add(event.clickedProduct);
    emit(HomeProductCartedActionState());
  }

  FutureOr<void> homeFavoriteButtonClickedEvent(
    HomeFavoriteButtonClickedEvent event,
    Emitter<HomeState> emit,
  ) {
    favoriteItems.add(event.clickedProduct);
    emit(HomeProductLikedActionState());
  }

  FutureOr<void> homeInitialEvent(
    HomeInitialEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadingState());
    await Future.delayed(Duration(seconds: 3));
    emit(
      HomeLoadedSuccessState(
        products: MakeupData.makeupProducts
            .map((e) => ProductDataModel.fromMap(e))
            .toList(),
      ),
    );
  }
}
