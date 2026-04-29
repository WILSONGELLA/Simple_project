import 'package:flutter/material.dart';

class MessagePage extends StatefulWidget {
  const MessagePage({super.key});

  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  final List<Map<String, dynamic>> _conversations = [
    {
      'name': 'ENGINEER',
      'msg': 'Good Mornig! Lets have a meeting tomorrow mornig at 10:00am. Thank you!',
      'time': '2m',
      'unread': 2,
      'online': true,
      'color': const Color(0xFFE7242A),
      'image': 'assets/Picture2.jpg', // engineer with hard hat
    },
    {
      'name': 'WILSON',
      'msg': 'Duwa ta Valo unya!',
      'time': '15m',
      'unread': 0,
      'online': true,
      'color': const Color(0xFF1877F2),
      'image': 'assets/Picture3.jpg',
    },
    {
      'name': 'ELECTRICAL ENG.',
      'msg': 'Welcome!',
      'time': '1h',
      'unread': 5,
      'online': false,
      'color': const Color(0xFF42B883),
      'image': 'assets/Picture4.jpg',
    },
    {
      'name': 'KUYA',
      'msg': 'Tara SAM-G',
      'time': 'Yesterday',
      'unread': 0,
      'online': true,
      'color': const Color(0xFF9C27B0),
      'image': 'assets/Picture6.jpg',
    },
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900))
      ..forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Animation<double> _fade(int i) {
    final s = (i * 3.0).clamp(0.0, 0.7);
    return Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: _ctrl,
        curve: Interval(s, (s + 0.4).clamp(0.0, 1.0),
            curve: Curves.easeOut)));
  }

  Animation<Offset> _slide(int i) {
    final s = (i * 1.0).clamp(0.0, 0.7);
    return Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
        .animate(CurvedAnimation(
            parent: _ctrl,
            curve: Interval(s, (s + 0.4).clamp(0.0, 1.0),
                curve: Curves.easeOut)));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search bar
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
          child: TextField(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Search Messenger',
              hintStyle: const TextStyle(color: Colors.white38),
              prefixIcon:
                  const Icon(Icons.search, color: Colors.white38),
              filled: true,
              fillColor: const Color(0xFF3A3B3C),
              contentPadding: EdgeInsets.zero,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),

        // Active Now
        SizedBox(
          height: 88,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: const [
              _ActiveNow(name: 'ENGINEER', image: 'assets/Picture2.jpg'),
              _ActiveNow(name: 'WILSON',   image: 'assets/Picture3.jpg'),
              _ActiveNow(name: 'CUARES',   image: 'assets/Picture1.jpg'),
            ],
          ),
        ),

        const Padding(
          padding: EdgeInsets.fromLTRB(16, 4, 16, 4),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('Messages',
                style: TextStyle(
                    color: Colors.white54,
                    fontSize: 13,
                    fontWeight: FontWeight.bold)),
          ),
        ),

        // Conversation list
        Expanded(
          child: ListView.builder(
            itemCount: _conversations.length,
            itemBuilder: (context, i) {
              final c = _conversations[i];
              final unread = c['unread'] as int;
              return SlideTransition(
                position: _slide(i),
                child: FadeTransition(
                  opacity: _fade(i),
                  child: ListTile(
                    leading: Stack(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: c['color'] as Color,
                          backgroundImage: c['image'] != null
                              ? AssetImage(c['image'] as String)
                              : null,
                          // Fallback initial if image fails
                          child: c['image'] == null
                              ? Text(
                                  (c['name'] as String).substring(0, 1),
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18),
                                )
                              : null,
                        ),
                        if (c['online'] == true)
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              width: 14,
                              height: 14,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: const Color(0xFF18191A),
                                    width: 2),
                              ),
                            ),
                          ),
                      ],
                    ),
                    title: Text(
                      c['name'] as String,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: unread > 0
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                    subtitle: Text(
                      c['msg'] as String,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: unread > 0
                            ? Colors.white70
                            : Colors.white38,
                        fontWeight: unread > 0
                            ? FontWeight.w600
                            : FontWeight.normal,
                        fontSize: 13,
                      ),
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(c['time'] as String,
                            style: TextStyle(
                              color: unread > 0
                                  ? const Color(0xFF1877F2)
                                  : Colors.white38,
                              fontSize: 11,
                            )),
                        if (unread > 0) ...[
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.all(5),
                            decoration: const BoxDecoration(
                              color: Color(0xFF1877F2),
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '$unread',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// Active Now bubble — now uses real asset images
class _ActiveNow extends StatelessWidget {
  final String name;
  final String image;
  const _ActiveNow({required this.name, required this.image});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundImage: AssetImage(image),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: const Color(0xFF18191A), width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(name,
              style: const TextStyle(
                  color: Colors.white70, fontSize: 11)),
        ],
      ),
    );
  }
}
