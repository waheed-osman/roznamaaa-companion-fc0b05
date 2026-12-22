import 'package:flutter_test/flutter_test.dart';
import 'package:roznamaaa_companion/models/prayer_record.dart';

void main() {
  test('PrayerRecord serialization test', () {
    final prayer = PrayerRecord(
      prayerName: 'الفجر',
      inMosque: true,
      jamaah: true,
      onTime: true,
      qada: false,
    );

    final json = prayer.toJson();
    expect(json['prayerName'], 'الفجر');
    expect(json['inMosque'], true);

    final restored = PrayerRecord.fromJson(json);
    expect(restored.prayerName, 'الفجر');
    expect(restored.inMosque, true);
    expect(restored.qada, false);
  });
}
