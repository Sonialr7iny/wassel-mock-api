import 'package:bloc/bloc.dart';
import 'package:order_tracker_app/features/order_tracker/presentation/logic/order_state.dart';

import '../../domain/repositories/order_repository.dart';

class OrderCubit extends Cubit<OrderState> {
  final OrderRepository orderRepository;
  OrderCubit(this.orderRepository) : super(OrderInitial());

  bool _isFetching = false;

  Future<void> getOrders() async {
    if (_isFetching || isClosed) return;
    _isFetching = true;
    final previousState = state;

    if (previousState is OrderLoaded) {
      emit(previousState.copyWith(isRefreshing: true));
    } else {
      emit(const OrderLoading());
    }
    try {
      final result = await orderRepository.getOrders();
      if (isClosed) return;
      emit(
        OrderLoaded(
          orders: result.orders,
          isStale: result.isStale,
          lastUpdated: result.lastUpdated,
        ),
      );
    } catch (e) {
      if (isClosed) return;

      if (previousState is OrderLoaded) {
        emit(previousState.copyWith(isRefreshing: false, isStale: true));
      } else {
        emit(const OrderError('تعذر تحميل الطلبات، يرجى المحاولة مرة أخرى.'));
      }
    } finally {
      _isFetching = false;
    }
  }
}
