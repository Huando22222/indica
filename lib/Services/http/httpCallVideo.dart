import 'dart:convert';
import 'package:fomes_mobile/Services/http/urlBase.dart';
import 'package:http/http.dart' as http;

String MEETING_APP_URL = urlBase.url_callapi + "/api/meeting";

var client = http.Client();
Future<http.Response?> beginMeeting(
    {required String userId,
    required String hostName,
    required String callForId}) async {
  Map<String, String> requestHeader = {"Content-Type": "application/json"};
  // var response1 = await client.get(Uri.parse('$hostIP'));

  var _body = json
      .encode({'hostId': userId, 'hostName': hostName, 'callforid': callForId});
  var response = await client.post(Uri.parse('$MEETING_APP_URL/start'),
      headers: requestHeader, body: _body);
  if (response.statusCode == 200) {
    return response;
  } else {
    return null;
  }
}

Future<http.Response> joinMeeting(String meetingId) async {
  try {
    var response =
        await http.get(Uri.parse('$MEETING_APP_URL/join?meetingId=$meetingId'));
    if (response.statusCode >= 200 && response.statusCode <= 400) {
      return response;
    }
  } catch (e) {
    // var log = e;
  }

  throw UnsupportedError('Not valid meeting');
}
