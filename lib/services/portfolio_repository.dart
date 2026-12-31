import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/portfolio_data.dart';

class PortfolioRepository {
  PortfolioRepository._();

  static final PortfolioRepository _instance = PortfolioRepository._();
  factory PortfolioRepository() => _instance;

  static const String _dataPath = 'assets/data.json';
  PortfolioData? _cachedData;

  Future<PortfolioData> loadPortfolio({bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedData != null) {
      return _cachedData!;
    }
    final jsonString = await rootBundle.loadString(_dataPath);
    final json = jsonDecode(jsonString) as Map<String, dynamic>;
    _cachedData = PortfolioData.fromJson(json);
    return _cachedData!;
  }
}
