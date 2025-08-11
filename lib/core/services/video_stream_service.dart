import 'package:stream_video_flutter/stream_video_flutter.dart';
import 'package:task_webrtc_guitara/core/const/constant.dart';
import 'package:task_webrtc_guitara/core/network/end_points.dart';

class StreamVideoService {
  static StreamVideo? _client;
  static Call? _call;

  /// Initialize the SDK and join the predefined room
  static Future<void> init() async {

    // Create a random user ID (no login)
    final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';

    // ✅ Create the Stream Video client
    _client = StreamVideo(
      EndPoints.videoCallApiKey,
      user: User.regular(
        userId: userId,
        name: 'user123',
      ),
      // If your app uses tokenless auth, pass null or test token
      userToken: null,
    );
    
    _call = _client!.makeCall(
      callType: StreamCallType.defaultType(),
      id: AppConstants.channelName,
    );

    await _call!.join();
  }

  /// Get the current call
   Call get call{
    if (_call == null) {
      throw Exception('StreamVideoService not initialized');
    }
    return _call!;
  }

  /// Dispose resources when leaving
   Future<void> dispose() async {
    await _call?.leave();
    await _client?.dispose();
    _call = null;
    _client = null;
  }
}
