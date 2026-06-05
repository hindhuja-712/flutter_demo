import 'package:flutter/material.dart';
import 'package:flutter_new/colors.dart';
import 'package:flutter_new/kicons.dart';
import 'package:flutter_new/drawerMenu.dart';

class HomeScreen extends StatelessWidget {
  final List<String> bannersList = [
    "https://images.unsplash.com/photo-1638439430466-b2bb7fdc1d67?w=400",
    "https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=400",
    "https://images.unsplash.com/photo-1645371958635-88dd6c8e1be7?w=400",
  ];

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(seconds:3),
      //transform:Matrix4.translationValues(200, 80, 0),
      child: Scaffold(
        drawer: Drawermenu(),
      
        appBar: AppBar(
          leading: Builder(
            builder: (context) => IconButton(
              icon: Icon(Icons.menu, color: Colors.black),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0.0,
          title: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Delivery to ",
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Current Location",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    Icon(Icons.keyboard_arrow_down,
                        color: primaryColor, size: 30),
                  ],
                ),
              ],
            ),
          ),
        ),
      
        body: SingleChildScrollView(
          child: Column(
            children: [
            
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 45,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset(
                                SEARCH_ICON,
                                height: 18,
                                width: 18,
                              ),
                            ),
                            Text(
                              "Search Foods",
                              style: TextStyle(
                                  color: Colors.grey, fontSize: 17),
                            ),
                          ],
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Image.asset(
                        FILTER_ICON,
                        height: 25,
                        width: 25,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
      
             
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category Title
                    Text(
                      "Category",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 20),
                    ),
      
                    SizedBox(height: 10),
      
                    // Category List
                    SizedBox(
                      height: 110,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: listCards.length,
                        itemBuilder: (context, index) {
                          return CategoryCard(
                            categoryModel: listCards[index],
                          );
                        },
                      ),
                    ),
      
                    SizedBox(height: 20),
      
                    // Popular Title (fixed spacing)
                    Text(
                      "Popular",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 20),
                    ),
      
                    // Popular Items
                    for (int i = 0; i < bannersList.length; i++)
                      Container(
                        margin: EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.shade300,
                              blurRadius: 5,
                            )
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Image FIXED
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                bannersList[i],
                                height: 220,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
      
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                "Food Product Name",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
      
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Row(
                                children: [
                                  Icon(Icons.star,
                                      color: Colors.deepOrange, size: 16),
                                  SizedBox(width: 5),
                                  Text("4.5",
                                      style: TextStyle(
                                          color: Colors.deepOrange)),
                                  SizedBox(width: 5),
                                  Text("(128 Ratings)"),
                                  SizedBox(width: 10),
      
                                  // FIXED overflow
                                  Expanded(
                                    child: Text(
                                      "Cafe Western Food",
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
      
                                  Text("\$5"),
                                ],
                              ),
                            ),
                            SizedBox(height: 10),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class CategoryCard extends StatelessWidget {
  final CategoryModel categoryModel;

  const CategoryCard({required this.categoryModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      margin: EdgeInsets.only(right: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              color: Color.fromARGB(255, 233, 227, 227),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Image.asset(categoryModel.imageUrl),
            ),
          ),
          SizedBox(height: 5),
          Text(
            categoryModel.title,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}


class CategoryModel {
  String imageUrl;
  String title;
  String? remoteUrl;

  CategoryModel(this.imageUrl, this.title, {this.remoteUrl});
}

List<CategoryModel> listCards = [
  CategoryModel("assets/demo/discount.png", "Offer"),
  CategoryModel("assets/demo/burger.png", "Burger"),
  CategoryModel("assets/demo/drinks.png", "Drinks"),
  CategoryModel("assets/demo/noodles.png", "Noodles"),
  CategoryModel("assets/demo/pizza.png", "Pizza"),
];

// 🔹 Popular Model
class PopularItemModel {
  String imageurl;
  String foodName;
  String hotelName;
  double rating;
  int ratingCount;
  String remoteUrl;

  PopularItemModel(
    this.imageurl,
    this.foodName,
    this.hotelName,
    this.rating,
    this.ratingCount,
    this.remoteUrl,
  );
}