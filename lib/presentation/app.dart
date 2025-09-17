import 'package:distributor_app/presentation/screens/add_distributor/add_distributor_screen.dart';
import 'package:distributor_app/presentation/screens/distributor_list/distributor_list_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/constants/app_constants.dart';
import '../data/repositories/distributor_repository.dart';
import '../data/services/api_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../logic/bloc/add_distributor/add_distributor_bloc.dart';
import '../logic/bloc/distributor_list/distributor_list_bloc.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final distributorRepo = DistributorRepository(ApiService());

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => DistributorListBloc(distributorRepo),
        ),
        BlocProvider(
          create: (context) => AddDistributorBloc(
            distributorRepo,
            BlocProvider.of<DistributorListBloc>(context),
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        title: AppConstants.appName,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
          useMaterial3: true,
          textTheme: GoogleFonts.robotoTextTheme(),
        ),
        initialRoute: '/',
        routes: {
          '/': (_) => const DistributorListScreen(),
          '/add_distributor': (context) {
            final args = ModalRoute.of(context)?.settings.arguments;
            return AddDistributorScreen(item: args);
          },
        },
      ),
    );
  }
}
