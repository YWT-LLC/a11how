/* a11how
 * Copyright (c) 2026 YWT (Empathetech LLC). All rights reserved.
 * See LICENSE for distribution and usage details.
 */

import 'package:ywt_private/ywt_private.dart' as ywt;

import 'dart:math';
import 'package:open_ui/open_ui.dart';
import 'package:material_ui/material_ui.dart';

class A11howScaffold extends StatelessWidget {
  final EzProvider config;
  final Widget body;
  final List<EzHybridAction> actions;
  final List<Widget>? settingsFABs;
  final bool isHome;

  const A11howScaffold(
    this.config, {
    super.key,
    required this.body,
    required this.actions,
    this.settingsFABs,
    this.isHome = false,
  });

  @override
  Widget build(BuildContext context) {
    // Define the build data //

    final double toolbarHeight = max(
            config.iconSize,
            ezTextSize(
              config,
              text: config.ezL10n.gSettings,
              style: config.bodyStyle,
              textScaler: MediaQuery.textScalerOf(context),
            ).height) +
        config.padding;

    // Return the build //

    return EzAdaptiveParent(
      small: EzScaffold(
        config,
        body: body,
        footer: null,
        fabs: <Widget>[
          updater(config),
          ...EzHybridAction.toFABs(config, actions),
          if (settingsFABs != null) ...settingsFABs!,
          ...config.backFABs(isHome: isHome, override: (!isHome && !isMobile())),
        ],
      ),
      medium: EzScaffold(
        config,
        appBar: PreferredSize(
          preferredSize: Size(double.infinity, toolbarHeight),
          child: EzAppBar(
            config,
            height: toolbarHeight,
            title: EzScrollView(
              config,
              reverseHands: true,
              showScrollHint: true,
              thumbVisibility: false,
              scrollDirection: Axis.horizontal,
              mainAxisAlignment: MainAxisAlignment.center,
              children: EzHybridAction.toAppBar(config, actions).toList(),
            ),
          ),
        ),
        body: body,
        footer: null,
        fabs: <Widget>[
          updater(config),
          if (settingsFABs != null) ...settingsFABs!,
          ...config.backFABs(isHome: isHome),
        ],
      ),
    );
  }
}

EzUpdaterFAB updater(EzProvider config) => EzUpdaterFAB(
      config,
      appVersion: '1.1.2',
      versionSource: 'https://raw.githubusercontent.com/YWT-LLC/a11how/refs/heads/main/APP_VERSION',
      gPlay: ywt.a11howGPlay,
      appStore: ywt.a11howAppStore,
      github: ywt.a11howReleases,
    );
