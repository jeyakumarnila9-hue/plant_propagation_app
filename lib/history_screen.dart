import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'database_helper.dart';

class HistoryScreen extends StatefulWidget {
  final String language;
  const HistoryScreen({super.key, required this.language});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Map<String, dynamic>> _parsedLogs = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHistoryLogs();
  }

  Future<void> _loadHistoryLogs() async {
    setState(() => _isLoading = true);
    List<String> data = await AppStorage.getHistory();
    List<Map<String, dynamic>> tempParsed = [];

    for (String logString in data) {
      String actionType = 'View';
      String displayName = logString;
      DateTime time = DateTime.now();

      try {
        if (logString.trim().startsWith('{') && logString.trim().endsWith('}')) {
          Map<String, dynamic> jsonMap = jsonDecode(logString);
          actionType = jsonMap['actionType'] ?? 'View';
          displayName = jsonMap['details'] ?? '';
          if (jsonMap['timestamp'] != null) {
            time = DateTime.parse(jsonMap['timestamp']);
          }
        } else {
          if (logString.toLowerCase().contains('searched') || logString.contains('தேடப்பட்டது')) {
            actionType = 'Search';
          } else if (logString.toLowerCase().contains('propagation') || logString.contains('இனப்பெருக்கம்')) {
            actionType = 'Propagation';
          }
          displayName = logString;
        }
      } catch (e) {
        displayName = logString;
      }

      tempParsed.add({
        'actionType': actionType,
        'displayName': displayName,
        'timestamp': time,
      });
    }

    setState(() {
      _parsedLogs = tempParsed;
      _isLoading = false;
    });
  }

  String _getRelativeTime(DateTime dateTime, bool isTa) {
    final duration = DateTime.now().difference(dateTime);

    if (duration.inSeconds < 60) {
      return isTa ? 'இப்பொழுது' : 'Just now';
    } else if (duration.inMinutes < 60) {
      return isTa ? '${duration.inMinutes} நிமிடம் முன்' : '${duration.inMinutes}m ago';
    } else if (duration.inHours < 24) {
      return isTa ? '${duration.inHours} மணி நேரம் முன்' : '${duration.inHours}h ago';
    } else if (duration.inDays == 1) {
      return isTa ? 'நேற்று' : 'Yesterday';
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }

  String _getSubTitleText(String type, bool isTa) {
    switch (type) {
      case 'Search':
        return isTa ? "தேடல் வரலாறு" : "Search history entry";
      case 'Propagation':
        return isTa ? "இனப்பெருக்க முறை பார்க்கப்பட்டது" : "Propagation method reviewed";
      case 'View':
      default:
        return isTa ? "தாவரம் பார்க்கப்பட்டது" : "Botanical entry reviewed";
    }
  }

  IconData _getIcon(String type) {
    switch (type) {
      case 'Search': return Icons.search_rounded;
      case 'Propagation': return Icons.account_tree_rounded;
      default: return Icons.eco_rounded;
    }
  }

  Color _getColor(String type, bool isDarkMode) {
    switch (type) {
      case 'Search': return Colors.blueAccent;
      case 'Propagation': return Colors.orangeAccent;
      default: return isDarkMode ? const Color(0xFF81C784) : const Color(0xFF0A3319);
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isTa = widget.language == 'ta';
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.grey[50],
      appBar: AppBar(
        title: Text(isTa ? "கற்றல் வரலாறு" : "Learning Journey History", style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0A3319),
        foregroundColor: Colors.white,
        actions: [
          if (_parsedLogs.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear_all_rounded, size: 28),
              onPressed: () async {
                await AppStorage.clearHistory();
                _loadHistoryLogs();
              },
            )
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF0A3319)))
          : _parsedLogs.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.history_toggle_off_rounded, size: 64, color: isDarkMode ? Colors.grey[700] : Colors.grey[300]),
            const SizedBox(height: 12),
            Text(isTa ? "வரலாறு காலியாக உள்ளது" : "No recent activity logged yet.", style: TextStyle(color: isDarkMode ? Colors.grey[400] : Colors.grey[600])),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        itemCount: _parsedLogs.length,
        itemBuilder: (context, index) {
          final log = _parsedLogs[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 5),
            color: isDarkMode ? const Color(0xFF1E2622) : Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: _getColor(log['actionType'], isDarkMode).withOpacity(0.08),
                child: Icon(_getIcon(log['actionType']), color: _getColor(log['actionType'], isDarkMode)),
              ),
              title: Text(log['displayName'], style: TextStyle(fontWeight: FontWeight.w600, color: isDarkMode ? Colors.white : Colors.black87)),
              subtitle: Text(_getSubTitleText(log['actionType'], isTa), style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey[600])),
              trailing: Text(_getRelativeTime(log['timestamp'], isTa), style: const TextStyle(fontSize: 11)),
            ),
          );
        },
      ),
    );
  }
}