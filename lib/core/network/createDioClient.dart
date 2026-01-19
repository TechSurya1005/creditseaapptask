import 'package:creaditsea/app/config/Environment.dart';
import 'package:creaditsea/core/network/DioClient.dart';
import 'package:creaditsea/core/network/LoggingInterceptor.dart';

Future<DioClient> createDioClient() async {
  final dioClient = await DioClient.create(
    Environment.apiUrl,
    loggingInterceptor: LoggingInterceptor(),
  );

  return dioClient;
}
