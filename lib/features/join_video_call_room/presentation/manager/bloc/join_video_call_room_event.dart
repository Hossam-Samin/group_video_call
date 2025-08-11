part of 'join_video_call_room_bloc.dart';

@immutable
sealed class JoinVideoCallRoomEvent {}


class JoinRoomRequested extends JoinVideoCallRoomEvent {
  final String roomId;

  JoinRoomRequested(this.roomId);
}

class LeaveRoomRequested extends JoinVideoCallRoomEvent {
  final Call call;

  LeaveRoomRequested(this.call);
}
