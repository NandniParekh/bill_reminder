import 'dart:convert';
import 'package:flutter/services.dart';

import '../models/category_model.dart';

class CategoryService {

  static Future<List<CategoryModel>> loadCategories() async {

    final data = await rootBundle
        .loadString('assets/data/bill_categories.json');

    final jsonResult = json.decode(data);

    return (jsonResult['categories'] as List)
        .map((e) => CategoryModel.fromJson(e))
        .toList();
  }
}