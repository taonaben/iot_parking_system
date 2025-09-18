import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:iot_parking_demo/components/custom_filled_button.dart';
import 'package:iot_parking_demo/views/qr_code_view.dart';

class SpotCard extends StatelessWidget {
  final String spot;
  final String status;

  const SpotCard({super.key, required this.spot, required this.status});

  @override
  Widget build(BuildContext context) {
    Color color = Colors.grey;
    if (status == "vacant") color = Colors.green;
    if (status == "occupied") color = Colors.red;
    if (status == "reserved") color = Colors.orange;

    return Card(
      child: ListTile(
        onTap: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Text("This spot is $status"),
                actions: [
                  Row(
                    children: [
                      if (status == "vacant")
                        Expanded(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Expanded(
                                child: CustomFilledButton(
                                  btnLabel: "Reserve",
                                  onTap: () {
                                    Navigator.of(context).pop();
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder:
                                            (context) => QrCodeView(
                                              reservedSpotId: spot,
                                            ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              Gap(8),
                            ],
                          ),
                        ),
                      Expanded(
                        child: CustomFilledButton(
                          btnLabel: "OK",
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          );
        },
        leading: Icon(Icons.local_parking, color: color),
        title: Text(spot),
        subtitle: Text(status),
      ),
    );
  }
}
