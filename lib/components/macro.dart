import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MyMacroWidget extends StatelessWidget {
  final String title;
  final int value;
  final IconData icon;

  const MyMacroWidget({
    super.key,
    required this.title,
    required this.value, 
    required this.icon,  
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.grey,
                                  blurRadius: 5,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 12.0),
                              child: Column(
                                children: [
                                  FaIcon(
                                      icon, 
                                      color: Colors.orange
                                    ),
                                    const SizedBox(height: 4),
                                  Text(
                                    title == "Calories" 
                                    ?'$value $title'
                                    : '$value g $title',
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                         )
                        );
  }
}
