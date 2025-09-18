import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:iot_parking_demo/components/custom_filled_button.dart';
import 'package:iot_parking_demo/utils/colors.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrCodeView extends StatelessWidget {
  final String reservedSpotId;
  const QrCodeView({super.key, required this.reservedSpotId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Your Reservation QR Code")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 48.0,
                  vertical: 24.0,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primary, width: 4),
                  borderRadius: BorderRadius.circular(16),
                ),
                // height: MediaQuery.of(context).size.width * 0.7,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PrettyQrView.data(
                      data:
                          'https://www.instagram.com/reel/CtemPMSgcEQ/?utm_source=ig_web_copy_link',

                      decoration: const PrettyQrDecoration(
                        shape: PrettyQrShape.custom(
                          PrettyQrSquaresSymbol(
                            unifiedFinderPattern: true,
                            density: .7,
                            rounding: 1,
                            color: AppColors.primary,
                          ),
                          // timingPatterns: PrettyQrShape.custom(
                          //   PrettyQrDotsSymbol(
                          //     density: .8,
                          //     unifiedFinderPattern: true,
                          //     color: AppColors.primary,
                          //   ),
                          // ),
                          finderPattern: PrettyQrSmoothSymbol(
                            roundFactor: 1,

                            color: AppColors.primary,
                          ),
                          alignmentPatterns: PrettyQrDotsSymbol(
                            density: .8,
                            unifiedFinderPattern: true,
                            color: AppColors.reservedSpot,
                          ),
                        ),
                      ),
                    ),

                    const Gap(16),
                    Text(
                      reservedSpotId,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const Gap(16),
              Text(
                "Show this QR code at the parking lot entrance to validate your reservation.",
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                textAlign: TextAlign.center,
              ),
              const Gap(24),
              Row(
                children: [
                  Expanded(
                    child: CustomFilledButton(
                      btnLabel: "Save",
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                  const Gap(8),
                  Expanded(
                    child: CustomFilledButton(
                      btnLabel: "Share",
                      onTap: () {
                        // Implement share functionality

                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
