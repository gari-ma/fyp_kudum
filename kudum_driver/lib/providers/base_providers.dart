import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kudum_driver/api/chat_api.dart';
import 'package:kudum_driver/api/chat_thread_api.dart';
import 'package:kudum_driver/api/impl/remote_review_api.dart';
import 'package:kudum_driver/api/impl/remote_ride_api.dart';
import 'package:kudum_driver/api/impl/remote_user_api.dart';
import 'package:kudum_driver/api/impl/ws_chat_api.dart';
import 'package:kudum_driver/api/review_api.dart';
import 'package:kudum_driver/api/ride_api.dart';
import 'package:kudum_driver/api/user_api.dart';

import '../api/auth_api.dart';
import '../api/impl/remote_auth_api.dart';

final authApiProvider = Provider<AuthApi>((ref) => RemoteAuthApi());
final userApiProvider = Provider<UserApi>((ref) => RemoteUserApi());
final rideApiProvider = Provider<RideApi>((ref) => RemoteRideApi());
// final chatApiProvider = ProviderFamily<ChatApi, String>((ref, channel) => WsChatApi(channel));
final chatThreadApiProvider = Provider<ChatThreadApi>((ref) => RestChatThreadApi());
final reviewApiProvider = Provider<ReviewApi>((ref) => RemoteReviewApi());
