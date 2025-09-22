class ReviewsModels {
  final String? comment;
  final String? date;
  final int? rating;
  final String? reviewerEmail;
  final String? reviewerName;

  ReviewsModels({
    required this.comment,
    required this.date,
    required this.rating,
    required this.reviewerEmail,
    required this.reviewerName,
  });

  factory ReviewsModels.fromJson(Map<String, dynamic> json) {
    return ReviewsModels(
      comment: json["comment"],
      date: json["date"],
      rating: json["rating"],
      reviewerEmail: json["reviewerEmail"],
      reviewerName: json["reviewerName"],
    );
  }
}

class MetaModels {
  final String? barcode;
  final String? createdAt;
  final String? qrCode;
  final String? updatedAt;

  MetaModels({
    required this.barcode,
    required this.createdAt,
    required this.qrCode,
    required this.updatedAt,
  });

  factory MetaModels.fromJson(Map<String, dynamic> json) {
    return MetaModels(
      barcode: json["barcode"],
      createdAt: json["createdAt"],
      qrCode: json["qrCode"],
      updatedAt: json["updatedAt"],
    );
  }
}

class DimensionsModels {
  final num? depth;
  final num? height;
  final num? width;

  DimensionsModels({
    required this.depth,
    required this.height,
    required this.width,
  });

  factory DimensionsModels.fromJson(Map<String, dynamic> json) {
    return DimensionsModels(
      depth: json["depth"],
      height: json["height"],
      width: json["width"],
    );
  }
}

class ProductModels {
  final String? availabilityStatus;
  final String? brand;
  final String? category;
  final String? description;
  final num? discountPercentage;
  final int? id;
  final List<dynamic>? images;
  final num? minimumOrderQuantity;
  final num? price;
  final num? rating;
  final String? returnPolicy;
  final String? shippingInformation;
  final String? sku;
  final num? stock;
  final List<dynamic>? tags;
  final String? thumbnail;
  final String? title;
  final String? warrantyInformation;
  final int? weight;

  final DimensionsModels? dimensions;
  final MetaModels? meta;
  final List<ReviewsModels>? reviews;

  ProductModels({
    required this.availabilityStatus,
    required this.brand,
    required this.category,
    required this.description,
    required this.discountPercentage,
    required this.id,
    required this.images,
    required this.minimumOrderQuantity,
    required this.price,
    required this.rating,
    required this.returnPolicy,
    required this.shippingInformation,
    required this.sku,
    required this.stock,
    required this.tags,
    required this.thumbnail,
    required this.title,
    required this.warrantyInformation,
    required this.weight,
    required this.dimensions,
    required this.meta,
    required this.reviews,
  });

  factory ProductModels.fromJson(Map<String, dynamic> json) {
    List<ReviewsModels> mReviews = [];

    for (Map<String, dynamic> eachReviews in json["reviews"]) {
      mReviews.add(ReviewsModels.fromJson(eachReviews));
    }

    return ProductModels(
      availabilityStatus: json["availabilityStatus"],
      brand: json["brand"],
      category: json["category"],
      description: json["description"],
      discountPercentage: json["discountPercentage"],
      id: json["id"],
      images: json["images"],
      minimumOrderQuantity: json["minimumOrderQuantity"],
      price: json["price"],
      rating: json["rating"],
      returnPolicy: json["returnPolicy"],
      shippingInformation: json["shippingInformation"],
      sku: json["sku"],
      stock: json["stock"],
      tags: json["tags"],
      thumbnail: json["thumbnail"],
      title: json["title"],
      warrantyInformation: json["warrantyInformation"],
      weight: json["weight"],

      dimensions: DimensionsModels.fromJson(json["dimensions"]),
      meta: MetaModels.fromJson(json["meta"]),
      reviews: mReviews,
    );
  }
}

class ProductDataModels {
  final int? limit;
  final List<ProductModels>? products;
  final int skip;
  final int? total;

  ProductDataModels({
    required this.limit,
    required this.products,
    required this.skip,
    required this.total,
  });

  factory ProductDataModels.fromJson(Map<String, dynamic> json) {

    List<ProductModels> mProducts = [];

    for(Map<String ,dynamic> eachProduct in json["products"]) {
      mProducts.add(ProductModels.fromJson(eachProduct));
    }


    return ProductDataModels(
      limit: json["limit"],
      products: mProducts,
      skip: json["skip"],
      total: json["total"],
    );
  }
}
