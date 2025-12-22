import 'package:json_annotation/json_annotation.dart';

part 'get_all_contacts_response_model.g.dart';

@JsonSerializable()
class GetAllContactsResponseModel {
  @JsonKey(name: 'current_page')
  final int currentPage;

  final List<ContactModel> data;

  @JsonKey(name: 'first_page_url')
  final String firstPageUrl;

  final int? from;

  @JsonKey(name: 'last_page')
  final int lastPage;

  @JsonKey(name: 'last_page_url')
  final String lastPageUrl;

  final List<PaginationLinkModel> links;

  @JsonKey(name: 'next_page_url')
  final String? nextPageUrl;

  final String path;

  @JsonKey(name: 'per_page')
  final int perPage;

  @JsonKey(name: 'prev_page_url')
  final String? prevPageUrl;

  final int? to;

  final int total;

  const GetAllContactsResponseModel({
    required this.currentPage,
    required this.data,
    required this.firstPageUrl,
    this.from,
    required this.lastPage,
    required this.lastPageUrl,
    required this.links,
    this.nextPageUrl,
    required this.path,
    required this.perPage,
    this.prevPageUrl,
    this.to,
    required this.total,
  });

  factory GetAllContactsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllContactsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllContactsResponseModelToJson(this);
}

@JsonSerializable()
class ContactModel {
  final int id;

  @JsonKey(name: 'user_id')
  final int userId;

  @JsonKey(name: 'category_id')
  final int categoryId;

  final String name;
  final String phone;
  final String? email;
  final String? notes;
  final String? avatar;

  @JsonKey(name: 'is_internal')
  final int isInternal;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'updated_at')
  final String updatedAt;

  const ContactModel({
    required this.id,
    required this.userId,
    required this.categoryId,
    required this.name,
    required this.phone,
    this.email,
    this.notes,
    this.avatar,
    required this.isInternal,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ContactModel.fromJson(Map<String, dynamic> json) =>
      _$ContactModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ContactModelToJson(this);
}

@JsonSerializable()
class PaginationLinkModel {
  final String? url;
  final String label;
  final bool active;

  const PaginationLinkModel({
    this.url,
    required this.label,
    required this.active,
  });

  factory PaginationLinkModel.fromJson(Map<String, dynamic> json) =>
      _$PaginationLinkModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PaginationLinkModelToJson(this);
}
