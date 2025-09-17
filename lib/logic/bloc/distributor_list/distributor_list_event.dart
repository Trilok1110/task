

import 'package:equatable/equatable.dart';

abstract class DistributorEvent extends Equatable {
  const DistributorEvent();

  @override
  List<Object> get props => [];
}

class FetchDistributors extends DistributorEvent {
  final String type;  // 'Distributor' or 'Detailer'
  const FetchDistributors(this.type);

  @override
  List<Object> get props => [type];
}

class SearchDistributors extends DistributorEvent {
  final String query;
  const SearchDistributors(this.query);

  @override
  List<Object> get props => [query];
}

class LoadMoreDistributors extends DistributorEvent {
  final String type;
  const LoadMoreDistributors(this.type);

  @override
  List<Object> get props => [type];
}