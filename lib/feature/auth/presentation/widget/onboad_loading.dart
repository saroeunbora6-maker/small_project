// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:project_small_app/feature/auth/presentation/bloc/bloc.dart';
// import 'package:project_small_app/feature/auth/presentation/bloc/state.dart';

// class OnboadLoading extends StatelessWidget {
//   const OnboadLoading({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<AuthBloc, AuthStae>(
//       builder: (context, state) {
//         if (state is AuthLoadin) {
//           return const Center(
//             child: CircularProgressIndicator(),
//           );
//         }
//         return const SizedBox.shrink();
//       },
//     );
//   }
// }
