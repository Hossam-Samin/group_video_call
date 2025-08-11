import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_webrtc_guitara/core/config/di.dart';
import 'package:task_webrtc_guitara/features/join_video_call_room/presentation/manager/bloc/join_video_call_room_bloc.dart';

class JoinVideoCallScreen extends StatelessWidget {
  // final String roomId;

  const JoinVideoCallScreen({super.key,});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<JoinVideoCallRoomBloc>(),
      child: BlocBuilder<JoinVideoCallRoomBloc, JoinVideoCallRoomState>(
        builder: (context, state) {
          if (state is JoinVideoCallRoomInitial) {
            return Center(
              child: ElevatedButton(
                onPressed: () {
                  context.read<JoinVideoCallRoomBloc>().add(
                    JoinRoomRequested('user123'),
                  );
                },
                child: const Text('Join Call'),
              ),
            );
          } else if (state is JoinVideoCallRoomLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is JoinVideoCallRoomJoined) {
            return Scaffold(
              backgroundColor: Colors.white,
              body: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: Text('You are in the call: ${'user123'}'),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      context.read<JoinVideoCallRoomBloc>().add(
                        LeaveRoomRequested(state.call),
                      );
                    },
                    child: const Text('Leave Call'),
                  ),
                ],
              ),
            );
          } else if (state is JoinVideoCallRoomError) {
            return Center(child: Text('Error: ${state.message}'));
          } else if (state is JoinVideoCallRoomLeft) {
            return const Center(child: Text('You left the call.'));
          }
          return const SizedBox();
        },
      ),
    );
  }
}
