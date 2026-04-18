import 'package:dio/dio.dart';
import 'package:kudum_driver/consts.dart';

final dio = Dio(
  BaseOptions(
    baseUrl: kMainApiBaseUrl,
  ),
);
