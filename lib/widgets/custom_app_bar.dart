import 'package:flutter/material.dart';
import 'package:whatsapp_like/models/navigation_page.dart';
import 'package:whatsapp_like/theme/app_color.dart';

PreferredSizeWidget customAppBar(NavigationPage page, bool searchMode) {
  if (searchMode) {
    return appBarWithSearchBar(page);
  }

  switch (page.appBarType) {
    case AppBarType.withSearchBar:
      return appBarWithSearchBar(page);
    
    case AppBarType.withSearchIcon:
      return AppBar(
        title: Text(page.titre),
        actions: _buildAction(page, hasSearchIcon: true),
      );

    case AppBarType.standard:
      return AppBar(
          title: Text(page.titre),
          actions:  _buildAction(page, hasSearchIcon: false),
        );
  }
}

PreferredSizeWidget appBarWithSearchBar(NavigationPage page) {
  return AppBar(
    title: const Text('WhatsApp', style: TextStyle(fontWeight: FontWeight.bold)),
    actions: [
      IconButton(
        icon: const Icon(Icons.camera_alt_outlined),
        onPressed: () {},
      ),
      _buildPopUpMenu(page)
    ],
    bottom: PreferredSize(
      preferredSize: const Size.fromHeight(56),
      child: Padding(
        padding: EdgeInsets.fromLTRB(12, 8, 12, 8),
        child: SizedBox(
          height: 40,
          child: TextField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search),
              prefixIconColor: Colors.grey[600],
              hintText: 'Rechercher...',
              hintStyle: TextStyle(
                color: Colors.grey[600]
              ),
              filled: true,
              fillColor: WhatsAppDarkColors.surface,
              contentPadding: EdgeInsets.all(8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
                borderSide: BorderSide.none
              )
            ),
          ),
        ),
      ),
    )
  );
}

List<Widget> _buildAction(NavigationPage page, {required bool hasSearchIcon}) {
  List<Widget> actions = [];

  if (hasSearchIcon) {
    actions.add(
      IconButton(
        icon: const Icon(Icons.search),
        onPressed: () {
          
        },
      )
    );
  }
  
  actions.add(
    _buildPopUpMenu(page)
  );

  return actions;
} 

Widget _buildPopUpMenu(NavigationPage page) {
  return PopupMenuButton(
    color: WhatsAppDarkColors.background,
    offset: const Offset(0, 50),
    icon: const Icon(Icons.more_vert),
    onSelected: (value) => _handleMenuAction(value),
    itemBuilder: (context) => _getMenuItem(page),
  );
}

List<PopupMenuEntry<String>> _getMenuItem(NavigationPage page) {
  final commonItems = <PopupMenuEntry<String>>[
    const PopupMenuItem(
      value: 'Settings',
      child: Text('Settings'),
    )
  ];

  switch (page.titre) {
    case 'Discussion':
      return [
        const PopupMenuItem(value: 'New Group', child: Text('New Group')),
        const PopupMenuItem(value: 'New Stream', child: Text('New Stream')),
        const PopupMenuItem(value: 'Devices Connected', child: Text('Devices Connected')),
        const PopupMenuItem(value: 'Important', child: Text('Important')),
        const PopupMenuItem(value: 'Read All', child: Text('Read All')),
        ...commonItems,
      ];

    case 'Actus':
      return [
        const PopupMenuItem(value: 'Create a chain', child: Text('Create a chain')),
        const PopupMenuItem(value: 'Status confidentiality', child: Text('Status confidentiality')),
        const PopupMenuItem(value: 'Important', child: Text('Important')),
        ...commonItems,
      ];

    case 'Community' :
      return [
        ...commonItems,
      ];

    case 'Calls':
      return [
        const PopupMenuItem(value: 'Clear call log', child: Text('Clear call log')),
        const PopupMenuItem(value: 'Scheduled call', child: Text('Scheduled call')),
        ...commonItems,
      ];
    
    default: 
    return commonItems;
  }
}

void _handleMenuAction(String value) {

}
