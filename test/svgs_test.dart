import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:swd_test_app/resources/resources.dart';

void main() {
  test('svgs assets test', () {
    expect(File(Svgs.arrowDownUp).existsSync(), isTrue);
    expect(File(Svgs.chatConversationCircle).existsSync(), isTrue);
    expect(File(Svgs.creditCard01).existsSync(), isTrue);
    expect(File(Svgs.house01).existsSync(), isTrue);
    expect(File(Svgs.moreGridBig).existsSync(), isTrue);
    expect(File(Svgs.notification).existsSync(), isTrue);
    expect(File(Svgs.plus).existsSync(), isTrue);
    expect(File(Svgs.user01).existsSync(), isTrue);
    expect(File(Svgs.biCreditCard2Front).existsSync(), isTrue);
    expect(File(Svgs.casinoChips1).existsSync(), isTrue);
    expect(File(Svgs.clock21).existsSync(), isTrue);
    expect(File(Svgs.icBaselineDataSaverOff).existsSync(), isTrue);
    expect(File(Svgs.materialSymbolsPasswordRounded).existsSync(), isTrue);
    expect(File(Svgs.materialSymbolsSettingsBackupRestoreSharp).existsSync(),
        isTrue);
    expect(File(Svgs.materialSymbolsSubscriptionsOutlineRounded).existsSync(),
        isTrue);
    expect(File(Svgs.profile).existsSync(), isTrue);
    expect(File(Svgs.send).existsSync(), isTrue);
    expect(File(Svgs.settings).existsSync(), isTrue);
    expect(File(Svgs.showmax).existsSync(), isTrue);
  });
}
