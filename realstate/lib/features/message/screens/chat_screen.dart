import 'package:flutter/material.dart';
import 'package:realstate/core/consts/app_colors.dart';
import 'package:realstate/core/consts/image_consts.dart';
import 'package:realstate/core/styles/text_styles.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: true,
        title: Row(
          children: [
            const CircleAvatar(
              backgroundImage: AssetImage(ImageConst.onboardingBg),
              radius: 18,
            ),
            const SizedBox(width: 10),
            Text("Sarah", style: AppTextStyles.buttonTextStyle()),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_horiz, color: Colors.grey),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _propertyCard(width),
                const SizedBox(height: 10),
                _userMessage("This place looks beautiful! Is it still available?"),
                _agentMessage(
                  "Hi there! 😊 Yes, it’s still available. It’s a 3-bedroom flat, 60.5m², located on the 2nd floor. Are you looking to buy for yourself or as an investment?",
                ),
                _userMessage(
                  "Mostly for investment, but I might live in it for a while too. The price is €692,000 — is that negotiable?",
                ),
                _agentMessage(
                  "Great plan! The price is slightly negotiable depending on the offer. The unit is fully renovated and in a sought-after area, which helps with both resale and rental.",
                ),
              ],
            ),
          ),
          _chatInputField(),
        ],
      ),
    );
  }

  // Property Card
  Widget _propertyCard(double width) {
    return Align(
      alignment: Alignment.topRight,
      child: IntrinsicWidth( // ✅ makes the width wrap the content naturally
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.primaryBlue,
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min, // ✅ only as tall as needed
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min, // ✅ prevents extra width
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      ImageConst.onboardingBg,
                      height: 100,
                      width: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    fit: FlexFit.loose, // ✅ let it shrink naturally
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Flat / apartment for sale in plaza España, 12",
                          style: AppTextStyles.subtitleStyle().copyWith(
                            color: Colors.black,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          softWrap: true,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "€692,000",
                          style: AppTextStyles.w5s14().copyWith(
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min, // ✅ keeps row compact
                  children: [
                    _iconLabel(Icons.bed, "3 Bedroom"),
                    const SizedBox(width: 8),
                    _iconLabel(Icons.square_foot, "60.5m²"),
                    const SizedBox(width: 8),
                    _iconLabel(Icons.stairs, "2 Floor"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _iconLabel(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: Colors.grey[700]),
        const SizedBox(width: 4),
        Text(label, style: AppTextStyles.w4s14()),
      ],
    );
  }

  Widget _userMessage(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.primaryBlue,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(16),
          ),
        ),
        child: Text(text, style: AppTextStyles.w5s14()),
      ),
    );
  }

  Widget _agentMessage(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(2, 2),
            ),
          ],
        ),
        child: Text(text, style: AppTextStyles.w5s14()),
      ),
    );
  }

  Widget _chatInputField() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                hintText: "Enter message",
                hintStyle: AppTextStyles.hintStyle(),
              ),
            ),
          ),
          const SizedBox(width: 10),
          CircleAvatar(
            backgroundColor: AppColors.primaryBlue,
            radius: 22,
            child: const Icon(Icons.send, color: Colors.black),
          ),
        ],
      ),
    );
  }
}
