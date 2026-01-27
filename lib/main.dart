import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // We'll keep using this for nice fonts
import 'package:chat_ui_lab/screens/chat_screens.dart';

const Color darkBackgroundColor = Color(0xFF202123); // Main background
const Color appBarColor = Color(0xFF343541); // Slightly lighter for surfaces
const Color userBubbleColor = Color(0xFF343541); // User message bubble color
const Color aiBubbleColor = Color(0xFF444654); // AI message bubble color
const Color textColor = Color(0xFFECECEC); // Main text color

void main() {
  runApp(const ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AMC Casuncad - Gemini AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // --- Applying the Dark Theme ---
        brightness: Brightness.dark,
        scaffoldBackgroundColor: darkBackgroundColor,
        primaryColor: appBarColor,
        // Use this for app bar and other elements

        appBarTheme: AppBarTheme(
          backgroundColor: appBarColor,
          elevation: 1,
          titleTextStyle: GoogleFonts.inter( // A clean, modern font
            color: textColor,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
          iconTheme: const IconThemeData(color: textColor),
        ),

        // --- Define a text theme that works well on a dark background ---
        textTheme: GoogleFonts.interTextTheme(Theme
            .of(context)
            .textTheme).apply(
          bodyColor: textColor,
          displayColor: textColor,
        ),

        colorScheme: const ColorScheme.dark(
          primary: userBubbleColor,
          secondary: aiBubbleColor,
          background: darkBackgroundColor,
          surface: appBarColor,
          onPrimary: textColor,
          onSecondary: textColor,
          onBackground: textColor,
          onSurface: textColor,
        ),
      ),
      home: const ChatScreen(),
    );
  }
}
