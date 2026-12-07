import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

void main() => runApp(const KanhaMusicApp());

class KanhaMusicApp extends StatelessWidget {
  const KanhaMusicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kanha Music',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF090914),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9B5CFF),
          brightness: Brightness.dark,
        ),
      ),
      home: const MusicFeed(),
    );
  }
}

class Song {
  final String title, artist, art, url, mood;
  const Song(this.title, this.artist, this.art, this.url, this.mood);
}

const songs = <Song>[
  Song('Dreams', 'Kanha Music Demo', 'https://images.unsplash.com/photo-1519608487953-e999c86e7455?w=900', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3', 'Chill vibes'),
  Song('Night Drive', 'Kanha Music Demo', 'https://images.unsplash.com/photo-1519608487953-e999c86e7455?w=900', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3', 'Late night'),
  Song('Ocean Lights', 'Kanha Music Demo', 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=900', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3', 'Relax'),
  Song('Golden Hour', 'Kanha Music Demo', 'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?w=900', 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3', 'Feel good'),
];

class MusicFeed extends StatefulWidget {
  const MusicFeed({super.key});
  @override
  State<MusicFeed> createState() => _MusicFeedState();
}

class _MusicFeedState extends State<MusicFeed> {
  final AudioPlayer _player = AudioPlayer();
  final PageController _pages = PageController();
  final Set<int> _liked = {};
  int _index = 0;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _play(0);
  }

  Future<void> _play(int index) async {
    setState(() { _index = index; _loading = true; _error = null; });
    try {
      await _player.setUrl(songs[index].url);
      await _player.play();
    } catch (_) {
      _error = 'Song load nahi hua. Internet connection check karein.';
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _toggle() async {
    if (_player.playing) {
      await _player.pause();
    } else {
      if (_player.audioSource == null) {
        await _play(_index);
      } else {
        await _player.play();
      }
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _pages.dispose();
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pages,
            scrollDirection: Axis.vertical,
            itemCount: songs.length,
            onPageChanged: (i) => _play(i),
            itemBuilder: (context, i) {
              final s = songs[i];
              return Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(s.art, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(color: const Color(0xFF252044))),
                  Container(color: Colors.black.withOpacity(.48)),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter, end: Alignment.bottomCenter,
                        colors: [Colors.black.withOpacity(.2), Colors.transparent, Colors.black.withOpacity(.85)],
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(22, 14, 22, 28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: const [
                            Icon(Icons.graphic_eq, color: Color(0xFFC49BFF), size: 28),
                            SizedBox(width: 8),
                            Text('KANHA MUSIC', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2)),
                            Spacer(),
                            Icon(Icons.search, size: 27),
                          ]),
                          const Spacer(),
                          Text(s.mood.toUpperCase(), style: const TextStyle(color: Color(0xFFD2B8FF), letterSpacing: 3, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 10),
                          Text(s.title, style: const TextStyle(fontSize: 38, fontWeight: FontWeight.w900)),
                          const SizedBox(height: 5),
                          Text(s.artist, style: const TextStyle(fontSize: 16, color: Colors.white70)),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              StreamBuilder<PlayerState>(
                                stream: _player.playerStateStream,
                                builder: (context, snap) {
                                  final playing = snap.data?.playing ?? false;
                                  return GestureDetector(
                                    onTap: _toggle,
                                    child: Container(
                                      width: 62, height: 62,
                                      decoration: const BoxDecoration(color: Color(0xFF9B5CFF), shape: BoxShape.circle),
                                      child: _loading
                                        ? const Padding(padding: EdgeInsets.all(18), child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                                        : Icon(playing ? Icons.pause : Icons.play_arrow, size: 38, color: Colors.white),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(width: 18),
                              const Text('Swipe up for next song', style: TextStyle(color: Colors.white70)),
                              const Spacer(),
                              IconButton(
                                onPressed: () => setState(() => _liked.contains(i) ? _liked.remove(i) : _liked.add(i)),
                                icon: Icon(_liked.contains(i) ? Icons.favorite : Icons.favorite_border,
                                  color: _liked.contains(i) ? Colors.pinkAccent : Colors.white, size: 30),
                              ),
                            ],
                          ),
                          if (_error != null) Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Text(_error!, style: const TextStyle(color: Colors.orangeAccent)),
                          ),
                          const SizedBox(height: 12),
                          Row(children: [
                            const Icon(Icons.keyboard_arrow_up, color: Colors.white70),
                            const Text('Swipe vertically to change music', style: TextStyle(color: Colors.white70, fontSize: 12)),
                          ]),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          Positioned(
            right: 10, top: MediaQuery.of(context).size.height * .43,
            child: Column(children: [
              IconButton(onPressed: () => _pages.previousPage(duration: const Duration(milliseconds: 250), curve: Curves.easeOut), icon: const Icon(Icons.keyboard_arrow_up, size: 34)),
              IconButton(onPressed: () => _pages.nextPage(duration: const Duration(milliseconds: 250), curve: Curves.easeOut), icon: const Icon(Icons.keyboard_arrow_down, size: 34)),
            ]),
          ),
        ],
      ),
    );
  }
}
