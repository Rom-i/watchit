import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'ids.dart';

class VideosScreen extends StatelessWidget {
  const VideosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        actions: const [
          Icon(Icons.search),
          Padding(
            padding: const EdgeInsets.only(right:10,left: 10),
            child: Icon(Icons.notifications),
          )
        ],
        title: const Text("Watch IT",
        style: TextStyle(
          color: Colors.deepPurple,
          fontWeight: FontWeight.bold,
          fontSize: 25,
        ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: ids.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                YoutubePlayer(
                  controller: YoutubePlayerController(
                    initialVideoId: ids[index]['id'],
                    flags: const YoutubePlayerFlags(
                      autoPlay: false,
                      mute: false,
                    ),
                    )
                  ),
                  Text(ids[index]['title'],
                  style: const TextStyle(
                    color: Colors.deepPurple,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  )
                  )
              ],
            ),
          );
        },
      ),
    );
  }
}