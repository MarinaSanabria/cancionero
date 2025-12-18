import "package:cancionero/shared/colors/colors_app.dart";
import "package:flutter/material.dart";

class SearchfieldWidget extends StatefulWidget {
  final double width;
  final String text;
  final Function resetSearch;
  final Function(String) filter;

  const SearchfieldWidget({
    super.key,
    required this.width,
    required this.text,
    required this.resetSearch,
    required this.filter,
  });

  @override
  State<SearchfieldWidget> createState() => _SearchfieldWidgetState();
}

class _SearchfieldWidgetState extends State<SearchfieldWidget> {
  final TextEditingController _searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width * .9,
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          fillColor: ColorsApp.surfaceVariant(context),
          filled: true,
          hintText: widget.text,
          focusColor: ColorsApp.surfaceVariant(context),
          hoverColor: ColorsApp.surfaceVariant(context),
          suffixIcon: _searchController.text.isEmpty
              ? const Icon(Icons.search)
              : IconButton(
                  icon: const Icon(Icons.close_rounded),
                  onPressed: () {
                    setState(() {
                      _searchController.text = "";
                    });
                    widget.resetSearch();
                    FocusScope.of(context).requestFocus(FocusNode());
                  },
                ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(28.0),
            borderSide: BorderSide.none,
          ),
        ),
        onChanged: (value) => widget.filter(value),
      ),
    );
  }
}
