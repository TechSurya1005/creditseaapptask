import 'package:creaditsea/app/config/Environment.dart';
import 'package:creaditsea/app/theme/themController.dart';
import 'package:creaditsea/core/network/DioClient.dart';
import 'package:creaditsea/core/network/LoggingInterceptor.dart';
import 'package:creaditsea/features/auth/domain/repository/auth_repository.dart';
import 'package:creaditsea/features/auth/domain/services/auth_service.dart';
import 'package:creaditsea/features/auth/controller/authController.dart';
import 'package:creaditsea/features/loanCalculator/controller/LoanCalulatorController.dart';
import 'package:creaditsea/features/loanCalculator/domain/repository/loan_repository.dart';
import 'package:creaditsea/features/loanCalculator/domain/repository/loan_repository_impl.dart';
import 'package:creaditsea/features/loanCalculator/domain/services/loan_service.dart';
import 'package:creaditsea/features/loanCalculator/domain/services/loan_service_impl.dart';
import 'package:creaditsea/features/profile/controller/profile_controller.dart';
import 'package:creaditsea/features/profile/domain/repository/profile_repository.dart';
import 'package:creaditsea/features/profile/domain/repository/profile_repository_impl.dart';
import 'package:creaditsea/features/profile/domain/services/profile_service.dart';
import 'package:creaditsea/features/profile/domain/services/profile_service_impl.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> setupLocator() async {
  sl.registerLazySingleton<LoggingInterceptor>(() => LoggingInterceptor());

  final dioClient = await DioClient.create(
    Environment.apiUrl,
    loggingInterceptor: sl<LoggingInterceptor>(),
  );

  sl.registerLazySingleton<DioClient>(() => dioClient);

  sl.registerLazySingleton<ThemeController>(() => ThemeController());

  // Auth (Using Implementation from Domain folder as requested)
  sl.registerLazySingleton<AuthService>(() => AuthServiceImpl(sl()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerFactory<AuthController>(() => AuthController(sl()));

  // Profile
  sl.registerLazySingleton<ProfileService>(() => ProfileServiceImpl(sl()));
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl()),
  );
  sl.registerFactory<ProfileController>(() => ProfileController(sl()));

  // Loan
  sl.registerLazySingleton<LoanService>(() => LoanServiceImpl(sl()));
  sl.registerLazySingleton<LoanRepository>(() => LoanRepositoryImpl(sl()));

  sl.registerLazySingleton<LoanCalculatorController>(
    () => LoanCalculatorController(sl()),
  );
}
