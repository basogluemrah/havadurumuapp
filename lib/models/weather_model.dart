class WeatherModel {
  final String gunn;
  final String ikon;
  final String durum;
  final String derece;
  final String min;
  final String max;
  final String gece;
  final String nem;
  final String sehir;

  WeatherModel(
    this.gunn,
    this.ikon,
    this.durum,
    this.derece,
    this.min,
    this.max,
    this.gece,
    this.nem,
    this.sehir,
  );

  factory WeatherModel.fromjson(Map<String, dynamic> json) {
    return WeatherModel(
      json["day"],
      json["icon"],
      json["description"],
      json["degree"],
      json["min"],
      json["max"],
      json["night"],
      json["humidity"],
      json["city"] ?? "Bilinmeyen Şehir",
    );
  }
}
