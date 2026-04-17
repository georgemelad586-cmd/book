class BestSellerResponse {
  int? status;
  String? message;
  BestSellerData? data;

  BestSellerResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? BestSellerData.fromJson(json['data']) : null;
  }
}

class BestSellerData {
  List<Product>? products;

  BestSellerData.fromJson(Map<String, dynamic> json) {
    if (json['products'] != null) {
      products =[];
      products = <Product>[];
      json['products'].forEach((v) {
        products?.add(Product.fromJson(v));
      });
    }
  }
}

class Product {
  int? id;
  String? name;
  dynamic price;
  String? description;
  String? pages;
  String? image;
  num? discount;
  num? priceAfterDiscount;
  int? stock;
  String? category;

  Product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    price = json['price'];
    description = json['description'];
    pages = json['pages'];
    image = json['image'];
    discount = json['discount'];
    priceAfterDiscount = json['price_after_discount'];
    stock = json['stock'];
    category = json['category'];
  }
}
