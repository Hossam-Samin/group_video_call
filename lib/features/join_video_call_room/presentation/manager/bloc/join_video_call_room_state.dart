part of 'join_video_call_room_bloc.dart';

@immutable
sealed class JoinVideoCallRoomState {}

final class JoinVideoCallRoomInitial extends JoinVideoCallRoomState {}

final class JoinVideoCallRoomLoading extends JoinVideoCallRoomState {}

final class JoinVideoCallRoomJoined extends JoinVideoCallRoomState {
  final Call call;
  JoinVideoCallRoomJoined(this.call);
}

final class JoinVideoCallRoomLeft extends JoinVideoCallRoomState {}

final class JoinVideoCallRoomError extends JoinVideoCallRoomState {
  final String message;
  JoinVideoCallRoomError(this.message);
}

