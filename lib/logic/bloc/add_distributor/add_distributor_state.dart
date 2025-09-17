
import 'package:equatable/equatable.dart';

abstract class AddDistributorState extends Equatable {
  const AddDistributorState();

  @override
  List<Object> get props => [];
}

class AddDistributorInitial extends AddDistributorState {}

class AddDistributorSubmitting extends AddDistributorState {}

class AddDistributorSuccess extends AddDistributorState {
  final String message;
  const AddDistributorSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class AddDistributorFailure extends AddDistributorState {
  final String error;
  const AddDistributorFailure(this.error);

  @override
  List<Object> get props => [error];
}