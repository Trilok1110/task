import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:distributor_app/logic/bloc/distributor_list/distributor_list_bloc.dart'; // Adjust path
import 'package:distributor_app/logic/bloc/distributor_list/distributor_list_event.dart'; // Adjust path
import '../../../data/repositories/distributor_repository.dart';
import 'add_distributor_event.dart';
import 'add_distributor_state.dart';

class AddDistributorBloc extends Bloc<AddDistributorEvent, AddDistributorState> {
  final DistributorRepository repo;
  final DistributorListBloc listBloc;

  AddDistributorBloc(this.repo, this.listBloc) : super(AddDistributorInitial()) {
    on<SubmitDistributor>(_onSubmit);
  }

  Future<void> _onSubmit(SubmitDistributor event, Emitter<AddDistributorState> emit) async {
    emit(AddDistributorSubmitting());
    try {
      final res = event.type == 'Distributor'
          ? await repo.addOrUpdateDistributor(event.data)
          : await repo.addOrUpdateRetailer(event.data);
      // Refresh the list
      listBloc.add(FetchDistributors(event.type));
      emit(AddDistributorSuccess(res['msg']));
    } catch (e) {
      emit(AddDistributorFailure(e is Exception ? e.toString().replaceFirst('Exception: ', '') : e.toString()));
    }
  }
}