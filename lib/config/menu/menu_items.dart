

import 'package:flutter/material.dart';

class MenuItem{
  final String title;
  final String subtitle;
  final String link;
  final IconData icon;

  const MenuItem({required this.title, required this.subtitle, required this.link, required this.icon});
}

const appMenuItems = <MenuItem>[

  MenuItem(title: 'Botones', subtitle: 'Widgets de botones', link: '/buttons', icon: Icons.touch_app),
  MenuItem(title: 'Tarjetas', subtitle: 'Widgets de Tarjetas', link: '/cards', icon: Icons.person_pin),
  MenuItem(title: 'Deslisadores', subtitle: 'Widgets de deslisadores', link: '/sliders', icon: Icons.tune),
  MenuItem(title: 'Formularios', subtitle: 'Widgets de Formularios', link: '/textform', icon: Icons.text_fields),

];