import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_small_app/feature/home/domain/usecase/get_benner_usecase.dart';
import 'package:project_small_app/feature/home/domain/usecase/get_bestSelling_usecase.dart';
import 'package:project_small_app/feature/home/domain/usecase/get_feedDetail_usecase.dart';
import 'package:project_small_app/feature/home/domain/usecase/get_feed_usecase.dart';
import 'package:project_small_app/feature/home/presentation/bloc/home_event.dart';
import 'package:project_small_app/feature/home/presentation/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent,HomeState>{
  final GetBennerUsecase getBennerUsecase;
  final GetFeedUsecase getFeedUsecase;
  final GetBestsellingUsecase getBestsellingUsecase;
  final GetFeeddetailUsecase getFeeddetailUsecase;

    HomeBloc(this.getBennerUsecase,this.getFeedUsecase,this.getBestsellingUsecase,this.getFeeddetailUsecase):super(HomeInitail()){
    on<LoadHomeDataEvent>((event,emit)async{
      emit(HomeLoading());
      try{
        final banners=await getBennerUsecase();
        final feeds=await getFeedUsecase();
        final bestSelling=await getBestsellingUsecase();
        emit(HomeLoaded(banners: banners,feeds: feeds,bestSelling: bestSelling),);
      }catch(e){
        emit(HomeError(message: e.toString()));
      }
    });
    on<LoadFeedDetailEvent>((event,emit)async{
      emit(HomeLoading());
      try{
        final feedDetail=await getFeeddetailUsecase(event.ID);
        emit(FeedDetailLoaded(productDetail: feedDetail));
      }catch(e){
        emit(HomeError(message: e.toString()));
      }
    });
    
  }
}