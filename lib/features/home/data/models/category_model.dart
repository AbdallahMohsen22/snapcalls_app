import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/generated/assets.dart';
import 'package:flutter/material.dart';

class CategoryModel {

  const CategoryModel({
    required this.id,
    required this.name,
    required this.image,
  });
  final String id;
  final String name;
  final String image;
}

List<CategoryModel> getCategories(BuildContext context) => [
  CategoryModel(
    id: 'maintenance',
    name: context.tr.maintenance_services,
    image: Assets.imagesMaintenanceServices,
  ),
  CategoryModel(
    id: 'spare_parts',
    name: context.tr.spare_parts,
    image: Assets.imagesSparePartsServices,
  ),
  CategoryModel(
    id: 'emergency_services',
    name: context.tr.emergency_services,
    image: Assets.imagesEmergencyServices,
  ),
  CategoryModel(
    id: 'tires_wheels',
    name: context.tr.tires_wheels,
    image: Assets.imagesTiresAndWheelsServices,
  ),
  CategoryModel(
    id: 'technician_services',
    name: context.tr.technician_services,
    image: Assets.imagesTechnicianServices,
  ),
  CategoryModel(
    id: 'on_site_service',
    name: context.tr.on_site_service,
    image: Assets.imagesOnSiteServices,
  ),
];
