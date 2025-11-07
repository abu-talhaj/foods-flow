// To parse this JSON data, do
//
//     final productsModel = productsModelFromJson(jsonString);

import 'dart:convert';

ProductsModel productsModelFromJson(String str) => ProductsModel.fromJson(json.decode(str));

String productsModelToJson(ProductsModel data) => json.encode(data.toJson());

class ProductsModel {
  String status;
  String message;
  DateTime timestamp;
  Data data;

  ProductsModel({
    required this.status,
    required this.message,
    required this.timestamp,
    required this.data,
  });

  factory ProductsModel.fromJson(Map<String, dynamic> json) => ProductsModel(
    status: json["status"],
    message: json["message"],
    timestamp: DateTime.parse(json["timestamp"]),
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "timestamp": timestamp.toIso8601String(),
    "data": data.toJson(),
  };
}

class Data {
  List<Product> products;
  Pagination pagination;

  Data({
    required this.products,
    required this.pagination,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    products: List<Product>.from(json["products"].map((x) => Product.fromJson(x))),
    pagination: Pagination.fromJson(json["pagination"]),
  );

  Map<String, dynamic> toJson() => {
    "products": List<dynamic>.from(products.map((x) => x.toJson())),
    "pagination": pagination.toJson(),
  };
}

class Pagination {
  int total;
  int count;
  int perPage;
  int currentPage;
  int totalPages;
  Links links;

  Pagination({
    required this.total,
    required this.count,
    required this.perPage,
    required this.currentPage,
    required this.totalPages,
    required this.links,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
    total: json["total"],
    count: json["count"],
    perPage: json["per_page"],
    currentPage: json["current_page"],
    totalPages: json["total_pages"],
    links: Links.fromJson(json["links"]),
  );

  Map<String, dynamic> toJson() => {
    "total": total,
    "count": count,
    "per_page": perPage,
    "current_page": currentPage,
    "total_pages": totalPages,
    "links": links.toJson(),
  };
}

class Links {
  String first;
  String last;
  dynamic prev;
  dynamic next;

  Links({
    required this.first,
    required this.last,
    required this.prev,
    required this.next,
  });

  factory Links.fromJson(Map<String, dynamic> json) => Links(
    first: json["first"],
    last: json["last"],
    prev: json["prev"],
    next: json["next"],
  );

  Map<String, dynamic> toJson() => {
    "first": first,
    "last": last,
    "prev": prev,
    "next": next,
  };
}

class Product {
  int id;
  String name;
  String slug;
  String description;
  ShortDescription shortDescription;
  double price;
  double comparePrice;
  int discountPercentage;
  dynamic stockQuantity;
  StockStatus stockStatus;
  bool isFeatured;
  bool isActive;
  List<Image> images;
  Category category;
  Reviews reviews;
  DateTime createdAt;
  DateTime updatedAt;

  Product({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.shortDescription,
    required this.price,
    required this.comparePrice,
    required this.discountPercentage,
    required this.stockQuantity,
    required this.stockStatus,
    required this.isFeatured,
    required this.isActive,
    required this.images,
    required this.category,
    required this.reviews,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
    description: json["description"],
    shortDescription: shortDescriptionValues.map[json["short_description"]]!,
    price: json["price"]?.toDouble(),
    comparePrice: json["compare_price"]?.toDouble(),
    discountPercentage: json["discount_percentage"],
    stockQuantity: json["stock_quantity"],
    stockStatus: stockStatusValues.map[json["stock_status"]]!,
    isFeatured: json["is_featured"],
    isActive: json["is_active"],
    images: List<Image>.from(json["images"].map((x) => Image.fromJson(x))),
    category: Category.fromJson(json["category"]),
    reviews: Reviews.fromJson(json["reviews"]),
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
    "description": description,
    "short_description": shortDescriptionValues.reverse[shortDescription],
    "price": price,
    "compare_price": comparePrice,
    "discount_percentage": discountPercentage,
    "stock_quantity": stockQuantity,
    "stock_status": stockStatusValues.reverse[stockStatus],
    "is_featured": isFeatured,
    "is_active": isActive,
    "images": List<dynamic>.from(images.map((x) => x.toJson())),
    "category": category.toJson(),
    "reviews": reviews.toJson(),
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
  };
}

class Category {
  int id;
  String name;
  String slug;

  Category({
    required this.id,
    required this.name,
    required this.slug,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["id"],
    name: json["name"],
    slug: json["slug"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "slug": slug,
  };
}

class Image {
  String id;
  String url;
  String alt;
  bool isPrimary;

  Image({
    required this.id,
    required this.url,
    required this.alt,
    required this.isPrimary,
  });

  factory Image.fromJson(Map<String, dynamic> json) => Image(
    id: json["id"],
    url: json["url"],
    alt: json["alt"],
    isPrimary: json["is_primary"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "url": url,
    "alt": alt,
    "is_primary": isPrimary,
  };
}

class Reviews {
  int averageRating;
  int reviewCount;

  Reviews({
    required this.averageRating,
    required this.reviewCount,
  });

  factory Reviews.fromJson(Map<String, dynamic> json) => Reviews(
    averageRating: json["average_rating"],
    reviewCount: json["review_count"],
  );

  Map<String, dynamic> toJson() => {
    "average_rating": averageRating,
    "review_count": reviewCount,
  };
}

enum ShortDescription {
  CLASSIC_ITALIAN_PIZZA,
  EMPTY,
  MIXED_FRUIT_SMOOTHIE_WITH_YOGURT
}

final shortDescriptionValues = EnumValues({
  "Classic Italian pizza": ShortDescription.CLASSIC_ITALIAN_PIZZA,
  "": ShortDescription.EMPTY,
  "Mixed fruit smoothie with yogurt": ShortDescription.MIXED_FRUIT_SMOOTHIE_WITH_YOGURT
});

enum StockStatus {
  INSTOCK
}

final stockStatusValues = EnumValues({
  "instock": StockStatus.INSTOCK
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
