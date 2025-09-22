import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:quets_api_2/Product/models/product_models.dart';
import 'package:http/http.dart' as http;
import 'package:quets_api_2/Product/ui/product_details.dart';
import 'package:quets_api_2/Product/ui_helper/product_card.dart';
import 'package:quets_api_2/routes/app_routes.dart';

class ProductHome extends StatefulWidget {
  const ProductHome({super.key});

  @override
  State<ProductHome> createState() => _ProductHomeState();
}

class _ProductHomeState extends State<ProductHome> {
  List<ProductModels> allProducts = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getAllProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Product Home")),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Container(
          width: double.infinity,
          child: allProducts.isNotEmpty
              ? GridView.builder(
                  itemCount: allProducts.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.7,
                  ),
                  itemBuilder: (_, index) {
                    return ProductCard(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsPage(selectedProduct: allProducts[index])));
                      },
                      image: allProducts[index].images![0],
                      productName: allProducts[index].title,
                      productPrice: allProducts[index].price!,
                    );
                  },
                )
              : Center(child: Text("No Product Yest")),
        ),
      ),
    );
  }

  getAllProduct() async {
    String url = "https://dummyjson.com/products";
    http.Response res = await http.get(Uri.parse(url));

    if (res.statusCode == 200) {
      dynamic mData = jsonDecode(res.body);
      allProducts = ProductDataModels.fromJson(mData).products!;
      setState(() {});
    }
  }
}
