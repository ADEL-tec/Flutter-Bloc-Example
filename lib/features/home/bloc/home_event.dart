part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

class HomeInitialEvent extends HomeEvent {}

class HomeFavoriteButtonClickedEvent extends HomeEvent {
  final ProductDataModel clickedProduct;

  HomeFavoriteButtonClickedEvent({required this.clickedProduct});
}

class HomeCartButtonClickedEvent extends HomeEvent {
  final ProductDataModel clickedProduct;

  HomeCartButtonClickedEvent({required this.clickedProduct});
}

class HomeFavoriteButtonNavigationClickedEvent extends HomeEvent {}

class HomeCartButtonNavigationClickedEvent extends HomeEvent {}
