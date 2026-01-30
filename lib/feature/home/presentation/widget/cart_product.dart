import 'package:flutter/material.dart';
import 'package:project_small_app/core/theme/Text_style.dart';
import 'package:project_small_app/core/theme/app_color.dart';
import 'package:project_small_app/feature/home/presentation/bloc/home_state.dart';

 Widget _buildCartProduct(HomeLoaded state, int i){
        return Container(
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
               child: Image(image: NetworkImage(state.feeds[i].imageUrl),fit: BoxFit.contain,),
              ),
            ),
            SizedBox(height: 10,),
            Text("${state.feeds[i].name}",style: AppTextStyle.heading2,),
            SizedBox(height: 10,),
            Row(
              children: [
                Text("${state.feeds[i].qty}",style: AppTextStyle.title,),
                Text("${state.feeds[i].type}",style: AppTextStyle.title,),
              ],
            ),
            SizedBox(height: 15,),
            Row(
              children: [
                Text("\$${state.feeds[i].price}",style: AppTextStyle.heading2,),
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
      );

  }