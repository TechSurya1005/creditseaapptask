import 'package:creaditsea/features/loanCalculator/domain/repository/loan_repository.dart';
import 'package:creaditsea/features/loanCalculator/domain/services/loan_service.dart';

class LoanRepositoryImpl implements LoanRepository {
  final LoanService _loanService;

  LoanRepositoryImpl(this._loanService);

  @override
  Future<Map<String, dynamic>> applyLoan(Map<String, dynamic> data) async {
    return await _loanService.applyLoan(data);
  }

  @override
  Future<Map<String, dynamic>> getLoanStatus() async {
    return await _loanService.getLoanStatus();
  }

  @override
  Future<Map<String, dynamic>> acceptOffer(String loanId) async {
    return await _loanService.acceptOffer(loanId);
  }
}
