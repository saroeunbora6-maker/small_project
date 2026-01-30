class HomeRemotDatasourse {
  Future<List<Map<String,dynamic>>>getBanner()async{
    await Future.delayed(Duration(seconds: 1));
    return [
      {
        "id":"1" ,
        "imageUrl":"https://img.pikbest.com/templates/2022/11/29014704/fresh-vegetable-delivery-promotion-poster-exhibition-board-background_11436.jpg!sw800",
      },
        { 
        "id":"2" ,
        "imageUrl":"https://cdn.shopify.com/s/files/1/0397/6842/4614/files/CF_V_Program_is_BACK_-_EN.webp?v=1764098287",
      },
       { 
        "id":"1" ,
        "imageUrl":"https://images.indianexpress.com/2021/02/fruit-juice-1200.jpg?w=1200",
      },
    ];
  }
  Future<List<Map<String,dynamic>>>getFeed()async{
    await Future.delayed(Duration(seconds: 1));
    return [
      {
        "id":"1",
        "name":"Banana",
        "qty":"7",
        "type":"pcs",
        "price":"5.5",
        "imageUrl":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHGfunozkZDQlO3C6eKUmoY8Oubd_hY4M6fg&s",
      },
       {
        "id":"2",
        "name":"Apple",
        "qty":"7",
        "type":"pcs",
        "price":"5.5",
        "imageUrl":"https://static.vecteezy.com/system/resources/thumbnails/041/643/210/small/ai-generated-red-apple-with-a-leaf-and-water-droplets-suitable-for-food-blogs-recipes-healthy-eating-articles-grocery-stores-and-nutrition-websites-png.png",
      },
       {
        "id":"3",
        "name":"Apple",
        "qty":"7",
        "type":"pcs",
        "price":"5.5",
        "imageUrl":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR9yz1d_OrZBKB6TIWRyUtCIPBIjgyDOpybxw&s",
      },
      ];
  }
  Future<List<Map<String,dynamic>>> getBestSelling()async{
    await Future.delayed(Duration(seconds: 1));
    return [
      {
        "id":"1",
        "name":"Pear",
        "qty":"7",
        "type":"pcs",
        "price":"5.5",
        "imageUrl":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQBKCjHMhC8zdyTrI2e2ENgMwen4T7kjTc3MQ&s",
      },
       {
        "id":"2",
        "name":"Watermelon",
        "qty":"7",
        "type":"pcs",
        "price":"5.5",
        "imageUrl":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtePkvo8ir2gHLURANiomZOll-v0LiNBgqAQ&s",
      },
       {
        "id":"3",
        "name":"Durain",
        "qty":"7",
        "type":"pcs",
        "price":"5.5",
        "imageUrl":"https://img.pikbest.com/png-images/20240715/durian-fruit-on-transparent-background_10669903.png!sw800",
      },
      ];
  }
  Future<Map<String,dynamic>>getDetailpage(String ID)async{
    await Future.delayed(Duration(seconds: 1));
    return{
      "id":ID,
      "name":"Banana",
      "qty":7,
      "type":"pcs",
      "price":5.55,
      "desc":"ggggg",
      "isFav":false,
      "nutrition":5.2,
      "review":4.1,
      "imageUrl":"https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHGfunozkZDQlO3C6eKUmoY8Oubd_hY4M6fg&s",
    };
    
  }
}