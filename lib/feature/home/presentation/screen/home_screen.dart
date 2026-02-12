import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_small_app/core/routing/app_rout.dart';
import 'package:project_small_app/core/theme/Text_style.dart';
import 'package:project_small_app/core/theme/app_color.dart';
import 'package:project_small_app/feature/home/domain/entities/banner.dart';
import 'package:project_small_app/feature/home/domain/entities/products.dart';
import 'package:project_small_app/feature/home/presentation/bloc/home_bloc.dart';
import 'package:project_small_app/feature/home/presentation/bloc/home_event.dart';
import 'package:project_small_app/feature/home/presentation/bloc/home_state.dart';
import 'package:project_small_app/feature/home/presentation/screen/detail_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(LoadHomeDataEvent());
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async{
            context.read<HomeBloc>().add(LoadHomeDataEvent());
           await Future.delayed(Duration(seconds: 1));
        },
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.only(top: 75,left: 20,right: 20),
            child: Column(
              children: [
                Image.asset("asset/logo/Group.png"),
                SizedBox(height: 15,),
                Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_history),
                    Text("Dhaka, Banassre",style: TextStyle(fontWeight: FontWeight.normal,fontSize: 20),),
                  ],
                ),
                SizedBox(height: 15,),
                _buildInputField(),
                SizedBox(height: 14,),
                BlocBuilder<HomeBloc,HomeState>(
                  builder: (context,state){
                    if(state is HomeLoading){ 
                      return CircularProgressIndicator();
                    } 
                    if(state is HomeError){
                      return Center(
                      child:  Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text("Error: ${state.message}"),
                          SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () {
                              context.read<HomeBloc>().add(LoadHomeDataEvent());
                            },
                            child: Text("Retry"),
                          ),
                        ],
                      )
          
                      );
                    }
                    if(state is HomeLoaded){
                      return Column(
                        children: [
                          _showbanner(state.banners),
                          SizedBox(height: 10,),
                          Row(
                            spacing: 186,
                            children: [
                              Text("Exclusive Offer",style: AppTextStyle.title.copyWith(
                                color: Colors.blue
                              ),),
                              TextButton(onPressed: (){},
                               child:Text("See All",style: AppTextStyle.title.copyWith(color:Colors.blue)),)
                            ],
                          ),
                          SizedBox(height: 10,),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: List.generate(state.feeds.length,(i)=>_buildCartProduct(context,state.feeds[i]) ),
                            ),
                          ),
                          Row(
                            spacing: 186,
                            children: [
                              Text("Best Selling",style: AppTextStyle.title.copyWith(
                                color: Colors.blue
                              ),),
                              TextButton(onPressed: (){},
                               child:Text("See All",style: AppTextStyle.title.copyWith(color:Colors.blue)),)
                            ],
                          ),
                          SizedBox(height: 10,),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: List.generate(state.feeds.length,(i)=>_buildCartProduct(context,state.bestSelling[i]) ),
                            ),
                          ),
                        ],
                      );
                    }
                    return SizedBox.shrink();
                  }),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
            switch (value) {
            case 0:
              Navigator.pushNamed(context, AppRout.home);
            case 1:
              Navigator.pushNamed(context, AppRout.explore);
            case 2:
              Navigator.pushNamed(context, AppRout.cart);
            case 3:
              Navigator.pushNamed(context, AppRout.favorite);
            case 4:
              Navigator.pushNamed(context, AppRout.account);
          }
        },
        type: BottomNavigationBarType.fixed,
        items:[
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.explore),label: "Explore"),
          BottomNavigationBarItem(icon: Icon(Icons.card_travel),label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite),label: "Favorite"),
          BottomNavigationBarItem(icon: Icon(Icons.person),label: "Account"),
        ],
        
         ),
    );
  }
  Widget _buildCartProduct(BuildContext context, Products item){
        return InkWell(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>DetailPage(productID: item.id,)));
          },
          child: Container(
          height: 300,
          width: 225,
            margin: EdgeInsets.only(right: 24),
          padding: EdgeInsets.only(left: 14, right: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(width: 1,color: const Color.fromARGB(255, 179, 163, 158))
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 140,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                 child: Image(image: NetworkImage(item.imageUrl),fit: BoxFit.contain,),
                ),
              ),
              SizedBox(height: 10,),
              Text("${item.name}",style: AppTextStyle.heading2,),
              SizedBox(height: 10,),
              Row(
                children: [
                  Text("${item.qty}",style: AppTextStyle.title,),
                  Text("${item.type}",style: AppTextStyle.title,),
                ],
              ),
              SizedBox(height: 15,),
              Row(
                children: [
                  Text("\$${item.price}",style: AppTextStyle.heading2,),
                  Spacer(),
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: AppColor.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(child: Icon(Icons.add,color: Colors.white,)),
                  ),
                ],
              )
            ],
          ),
                ),
        );

  }
   Widget _buildInputField(){
    return Container(
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColor.colorbgFieldInput,
      borderRadius: BorderRadius.circular(15),
      ),
      child:Row(
        children: [
          SizedBox(width: 10,),
          Icon(Icons.search),
          SizedBox(width: 10,),
          Text("Search Store"),
        ],
      )
    
    );
   }

   Widget _showbanner(List<BannerPoster>banners){
    return CarouselSlider(
   items: List.generate(banners.length,(index){
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.network(banners[index].imageUrl),
        ),
      );
   }),
   options: CarouselOptions(
      height: 200,
      aspectRatio: 16/9,
      viewportFraction: 2,
      initialPage: 0,
      enableInfiniteScroll: true,
      reverse: false,
      autoPlay: false,
      autoPlayInterval: Duration(seconds: 3),
      autoPlayAnimationDuration: Duration(milliseconds: 800),
      autoPlayCurve: Curves.fastOutSlowIn,
      enlargeCenterPage: true,
      enlargeFactor: 0.3,
      scrollDirection: Axis.horizontal,
   )
 );
      
   }
}