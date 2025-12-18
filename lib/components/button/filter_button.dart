import "package:cancionero/components/text/label_large_text.dart";
import "package:cancionero/shared/colors/colors_app.dart";
import "package:flutter/material.dart";

class FilterButton extends StatelessWidget {
  final int id;
  final String name;
  final bool isSelected;
  final Function(int id) onTap;
  final bool iconFilter;
  final IconData? icon;

  const FilterButton({
    super.key,
    required this.id,
    required this.name,
    required this.isSelected,
    required this.onTap,
    this.iconFilter = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ButtonStyle(
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
              side: BorderSide(
                color: isSelected
                    ? ColorsApp.secondaryContainer(context)
                    : ColorsApp.onSurfaceVariant(context),
              ),
            ),
          ),
          backgroundColor: isSelected
              ? WidgetStateProperty.all(ColorsApp.secondaryContainer(context))
              : WidgetStateProperty.all(Colors.white),
        ),
        onPressed: () => onTap(id),
        child: iconFilter
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 5.0),
                    child: Icon(
                      icon,
                      color: ColorsApp.primary(context),
                    ),
                  ),
                  LabelLargeW600Text(
                    text: name,
                    color: ColorsApp.onSecondaryContainer(context),
                  )
                ],
              )
            : LabelLargeW600Text(
                text: name,
                color: ColorsApp.onSecondaryContainer(context),
              )
        );
  }
}
