
import 'package:get_it/get_it.dart';
import 'package:project_small_app/core/network/api_client.dart';
import 'package:project_small_app/core/storage/token_storage.dart';
import 'package:project_small_app/feature/auth/data/datasource/auth_remote_dataresoure.dart';
import 'package:project_small_app/feature/auth/data/respositories/respository_Impl.dart';
import 'package:project_small_app/feature/auth/domain/respositories/auth_respository.dart';
import 'package:project_small_app/feature/auth/domain/usecase/login_usecase.dart';
import 'package:project_small_app/feature/auth/domain/usecase/otp_send_usecase.dart';
import 'package:project_small_app/feature/auth/domain/usecase/register_usecase.dart';
import 'package:project_small_app/feature/auth/domain/usecase/resentPassword_usecase.dart';
import 'package:project_small_app/feature/auth/domain/usecase/verify_otp_usecase.dart';
import 'package:project_small_app/feature/auth/presentation/bloc/bloc.dart';
import 'package:project_small_app/feature/home/data/remot_datasoure/home_remot_datasourse.dart';
import 'package:project_small_app/feature/home/data/repository_Imple/home_repo_Impl.dart';
import 'package:project_small_app/feature/home/domain/repository/home_repo.dart';
import 'package:project_small_app/feature/home/domain/usecase/get_benner_usecase.dart';
import 'package:project_small_app/feature/home/domain/usecase/get_bestSelling_usecase.dart';
import 'package:project_small_app/feature/home/domain/usecase/get_feedDetail_usecase.dart';
import 'package:project_small_app/feature/home/domain/usecase/get_feed_usecase.dart';
import 'package:project_small_app/feature/home/presentation/bloc/home_bloc.dart';

final sl=GetIt.instance;
Future<void>init()async{
 sl.registerFactory(()=>AuthBloc(sl(),sl(),sl(),sl(),sl(),sl()));
 sl.registerFactory(()=>HomeBloc(sl(),sl(),sl(),sl()));
 sl.registerFactory(()=>ApiClient());
 sl.registerLazySingleton<TokenStorage>(()=>TokenStorage());

  sl.registerLazySingleton(()=>LoginUsecase(sl()));
   sl.registerLazySingleton(() => RegisterUsecase(sl()));
   sl.registerLazySingleton(() => ResentpasswordUsecase(authRespository: sl()));
   sl.registerLazySingleton(()=>OtpSendUsecase(sl()));
   
   sl.registerLazySingleton(()=>GetBennerUsecase(repo: sl()));
   sl.registerLazySingleton(()=>GetFeedUsecase(repo: sl()));
   sl.registerLazySingleton(()=>GetBestsellingUsecase(repo: sl()));
   sl.registerLazySingleton(()=>GetFeeddetailUsecase(repo: sl()));
   sl.registerLazySingleton(()=>VerifyOtpUsecase(sl()));

 sl.registerLazySingleton<AuthRespository>(()=>RespositoryImpl(sl()));
 sl.registerLazySingleton<HomeRepo>(()=>HomeRepoImpl((sl())));

sl.registerLazySingleton(() => AuthRemoteDataresoure(sl()));
 sl.registerLazySingleton(()=>HomeRemotDatasourse());
}