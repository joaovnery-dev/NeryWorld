import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class Mapa extends StatefulWidget {
  @override
  State<Mapa> createState() => MapaState();
}

class MapaState extends State<Mapa> {
  LatLng _currentPosition = LatLng(0, 0);
  bool _locationLoaded = false;
  final MapController _mapController = MapController();

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    // Solicitar permissão
    var status = await Permission.location.request();
    if (status.isGranted) {
      // Obter localização
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      setState(() {
        _currentPosition = LatLng(position.latitude, position.longitude);
        _locationLoaded = true;
      });
    } else {
      // Lidar com permissão negada (opcional: mostrar alerta)
      setState(() => _locationLoaded = true);
    }
  }

  void _centerMap() {
    if (_locationLoaded) {
      _mapController.move(_currentPosition, 15.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Meu Mapa")),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _locationLoaded
                  ? _currentPosition
                  : LatLng(-23.5505, -46.6333),
              initialZoom: 13.0,
            ),
            children: [
              TileLayer(
                urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                userAgentPackageName: 'com.exemplo.app',
              ),
              if (_locationLoaded)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: _currentPosition,
                      width: 40,
                      height: 40,
                      child: Icon(
                        Icons.location_on,
                        color: Colors.red,
                        size: 40,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          // Botão Flutuante de Voltar
          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton(
              onPressed: _centerMap,
              child: Icon(Icons.my_location),
              backgroundColor: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
}
