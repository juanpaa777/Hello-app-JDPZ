import 'package:flutter/material.dart';

class MenuItem {
  final String title;
  final String subtitle;
  final String url;
  final IconData icon;
  

 const MenuItem({
    required this.title,
    required this.subtitle,
    required this.url,
    required this.icon,
  });
}
const appMenuItems = <MenuItem>[
  MenuItem(
    title: 'Botones',
    subtitle: 'Varios botones en flutter',
    url: '/buttons',
    icon: Icons.smart_button_rounded,
  ),
  MenuItem(
    title: 'Tarjetas',
    subtitle: 'Varias tarjetas en flutter',
    url: '/Cards',
    icon: Icons.card_membership_rounded,
  )
  
];