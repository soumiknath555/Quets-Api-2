import 'package:flutter/cupertino.dart';

class SnProductDetailsPage extends StatelessWidget {
  final String? image;
  final String? thumbnail;
  final String? productName;
  final num? productPrice;
  final String? productDescription;
  final String? productCategory;
  final String? avaliabilityStatus;
  final String? minimumOrderQuantity;
  final String? rating;
  final String? totalReviews;
  final String? stockQuantity;
  final String? brand;
  final String? returnPolicy;
  final String? shoippingInfo;
  final String? tags;
  final String? warranty;
  final String? weight;

  const SnProductDetailsPage({
    Key? key,
    this.image,
    this.thumbnail,
    this.productName,
    this.productPrice,
    this.productDescription,
    this.productCategory,
    this.avaliabilityStatus,
    this.minimumOrderQuantity,
    this.rating,
    this.totalReviews,
    this.stockQuantity,
    this.brand,
    this.returnPolicy,
    this.shoippingInfo,
    this.tags,
    this.warranty,
    this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                height: 250,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(image!),
                ),
              ),

              SizedBox(height: 10),

              Text(productName!),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailsPageModel {
  final String? image;
  final String? thumbnail;
  final String? productName;
  final num? productPrice;
  final String? productDescription;
  final String? productCategory;
  final String? avaliabilityStatus;
  final String? minimumOrderQuantity;
  final String? rating;
  final String? totalReviews;
  final String? stockQuantity;
  final String? brand;
  final String? returnPolicy;
  final String? shoippingInfo;
  final String? tags;
  final String? warranty;
  final String? weight;

  DetailsPageModel({
    required this.image,
    required this.thumbnail,
    required this.productName,
    required this.productPrice,
    required this.productDescription,
    required this.productCategory,
    required this.avaliabilityStatus,
    required this.minimumOrderQuantity,
    required this.rating,
    required this.totalReviews,
    required this.stockQuantity,
    required this.brand,
    required this.returnPolicy,
    required this.shoippingInfo,
    required this.tags,
    required this.warranty,
    required this.weight,
  });
}
