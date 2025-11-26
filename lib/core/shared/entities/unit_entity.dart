import 'package:snapcalls_app/core/core.dart';
import 'package:equatable/equatable.dart';

class UnitEntity extends Equatable {

  const UnitEntity({
    this.page,
    this.productTypeId,
    this.categoryId,
    this.success,
    this.message,
    this.data,
  });
  final num? page;
  final num? productTypeId;
  final num? categoryId;
  final bool? success;
  final String? message;
  final UnitDataEntity? data;

  @override
  List<Object?> get props => [productTypeId, categoryId, page, success, message, data,];
}

class UnitDataEntity extends Equatable {

  const UnitDataEntity({
    this.unitDetails,
  });
  final List<UnitDetailsEntity>? unitDetails;

  @override
  List<Object?> get props => [unitDetails];
}

class UnitDetailsEntity extends Equatable {

  const UnitDetailsEntity({
    this.id,
    this.name,
    this.productTypeId,
    this.ownershipTypeId,
    this.price,
    this.area,
    this.regionId,
    this.location,
    this.phone,
    this.status,
    this.videoUrl,
    this.ownerId,
    this.categoryId,
    this.description,
    this.reviewsAvgRating,
    this.isFavorite,
    this.isDistinct,
    this.images,
    this.owner,
    this.reviews,
    this.category,
    this.createdAt,
    this.updatedAt,
  });
  final num? id;
  final String? name;
  final num? productTypeId;
  final num? ownershipTypeId;
  final String? price;
  final num? area;
  final num? regionId;
  final LocationEntity? location;
  final String? phone;
  final num? status;
  final String? videoUrl;
  final num? ownerId;
  final num? categoryId;
  final String? description;
  final String? reviewsAvgRating;
  final bool? isFavorite;
  final num? isDistinct;
  final List<ImageEntity>? images;
  final OwnerEntity? owner;
  final List<ReviewsEntity>? reviews;
  final CategoryEntity? category;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  @override
  List<Object?> get props =>
      [
        id,
        name,
        productTypeId,
        ownershipTypeId,
        price,
        area,
        regionId,
        location,
        phone,
        status,
        videoUrl,
        ownerId,
        categoryId,
        description,
        reviewsAvgRating,
        isFavorite,
        isDistinct,
        images,
        owner,
        reviews,
        category,
        createdAt,
        updatedAt,
      ];

}

class ImageEntity extends Equatable {

  const ImageEntity({
    this.id,
    this.path,
    this.productId,
  });
  final num? id;
  final String? path;
  final num? productId;

  @override
  List<Object?> get props => [id, path, productId,];
}

class LocationEntity extends Equatable {

  const LocationEntity({
    this.lat,
    this.long,
  });
  final String? lat;
  final String? long;

  @override
  List<Object?> get props => [lat, long,];
}

class OwnerEntity extends Equatable {

  const OwnerEntity({
    this.firstName,
    this.lastName,
    this.phone,
    this.id,
  });
  final String? firstName;
  final String? lastName;
  final String? phone;
  final num? id;

  @override
  List<Object?> get props => [firstName, lastName, phone, id,];
}
class CategoryEntity extends Equatable {

  const CategoryEntity({
    this.id,
    this.nameEn,
    this.nameAr,
  });
  final num? id;
  final String? nameEn;
  final String? nameAr;

  @override
  List<Object?> get props => [id, nameEn, nameAr,];
}

