import 'package:flutter/material.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;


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
    final s = (i * 0.12).clamp(0.0, 0.7);
    return Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
        parent: _ctrl,
        curve:
            Interval(s, (s + 0.4).clamp(0.0, 1.0), curve: Curves.easeOut)));
  }

  Animation<Offset> _slide(int i) {
    final s = (i * 0.12).clamp(0.0, 0.7);
    return Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero)
        .animate(CurvedAnimation(
            parent: _ctrl,
            curve: Interval(s, (s + 0.4).clamp(0.0, 1.0),
                curve: Curves.easeOut)));
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
      
        // Daily activities
        FadeTransition(
          opacity: _fade(1),
          child: SlideTransition(
              position: _slide(6), child: const DailyActivitiesCard()),
        ),
     
      ],
    );
  }
}

// DAILY ACTIVITIES CARD
class DailyActivitiesCard extends StatefulWidget {
  const DailyActivitiesCard({super.key});

  @override
  State<DailyActivitiesCard> createState() => _DailyActivitiesCardState();
}

class _DailyActivitiesCardState extends State<DailyActivitiesCard> {
  final List<Map<String, dynamic>> _activities = [
    {
      'title': 'Morning Exercise',
      'time': '6:00 AM',
      'icon': Icons.fitness_center_rounded,
      'done': true,
      'color': const Color(0xFF4CAF50),
    },
    {
      'title': 'School',
      'time': '8:00 AM-2:30 PM',
      'icon': Icons.school_rounded,
      'done': false,
      'color': const Color(0xFF1877F2),
    }, 
    {
      'title': 'Lunch Break',
      'time': '12:00 PM',
      'icon': Icons.restaurant_rounded,
      'done': true,
      'color': const Color(0xFFE7242A),
    },
    {
      'title': 'GYM',
      'time': '3:00 PM - 6:00 PM',
      'icon': Icons.fitness_center_rounded,
      'done': false,
      'color': const Color(0xFF9C27B0),
    },
     {
      'title': 'Review',
      'time': '4:00 AM',
      'icon': Icons.assignment_rounded,
      'done': false,
      'color': const Color(0xFFFF9800),
    },
      
    {
      'title': 'Code',
      'time': '5:00 AM',
      'icon': Icons.code_rounded,
      'done': false,
      'color': const Color(0xFF9C27B0),
    },
     {
      'title': 'Work',
      'time': '3:00 PM - 10:00 PM',
      'icon': Icons.work_history_rounded,
      'done': false,
      'color': const Color(0xFF9C27B0),
    },
   
  ];

  @override
  Widget build(BuildContext context) {
    final done = _activities.where((a) => a['done'] == true).length;
    final total = _activities.length;

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 6, 12, 6),
      decoration: BoxDecoration(
        color: const Color(0xFF242526),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Daily Activities',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
                Text('$done/$total done',
                    style: const TextStyle(
                        color: Colors.white54, fontSize: 13)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: done / total,
                backgroundColor: Colors.white12,
                color: const Color(0xFF1877F2),
                minHeight: 6,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ...List.generate(_activities.length, (i) {
            final a = _activities[i];
            return CheckboxListTile(
              dense: true,
              value: a['done'] as bool,
              onChanged: (v) =>
                  setState(() => _activities[i]['done'] = v),
              activeColor: a['color'] as Color,
              checkColor: Colors.white,
              controlAffinity: ListTileControlAffinity.leading,
              title: Row(
                children: [
                  Icon(a['icon'] as IconData,
                      color: a['color'] as Color, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    a['title'] as String,
                    style: TextStyle(
                      color: a['done'] == true
                          ? Colors.white38
                          : Colors.white,
                      decoration: a['done'] == true
                          ? TextDecoration.lineThrough
                          : null,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              subtitle: Text(a['time'] as String,
                  style: const TextStyle(
                      color: Colors.white38, fontSize: 11)),
            );
          }),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

