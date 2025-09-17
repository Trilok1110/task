
import 'package:equatable/equatable.dart';

abstract class AddDistributorEvent extends Equatable {
  const AddDistributorEvent();

  @override
  List<Object> get props => [];
}

class SubmitDistributor extends AddDistributorEvent {
  final Map<String, dynamic> data;
  final String type; // 'Distributor' or 'Retailer'

  const SubmitDistributor(this.data, this.type);

  @override
  List<Object> get props => [data, type];
}