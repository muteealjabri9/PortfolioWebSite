import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/portfolio_data.dart';

class PortfolioRepository {
  static const String _dataPath = 'assets/data.json';

  Future<PortfolioData> loadPortfolio() async {
    final jsonString = await rootBundle.loadString(_dataPath);
    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    return PortfolioData.fromJson(json);
  }
}
