import 'package:creaditsea/core/network/AppUrl.dart';
import 'package:creaditsea/core/network/DioClient.dart';
import 'package:creaditsea/features/loanCalculator/domain/services/loan_service.dart';

class LoanServiceImpl implements LoanService {
  final DioClient _dioClient;

  LoanServiceImpl(this._dioClient);

  @override
  Future<Map<String, dynamic>> applyLoan(Map<String, dynamic> data) async {
    try {
      final response = await _dioClient.getPostApiResponse(
        true,
        AppUrl.authEndPoints.applyLoan,
        data,
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> getLoanStatus() async {
    try {
      final response = await _dioClient.getGetApiResponse(
        AppUrl.authEndPoints.getLoanData,
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> acceptOffer(String loanId) async {
    try {
      final response = await _dioClient.getPostApiResponse(
        true,
        AppUrl.authEndPoints.acceptLoan,
        {'loanId': loanId},
      );
      return response.data;
    } catch (e) {
      rethrow;
    }
  }
}
