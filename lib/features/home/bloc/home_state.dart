part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

sealed class HomeActionState extends HomeState {}

final class HomeInitial extends HomeState {}

final class HomeLoadingState extends HomeState {}

final class HomeLoadedSuccessState extends HomeState {
  final List<ProductDataModel> products;
  HomeLoadedSuccessState({required this.products});
}

final class HomeErrorState extends HomeState {}

final class HomeNavigateToFavoriteActionState extends HomeActionState {}

final class HomeNavigateToCartActionState extends HomeActionState {}

final class HomeProductLikedActionState extends HomeActionState {}

final class HomeProductCartedActionState extends HomeActionState {}
