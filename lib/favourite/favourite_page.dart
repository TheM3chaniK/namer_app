import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:namer_app/app_state/my_app_state.dart';
class FavouritePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();
    var theme = Theme.of(context);
    var style = theme.textTheme.displaySmall!.copyWith(
      color: theme.colorScheme.secondary,
      fontWeight: FontWeight.bold,
      fontSize: 20,
    );

    if (appState.favourites.isEmpty) {
      return Center(child: Text("No Favourites Yet!", style: style));
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final double horizontalPadding = constraints.maxWidth >= 600 ? 100 : 20;

        return ListView(
          children: [
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                "You have ${appState.favourites.length} favourites",
                style: style,
              ),
            ),
            for (var fav in appState.favourites)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 0, horizontal: horizontalPadding),
                child: Card(
                  child: ListTile(
                    title: Text("$fav"),
                    leading: Icon(Icons.favorite),
                    onTap: () {
                      appState.removeFavourite(fav);
                    },
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

