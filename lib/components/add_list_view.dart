import 'package:flutter/material.dart';

import '../constants.dart';
import '../previews/previews.dart';
import 'no_data.dart';

class AddListView extends StatelessWidget {
  const AddListView({super.key, this.padding, required this.itemCount, required this.itemBuilder, this.onAddPressed});

  final EdgeInsetsGeometry? padding;
  final int itemCount;
  final NullableIndexedWidgetBuilder itemBuilder;
  final VoidCallback? onAddPressed;

  @override
  Widget build(BuildContext context) {
    return itemCount > 0
        ? ListView.builder(
            padding: padding,
            itemCount: onAddPressed != null ? itemCount + 1 : itemCount,
            itemBuilder: (context, index) => index == itemCount
                ? Center(
                    child: IconButton.filledTonal(onPressed: onAddPressed, icon: const Icon(Icons.add_rounded)),
                  )
                : itemBuilder(context, index),
          )
        : NoData(
            action: onAddPressed != null
                ? IconButton.filledTonal(autofocus: kIsTV, onPressed: onAddPressed, icon: const Icon(Icons.add_rounded))
                : null,
          );
  }
}

@AppPreview(group: 'Add List View', name: 'Default', size: Size.fromWidth(300))
Widget addListViewPreview() {
  return AddListView(
    onAddPressed: () {},
    itemCount: 5,
    itemBuilder: (context, index) => ListTile(title: Text(index.toString()), onTap: () {}),
  );
}

@AppPreview(group: 'Add List View', name: 'No Add Button', size: Size.fromWidth(300))
Widget addListViewNoAddButtonPreview() {
  return AddListView(
    itemCount: 5,
    itemBuilder: (context, index) => ListTile(title: Text(index.toString()), onTap: () {}),
  );
}

@AppPreview(group: 'Add List View', name: 'No Data', size: Size.fromWidth(300))
Widget addListViewNoDataPreview() {
  return AddListView(
    onAddPressed: () {},
    itemCount: 0,
    itemBuilder: (context, index) => ListTile(title: Text(index.toString()), onTap: () {}),
  );
}

@AppPreview(group: 'Add List View', name: 'No Data and No Add Button', size: Size.fromWidth(300))
Widget addListViewNoDataNoAddButtonPreview() {
  return AddListView(
    itemCount: 0,
    itemBuilder: (context, index) => ListTile(title: Text(index.toString()), onTap: () {}),
  );
}
