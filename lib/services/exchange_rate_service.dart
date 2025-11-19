import 'dart:convert';
import 'package:http/http.dart' as http;

class ExchangeRateService {
  static const String baseUrl = 'https://api.exchangerate-api.com/v4/latest';
  
  static Future<Map<String, double>> getExchangeRates(String baseCurrency) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/$baseCurrency'));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final rates = data['rates'] as Map<String, dynamic>;
        return rates.map((key, value) => MapEntry(key, (value as num).toDouble()));
      }
      return {};
    } catch (e) {
      return {};
    }
  }
  
  static Future<double> convertCurrency(
    double amount,
    String from,
    String to,
  ) async {
    if (from == to) return amount;
    
    final rates = await getExchangeRates(from);
    if (rates.containsKey(to)) {
      return amount * rates[to]!;
    }
    return amount;
  }
}
