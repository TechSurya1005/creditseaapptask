abstract class LoanService {
  Future<Map<String, dynamic>> applyLoan(Map<String, dynamic> data);
  Future<Map<String, dynamic>> getLoanStatus();
  Future<Map<String, dynamic>> acceptOffer(String loanId);
}
