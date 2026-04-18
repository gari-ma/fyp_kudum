import 'package:dio/dio.dart';
import 'package:riders_app/consts.dart';

final dio = Dio(
  BaseOptions(
    baseUrl: kMainApiBaseUrl,
  ),
);
