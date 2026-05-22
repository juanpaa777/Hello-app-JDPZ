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
    url: '/cards',
    icon: Icons.card_membership_rounded,
  ),
  MenuItem(
    title: 'Progress Indicator',
    subtitle: 'Indicadores de progreso en flutter',
    url: '/progress',
    icon: Icons.hourglass_top_rounded,
  ),
  MenuItem(
    title: 'Snackbars y Dialogos',
    subtitle: 'Snackbars y Dialogos en flutter',
    url: '/snackbars',
    icon: Icons.info_outline_rounded,
  ),
  MenuItem(
    title: 'Animated Container',
    subtitle: 'Stateful Widgets',
    url: '/animated',
    icon: Icons.check_box_outline_blank_rounded,
  ),
  MenuItem(
    title: 'Cambiar tema',
    subtitle: 'Cambiar tema en flutter',
    url: '/theme',
    icon: Icons.color_lens_outlined,
  ),
  MenuItem(
    title: 'Riverpod Counter',
    subtitle: 'Counter con Riverpod en flutter',
    url: '/counter',
    icon: Icons.countertops_rounded,
  ),
];
