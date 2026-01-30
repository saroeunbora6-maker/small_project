
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_small_app/core/theme/Text_style.dart';
import 'package:project_small_app/core/theme/app_color.dart';
import 'package:project_small_app/feature/home/presentation/bloc/home_bloc.dart';
import 'package:project_small_app/feature/home/presentation/bloc/home_event.dart';
import 'package:project_small_app/feature/home/presentation/bloc/home_state.dart';

class DetailPage extends StatefulWidget {
  final String productID;
  const DetailPage({super.key,required this.productID});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {

    @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(LoadFeedDetailEvent(ID: widget.productID));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<HomeBloc,HomeState>(
      builder: (context,state){
       if(state is HomeLoading){
        return Center(child: CircularProgressIndicator());
       }
       if(state is HomeError){
        return Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 70),
            child: Column(
              children: [
                Text("Error:${state.message}"),
                ElevatedButton(
                onPressed: (){
                  context.read<HomeBloc>().add(
                    LoadFeedDetailEvent(ID: widget.productID)
                  );
                }, 
                child: Text("Retry"))
              ],
            ),
          ),
        );
       }
       if(state is FeedDetailLoaded){
        return Column(
          children: [
             SizedBox(height: 20,),
            Container(
              height: 280,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColor.colorbgFieldInput,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
              ),
              child: Center(child: Image.network(state.productDetail.imageUrl,fit: BoxFit.fill,)),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15,right: 15,top: 10),
              child: Row(
                children: [
                  Text("${state.productDetail.name}",style: AppTextStyle.heading2,),
                  Spacer(),
                  state.productDetail.isFav?
                  Icon(Icons.favorite,color: Colors.red)
                  :Icon(Icons.favorite_border_outlined),
                  
                ],
              ),
            ),
          ],
        );
       }
       return Center(child: Text("No Data"),);
      }
      ),
    );
  }
}