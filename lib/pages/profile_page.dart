import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});

  final items = [
    {
      'leading': 'assets/icons/password.png',
      'label': 'Password',
      'trailing': Icons.arrow_forward_ios_sharp,
    },
    {
      'leading': 'assets/icons/email.png',
      'label': 'Email Address',
      'trailing': Icons.arrow_forward_ios_sharp,
    },
    {
      'leading': 'assets/icons/fingerprint.png',
      'label': 'Fingerprint',
      'trailing': Icons.arrow_forward_ios_sharp,
    },
    {
      'leading': 'assets/icons/support.png',
      'label': 'Support',
      'trailing': null,
    },
    {
      'leading': 'assets/icons/signout.png',
      'label': 'Sign Out',
      'trailing': null,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // обложка и аватарка
          Stack(
            children: [
              Image.asset('assets/images/background.png'),
              Column(
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 45, left: 17, right: 17),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              child: SizedBox(
                                width: 27,
                                height: 27,
                                child: Icon(
                                  Icons.arrow_back_ios,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              'Profile',
                              style: GoogleFonts.inter(
                                fontSize: 21.6,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          child: Container(
                            width: 83,
                            height: 31,
                            decoration: BoxDecoration(
                              color: Color(0x7256C3FF),
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                            child: Center(
                              child: Text(
                                'Edit Profile',
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    margin: EdgeInsets.only(top: 100),
                    child: Column(
                      children: [
                        Image.asset('assets/images/avatar.png'),
                        Text(
                          'Aditi Gupta',
                          style: GoogleFonts.inter(
                            fontSize: 21.6,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 0.07 * 21.6,
                          ),
                        ),
                        Text(
                          'ID:12364555',
                          style: GoogleFonts.inter(
                            fontSize: 8,
                            fontWeight: FontWeight.w400,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          // список
          Expanded(
            child: Container(
              margin: EdgeInsets.only(left: 32, right: 32),
              child: ListView.builder(
                itemCount: items.length,
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: GestureDetector(
                      child: Container(
                        width: 369,
                        height: 68,
                        decoration: BoxDecoration(
                          // ignore: use_full_hex_values_for_flutter_colors
                          color: Color(0x332756C3FF),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  margin: EdgeInsets.only(left: 8),
                                  width: 58,
                                  height: 55,
                                  decoration: BoxDecoration(
                                    // ignore: use_full_hex_values_for_flutter_colors
                                    color: Color(0x4256C3FF),
                                    borderRadius: BorderRadius.circular(10.0),
                                  ),
                                  child: Image.asset(
                                    items[index]['leading'] as String,
                                  ),
                                ),

                                Padding(
                                  padding: const EdgeInsets.all(20.0),
                                  child: Text(
                                    items[index]['label'] as String,
                                    style: GoogleFonts.istokWeb(
                                      fontSize: 21.6,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            if (items[index]['trailing'] != null)
                              Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: SizedBox(
                                  width: 26,
                                  height: 26,
                                  child: Icon(
                                    items[index]['trailing'] as IconData,
                                    color: Color(0x56000000),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
