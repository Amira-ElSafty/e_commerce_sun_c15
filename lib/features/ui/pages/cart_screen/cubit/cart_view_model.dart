import 'package:e_commerce_app/domain/entities/response/get_products.dart';
import 'package:e_commerce_app/domain/use_cases/add_to_cart_use_case.dart';
import 'package:e_commerce_app/domain/use_cases/get_items_cart_use_case.dart';
import 'package:e_commerce_app/features/ui/pages/cart_screen/cubit/cart_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/exceptions/app_exception.dart';

@injectable
class CartViewModel extends Cubit<CartStates>{
  AddToCartUseCase addToCartUseCase ;
  GetItemsCartUseCase getItemsCartUseCase ;
  CartViewModel({required this.addToCartUseCase,
  required this.getItemsCartUseCase}):super(CartInitialState());

  int numOfCartItems = 0 ;
  List<GetProducts> productsList = [];

  static CartViewModel get(context) => BlocProvider.of<CartViewModel>(context);


  Future<void> addToCart(String productId)async{
    try{
      emit(AddCartLoadingState());
      var addCartResponse = await addToCartUseCase.invoke(productId);
      numOfCartItems = addCartResponse.numOfCartItems ?? 0 ;
      emit(AddCartSuccessState(numOfCartItems: numOfCartItems));
    }on AppException catch(e){
      emit(AddCartErrorState(message: e.message));
    }
  }
  Future<void> getItemsCart()async{
    try{
      emit(GetCartLoadingState());
      var getCartResponse = await getItemsCartUseCase.invoke();
      numOfCartItems = getCartResponse.numOfCartItems ?? 0 ;
      productsList = getCartResponse.data!.products ?? [];
      emit(GetCartSuccessState(getCart: getCartResponse.data!));
    }on AppException catch(e){
      emit(GetCartErrorState(message: e.message));
    }
  }



}