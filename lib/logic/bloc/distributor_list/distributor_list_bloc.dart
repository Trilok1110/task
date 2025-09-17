import '../../../data/models/distributor.dart';
import '../../../data/models/retailer.dart';
import '../../../data/repositories/distributor_repository.dart';
import 'distributor_list_event.dart';
import 'distributor_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DistributorListBloc extends Bloc<DistributorEvent, DistributorState> {
  final DistributorRepository repo;
  List<dynamic> allData = [];
  int currentPage = 1;
  bool hasMore = true;
  String currentType = 'Distributor'; // Default

  DistributorListBloc(this.repo) : super(DistributorLoading()) {
    on<FetchDistributors>(_onFetch);
    on<SearchDistributors>(_onSearch);
    on<LoadMoreDistributors>(_onLoadMore);
  }

  /// Fetch first page (reset)
  Future<void> _onFetch(
      FetchDistributors event, Emitter<DistributorState> emit) async {
    currentType = event.type; // Keep exact case: "Distributor" / "Retailer"
    allData.clear();
    currentPage = 1;
    hasMore = true;

    emit(DistributorLoading());
    try {
      final items = await repo.fetchEntities(
        page: currentPage,
        type: currentType,
        fromJson: currentType == 'Distributor'
            ? Distributor.fromJson
            : Retailer.fromJson,
      );

      final entities = items['entities'] as List<dynamic>;
      if (entities.isEmpty) hasMore = false;

      allData.addAll(entities);
      currentPage++;
      emit(DistributorLoaded(allData, hasMore: hasMore));
    } catch (e) {
      emit(DistributorError(e.toString()));
    }
  }

  /// Pagination (load more)
  Future<void> _onLoadMore(
      LoadMoreDistributors event, Emitter<DistributorState> emit) async {
    if (!hasMore || currentType != event.type) return;

    emit(DistributorPaginating());
    try {
      final items = await repo.fetchEntities(
        page: currentPage,
        type: currentType,
        fromJson: currentType == 'Distributor'
            ? Distributor.fromJson
            : Retailer.fromJson,
      );

      final entities = items['entities'] as List<dynamic>;
      if (entities.isEmpty) hasMore = false;

      allData.addAll(entities);
      currentPage++;
      emit(DistributorLoaded(allData, hasMore: hasMore));
    } catch (e) {
      emit(DistributorError(e.toString()));
    }
  }

  /// Search from already loaded list
  void _onSearch(
      SearchDistributors event, Emitter<DistributorState> emit) {
    final query = event.query.toLowerCase();
    final filtered = allData.where((item) {
      if (item is Distributor) {
        return item.name.toLowerCase().contains(query);
      } else if (item is Retailer) {
        return item.name.toLowerCase().contains(query);
      }
      return false;
    }).toList();

    emit(DistributorLoaded(filtered, hasMore: hasMore));
  }
}
