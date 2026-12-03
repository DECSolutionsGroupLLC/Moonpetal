import 'package:flutter/material.dart';

/// The brand mark supplied with the app, bundled as an image asset.
const String moonpetalLogoAsset = 'assets/images/Logo.png';

/// The logo on any surface that needs branding, sized to fit a phone column.
///
/// Uses [Image.asset] so the same PNG is bundled once and shared by the UI,
/// the About screen, and the opening animation's fallback.
class MoonpetalLogo extends StatelessWidget {
  const MoonpetalLogo({super.key, this.size = 72});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Moonpetal logo',
      child: Image.asset(
        moonpetalLogoAsset,
        width: size,
        height: size,
        fit: BoxFit.contain,
      ),
    );
  }
}
