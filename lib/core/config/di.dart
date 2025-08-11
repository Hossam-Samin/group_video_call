import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_webrtc_guitara/core/services/video_stream_service.dart';
import 'package:task_webrtc_guitara/features/join_video_call_room/presentation/manager/bloc/join_video_call_room_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
 

  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  // sl.registerLazySingleton(() => Dio());
  // sl.registerLazySingleton(() => LoggingInterceptor());
  sl.registerLazySingleton(() => JoinVideoCallRoomBloc(sl()));
 sl.registerLazySingleton(() => StreamVideoService());
}
