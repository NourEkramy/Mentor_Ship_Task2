import 'package:dio/dio.dart';

class ApiService {
  final Dio dio= Dio(

      BaseOptions(
          baseUrl: "https://api.escuelajs.co/api/v1/",
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
      )

  );
}