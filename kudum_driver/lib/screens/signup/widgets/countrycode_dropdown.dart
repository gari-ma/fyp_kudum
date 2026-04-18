import 'package:flutter/material.dart';

class CountryCodeDropdown extends StatefulWidget {
  final TextEditingController phoneController;
  String get getValue => selectedCode;
  String selectedCode = '+977';

  CountryCodeDropdown({required this.phoneController, super.key});

  @override
  _CountryCodeDropdownState createState() => _CountryCodeDropdownState();
}

class _CountryCodeDropdownState extends State<CountryCodeDropdown> {
  final List<Map<String, String>> _countryCodes = [
    {'country': 'Nepal', 'code': '+977', 'flag': 'https://bitbucket.org/kudam_fyp/static_files/raw/636065ce61be17cd94cb2c1b1d13c378bc665538/flags/np.png'},
    {'country': 'India', 'code': '+91', 'flag': 'https://bitbucket.org/kudam_fyp/static_files/raw/636065ce61be17cd94cb2c1b1d13c378bc665538/flags/in.png'},
    {'country': 'Bhutan', 'code': '+975', 'flag': 'https://bitbucket.org/kudam_fyp/static_files/raw/636065ce61be17cd94cb2c1b1d13c378bc665538/flags/bt.png'},
    {'country': 'Bangladesh', 'code': '+880', 'flag': 'https://bitbucket.org/kudam_fyp/static_files/raw/636065ce61be17cd94cb2c1b1d13c378bc665538/flags/bd.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: DropdownButton<String>(
        value: widget.selectedCode,
        onChanged: (String? newValue) {
          setState(() {
            widget.selectedCode = newValue!;
          });
        },
        items: _countryCodes.map<DropdownMenuItem<String>>((Map<String, String> country) {
          return DropdownMenuItem<String>(
            value: country['code'],
            child: Row(
              children: [
                Image.network(
                  country['flag']!,
                  width: 24,
                  height: 24,
                  fit: BoxFit.cover,
                ),
                const SizedBox(width: 8),
                Text(' (${country['code']})'),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
