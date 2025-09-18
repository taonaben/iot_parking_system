
import 'package:flutter/material.dart';

class LotDetailScreen extends StatelessWidget {
  final String lotName;
  final Map<String, dynamic> spots;

  LotDetailScreen({required this.lotName, required this.spots});

  @override
  Widget build(BuildContext context) {
    // Convert map to list of entries
    final spotList = spots.entries.toList();

    // Sort: Vacant first, then Reserved, then Occupied, then by spot number
    spotList.sort((a, b) {
      int statusRank(String status) {
        switch (status) {
          case "vacant":
            return 0;
          case "reserved":
            return 1;
          case "occupied":
            return 2;
          default:
            return 3;
        }
      }

      // First compare by status rank
      int cmp = statusRank(a.value).compareTo(statusRank(b.value));
      if (cmp != 0) return cmp;

      // If same status, compare by numeric spot number
      int spotNum(String spotKey) {
        final num = RegExp(r'\d+').firstMatch(spotKey);
        return num != null ? int.parse(num.group(0)!) : 9999;
      }

      return spotNum(a.key).compareTo(spotNum(b.key));
    });

    return Scaffold(
      appBar: AppBar(title: Text(lotName)),
      body: ListView(
        children:
            spotList.map((entry) {
              final spot = entry.key;
              final status = entry.value;
              Color color = Colors.grey;
              if (status == "vacant") color = Colors.green;
              if (status == "occupied") color = Colors.red;
              if (status == "reserved") color = Colors.orange;

              return ListTile(
                leading: Icon(Icons.local_parking, color: color),
                title: Text(spot),
                subtitle: Text(status),
              );
            }).toList(),
      ),
    );
  }
}
