import 'package:equatable/equatable.dart';
import '../../../data/models/distributor.dart';
import '../../../data/models/retailer.dart';

abstract class DistributorState extends Equatable {
  const DistributorState();

  @override
  List<Object> get props => [];
}

class DistributorLoading extends DistributorState {}

class DistributorLoaded extends DistributorState {
  final List<dynamic> items;
  final bool hasMore;
  const DistributorLoaded(this.items, {this.hasMore = true});

  @override
  List<Object> get props => [items];
}

class DistributorError extends DistributorState {
  final String message;
  const DistributorError(this.message);

  @override
  List<Object> get props => [message];
}

class DistributorPaginating extends DistributorState {}