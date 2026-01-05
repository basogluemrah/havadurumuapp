import 'package:dio/dio.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:havadurumuapp/models/weather_model.dart';

class WeatherServices {
  Future<String> _getLocation() async {
    try {
      // Kullanıcının konum servisinin açık olup olmadığını kontrol et
      final bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception("Konum servisi kapalı");
      }

      // Kullanıcının konum iznini kontrol et
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        // İzin verilmediyse tekrar iste
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception("Konum izni verilmedi");
        }
      }

      if (permission == LocationPermission.deniedForever) {
        throw Exception("Konum izinleri kalıcı olarak reddedildi");
      }

      // Kullanıcının pozisyonunu al
      final Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Koordinatları adrese çevir
      final List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      // Şehir adını al
      final String? city = placemarks.isNotEmpty
          ? placemarks[0].administrativeArea
          : null;
      if (city == null || city.isEmpty) {
        throw Exception("Şehir bilgisi alınamadı");
      }

      return city;
    } catch (e) {
      throw Exception("Konum alınırken hata oluştu: $e");
    }
  }

  Future<List<WeatherModel>> getWheaterData() async {
    final String city = await _getLocation();

    final String url =
        "https://api.collectapi.com/weather/getWeather?data.lang=tr&data.city=$city";
    final Map<String, dynamic> headers = {
      "authorization": "apikey 5tXmN3UT7U3TLW2cRlCxgs:4qZKAHEHFQYWT3yecgQqd6",
      "content-type": "application/json",
    };

    final dio = Dio();

    final response = await dio.get(url, options: Options(headers: headers));

    if (response.statusCode != 200) {
      return Future.error("Bir sorun oluştu");
    }

    final List list = response.data["result"];

    final List<WeatherModel> WeatherList = list.map((e) {
      // Her hava durumu verisine şehir bilgisini ekleyin
      Map<String, dynamic> weatherData = Map<String, dynamic>.from(e);
      weatherData["city"] = city;
      return WeatherModel.fromjson(weatherData);
    }).toList();

    return WeatherList;
  }
}
