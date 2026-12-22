class PrayerRecord {
  final String prayerName;
  bool inMosque;
  bool jamaah;
  bool onTime;
  bool qada;

  PrayerRecord({
    required this.prayerName,
    this.inMosque = false,
    this.jamaah = false,
    this.onTime = false,
    this.qada = false,
  });

  Map<String, dynamic> toJson() => {
        'prayerName': prayerName,
        'inMosque': inMosque,
        'jamaah': jamaah,
        'onTime': onTime,
        'qada': qada,
      };

  factory PrayerRecord.fromJson(Map<String, dynamic> json) => PrayerRecord(
        prayerName: json['prayerName'] as String,
        inMosque: json['inMosque'] as bool? ?? false,
        jamaah: json['jamaah'] as bool? ?? false,
        onTime: json['onTime'] as bool? ?? false,
        qada: json['qada'] as bool? ?? false,
      );
}
