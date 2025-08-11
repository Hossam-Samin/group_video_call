
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:stream_video/stream_video.dart';
import 'package:task_webrtc_guitara/core/services/video_stream_service.dart';
part 'join_video_call_room_event.dart';
part 'join_video_call_room_state.dart';

class JoinVideoCallRoomBloc extends Bloc<JoinVideoCallRoomEvent, JoinVideoCallRoomState> {
  final StreamVideoService streamVideoService;
  JoinVideoCallRoomBloc(this.streamVideoService) : super(JoinVideoCallRoomInitial()) {
  on<JoinRoomRequested>(_onJoinRoomRequested);
  on<LeaveRoomRequested>(_onLeaveRoomRequested);
  }

  Future<void> _onJoinRoomRequested(
    JoinRoomRequested event,
    Emitter<JoinVideoCallRoomState> emit,
  ) async {
    emit(JoinVideoCallRoomLoading());

    try {
          await StreamVideoService.init();
      emit(JoinVideoCallRoomJoined(streamVideoService.call));
    } catch (e) {
      log('Occur Error: ${e.toString()}');
      emit(JoinVideoCallRoomError(e.toString()));
      
    }
  }

  Future<void> _onLeaveRoomRequested(
    LeaveRoomRequested event,
    Emitter<JoinVideoCallRoomState> emit,
  ) async {
    emit(JoinVideoCallRoomLoading());

    try {
      await streamVideoService.dispose();
      emit(JoinVideoCallRoomLeft());
    } catch (e) {
      emit(JoinVideoCallRoomError(e.toString()));
    }
  }
}
