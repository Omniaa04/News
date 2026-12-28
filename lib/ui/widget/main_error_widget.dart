import 'package:api/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class MainErrorWidget extends StatelessWidget {
  final String errorMessage;
  final VoidCallback onTryAgain;

  const MainErrorWidget(
      {super.key, required this.errorMessage, required this.onTryAgain});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(errorMessage, style: Theme.of(context).textTheme.labelLarge),
        ElevatedButton(
          onPressed: onTryAgain,
          child: Text(AppLocalizations.of(context)!.tryAgain),
        ),
      ],
    );
  }
}