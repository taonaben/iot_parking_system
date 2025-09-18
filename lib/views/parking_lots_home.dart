import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:iot_parking_demo/components/spot_card.dart';
import 'package:iot_parking_demo/utils/colors.dart';

class ParkingLotsHome extends StatefulWidget {
  const ParkingLotsHome({super.key});

  @override
  State<ParkingLotsHome> createState() => _ParkingLotsHomeState();
}

class _ParkingLotsHomeState extends State<ParkingLotsHome> {
  @override
  Widget build(BuildContext context) {
    final DatabaseReference dbRef = FirebaseDatabase.instance.ref();

    String? selectedLot; // which lot is chosen
    Map<String, dynamic> lots = {};

    Map<String, bool> filters = {
      "vacant": false,
      "occupied": false,
      "reserved": false,
    };

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("Smart Parking"),
        backgroundColor: AppColors.background,
      ),
      body: StreamBuilder(
        stream: dbRef.onValue,
        builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
          if (snapshot.hasData && snapshot.data!.snapshot.value != null) {
            lots = Map<String, dynamic>.from(
              snapshot.data!.snapshot.value as Map,
            );

            // if no lot is selected yet, pick the first one
            selectedLot ??= lots.keys.first;

            final rawSpots = lots[selectedLot];

            // Safe cast: if it's not a Map, use empty
            final spots =
                (rawSpots is Map)
                    ? Map<String, dynamic>.from(rawSpots)
                    : <String, dynamic>{};

            final availableCount =
                spots.values.where((s) => s == "vacant").length;

            final occupiedCount =
                spots.values.where((s) => s == "occupied").length;

            final reservedCount =
                spots.values.where((s) => s == "reserved").length;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text("Where do you want to park?"),
                  const Gap(8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.secondary),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: DropdownButton<String>(
                      value: selectedLot,
                      isExpanded: true,
                      borderRadius: BorderRadius.circular(8),
                      elevation: 16,
                      underline: SizedBox(),
                      icon: const Icon(CupertinoIcons.chevron_down),
                      hint: Text("Look for a Parking Lot"),
                      onChanged: (newValue) {
                        setState(() {
                          selectedLot = newValue;
                        });
                      },
                      items:
                          lots.keys.map<DropdownMenuItem<String>>((lotName) {
                            return DropdownMenuItem<String>(
                              value: lotName,
                              child: Text(lotName),
                            );
                          }).toList(),
                    ),
                  ),

                  const Gap(16),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildFilterButton(
                          "$availableCount Available",
                          color: AppColors.availableSpot,
                          onTap: () {
                            setState(() {
                              // Toggle only this filter, clear others
                              filters.updateAll((key, value) => false);
                              filters["vacant"] = !filters["vacant"]!;
                            });
                          },
                          isActive: filters["vacant"]!,
                        ),
                        buildFilterButton(
                          "$occupiedCount Occupied",
                          color: AppColors.occupiedSpot,
                          onTap: () {
                            setState(() {
                              filters.updateAll((key, value) => false);
                              filters["occupied"] = !filters["occupied"]!;
                            });
                          },
                          isActive: filters["occupied"]!,
                        ),
                        buildFilterButton(
                          "$reservedCount Reserved",
                          color: AppColors.reservedSpot,
                          onTap: () {
                            setState(() {
                              filters.updateAll((key, value) => false);
                              filters["reserved"] = !filters["reserved"]!;
                            });
                          },
                          isActive: filters["reserved"]!,
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: ListView(
                      children:
                          spots.keys.map((spot) {
                            final status = spots[spot];

                            return SpotCard(spot: spot, status: status);
                          }).toList(),
                    ),
                  ),
                ],
              ),
            );
          }

          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget buildFilterButton(
    String text, {
    required Color color,
    required VoidCallback onTap,
    bool isActive = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: .3),
          borderRadius: BorderRadius.circular(8),
          border: isActive ? Border.all(color: color, width: 1.5) : null,
        ),
        child: Text(text, style: TextStyle(color: color)),
      ),
    );
  }
}
