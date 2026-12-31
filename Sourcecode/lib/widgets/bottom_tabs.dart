import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BottomTabs extends StatelessWidget {
  const BottomTabs({super.key, required this.selected, required this.onSelect});

  final int selected;
  final ValueChanged<int> onSelect;
  static const labels = ['Beranda', 'Menu', 'Favorite', 'Tentang'];

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFFE7E5DE))),
      ),
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              child: Row(
                children: [
                  for (var i = 0; i < labels.length; i++)
                    Expanded(
                      child: Semantics(
                        selected: selected == i,
                        button: true,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: Material(
                            shape: const StadiumBorder(),
                            color: selected == i ? Palette.yellow : Colors.transparent,
                            child: InkWell(
                              customBorder: const StadiumBorder(),
                              onTap: () => onSelect(i),
                              child: SizedBox(
                                height: 52,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 5),
                                  child: Center(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Text(
                                        labels[i],
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: selected == i
                                              ? FontWeight.w700
                                              : FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
