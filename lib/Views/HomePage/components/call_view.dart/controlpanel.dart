import 'package:flutter/material.dart';
import 'package:fomes_mobile/Views/TemplateUI/Template_UI.dart';

class ControlPanel extends StatelessWidget {
  final bool? videoEnable;
  final bool? audioEnable;
  final bool? isConnectionFailed;
  final VoidCallback? onVideoToggle;
  final VoidCallback? onAudioToggle;
  final VoidCallback? onReconnect;
  final VoidCallback? onMettingEnd;
  ControlPanel(
      {this.videoEnable,
      this.audioEnable,
      this.isConnectionFailed,
      this.onVideoToggle,
      this.onAudioToggle,
      this.onReconnect,
      this.onMettingEnd});
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blueGrey[900],
      height: 60,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: buildControls(),
      ),
    );
  }

  List<Widget> buildControls() {
    if (!isConnectionFailed!) {
      return <Widget>[
        // IconButton(
        //     onPressed: onVideoToggle,
        //     icon: Icon(
        //       videoEnable! ? Icons.videocam : Icons.videocam_off,
        //       color: Colors.white,
        //       size: 32.0,
        //     )),
        IconButton(
            onPressed: onAudioToggle,
            icon: Icon(
              audioEnable! ? Icons.mic : Icons.mic_off,
              color: Colors.white,
              size: 32.0,
            )),
        const SizedBox(
          width: 25.0,
        ),
        Container(
          width: 70.0,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), color: Colors.red),
          child: IconButton(
              onPressed: onMettingEnd!,
              icon: const Icon(
                Icons.call_end,
                color: Colors.white,
              )),
        )
      ];
    } else {
      return <Widget>[
        OutlinedButton(
          onPressed: onReconnect!,
          child: textTemplate(title: 'Reconnect'),
        )
      ];
    }
  }
}
