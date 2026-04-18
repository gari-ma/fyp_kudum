import 'package:flutter/material.dart';
import 'package:riders_app/utils/extensions.dart';

class ServiceButton extends StatelessWidget {
  final String title;
  final String iconUrl;
  final Color textColor;
  final Null Function() onTap;

  const ServiceButton({
    super.key,
    required this.title,
    required this.iconUrl,
    required this.onTap,
    this.textColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: Column(children: [
        GestureDetector(
          onTap: onTap,
          child: Column(
            children: [
              SizedBox(
                height: context.width * 0.1,
                width: context.width * 0.1,
                child: (Uri.tryParse(iconUrl)?.hasAbsolutePath ?? false) ? Image.network(iconUrl) : Image.asset(iconUrl),
              ),
              Text(
                title,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ]),
    );
  }
}

class OtherServiceButton extends StatelessWidget {
  final String title;
  final String iconUrl;
  final Color textColor;
  final Color backgroundColor;
  final VoidCallback onTap;

  const OtherServiceButton({
    super.key,
    required this.title,
    required this.iconUrl,
    required this.onTap,
    this.textColor = Colors.black,
    this.backgroundColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(10),
            child: iconUrl.isNotEmpty
                ? (Uri.tryParse(iconUrl)?.hasAbsolutePath ?? false)
                    ? Image.network(iconUrl, height: 40, width: 40)
                    : Image.asset(iconUrl, height: 40, width: 40)
                : null,
          ),
          const SizedBox(height: 8), // Space between icon and text
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
