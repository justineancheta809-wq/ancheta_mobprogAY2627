import 'package:flutter/material.dart';

const String APP_NAME = 'Kwentuhan';

const Color FB_PRIMARY = Color(0xFF6A33E8);
const Color FB_SECONDARY = Color(0xFF4C1FBF);
const Color FB_DARK_PRIMARY = Color(0xFF1E0F52);
const Color FB_LIGHT_PRIMARY = Color(0xFFF3EEFF);
const Color FB_TEXT_COLOR_WHITE = Color(0xFFFEFEFE);

// Picks the right image source: link (http) -> network, otherwise -> assets folder.
ImageProvider imageProviderOf(String url) {
  if (url.startsWith('http')) {
    return NetworkImage(url);
  }
  return AssetImage(url);
}
