import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:dayout/app_theme.dart';

/// The main map widget. We changed this from a StatelessWidget 
/// to a StatefulWidget because we need to manage mutable state, 
/// specifically the list of markers (pins) that will be displayed on the map.
class MapWidget extends StatefulWidget {
  /// Fraction of the available screen width the map should take up.
  /// Must be between 0.0 and 1.0. Defaults to 1.0 (full width).
  final double widthFraction;

  /// Fraction of the available screen height the map should take up.
  /// Must be between 0.0 and 1.0. Defaults to 1.0 (full height).
  final double heightFraction;

  const MapWidget({
    super.key,
    this.widthFraction = 1.0,
    this.heightFraction = 1.0,
  })  : assert(widthFraction > 0 && widthFraction <= 1.0,
            'widthFraction must be between 0 and 1'),
        assert(heightFraction > 0 && heightFraction <= 1.0,
            'heightFraction must be between 0 and 1');

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  // ==========================================
  // STATE VARIABLES
  // ==========================================

  /// Controls the map camera and allows us to perform actions like
  /// animating the camera to a new location when a pin is added.
  GoogleMapController? mapController;

  /// A set of markers to display on the map. 
  /// Using a Set ensures that each marker is unique.
  final Set<Marker> _markers = {};

  /// The default starting position for the map camera.
  /// (Coordinates represent Oakland, CA).
  final LatLng _initialCenter = const LatLng(37.8044, -122.2712);


  // ==========================================
  // MAP INITIALIZATION
  // ==========================================

  /// Callback function triggered when the GoogleMap widget is fully loaded.
  /// We save the provided controller to our state variable so we can use it later.
  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }


  // ==========================================
  // HELPER FUNCTIONS (MULTIPLE LINKS SUPPORT)
  // ==========================================

  /// Takes a list of Google Maps URLs, extracts their coordinates, and places pins on the map.
  void addPinsFromLinks(List<String> urls) {
    // Step 1: Extract coordinates from all provided links
    List<LatLng> validPositions = _extractCoordinatesFromLinks(urls);
    
    // Step 2: If any valid coordinates were found, update the UI
    if (validPositions.isNotEmpty) {
      setState(() {
        for (LatLng position in validPositions) {
          _markers.add(
            Marker(
              markerId: MarkerId(position.toString()), // Unique ID for each marker
              position: position, // The LatLng coordinates
              infoWindow: const InfoWindow(title: 'Pinned from Link'), // Text shown on tap
              icon: BitmapDescriptor.defaultMarker, // Default red pin icon
            ),
          );
        }
      });
      
      // Step 3: Move the map camera to focus on the last added pin (or bounds)
      mapController?.animateCamera(CameraUpdate.newLatLngZoom(validPositions.last, 14.0));
      
      // Step 4: Show a success message detailing how many pins were added
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Successfully added ${validPositions.length} pin(s)!'),
          backgroundColor: AppColors.blueDark,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    } else {
      // Step 5: Handle the failure case if all URLs were invalid or missing coordinates
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Could not extract coordinates from any of the provided links.'),
          backgroundColor: AppColors.redDark,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
  }

  /// Iterates through a list of URLs and returns a list of successfully extracted LatLng positions.
  List<LatLng> _extractCoordinatesFromLinks(List<String> urls) {
    List<LatLng> positions = [];
    for (String url in urls) {
      LatLng? position = _extractCoordinatesFromLink(url);
      if (position != null) {
        positions.add(position);
      }
    }
    return positions;
  }

  /// Parses common Google Maps URL formats to extract Latitude and Longitude for a single URL.
  /// Returns a LatLng object if successful, or null if it fails.
  LatLng? _extractCoordinatesFromLink(String url) {
    try {
      final Uri uri = Uri.parse(url);

      // --- FORMAT 1: Search Query ---
      // Example: https://www.google.com/maps/search/?api=1&query=37.8044,-122.2712
      if (uri.queryParameters.containsKey('query')) {
        final query = uri.queryParameters['query']!;
        final parts = query.split(','); // Split "lat,lng" into ["lat", "lng"]
        
        if (parts.length == 2) {
          final lat = double.tryParse(parts[0]);
          final lng = double.tryParse(parts[1]);
          if (lat != null && lng != null) return LatLng(lat, lng);
        }
      }

      // --- FORMAT 2: Map Location ---
      // Example: https://www.google.com/maps/@37.8044,-122.2712,15z
      final atIndex = url.indexOf('@');
      if (atIndex != -1) {
        final afterAt = url.substring(atIndex + 1); // Get everything after '@'
        final parts = afterAt.split(','); // Split by comma
        
        // Ensure we have at least a latitude and longitude
        if (parts.length >= 2) {
          final lat = double.tryParse(parts[0]);
          final lng = double.tryParse(parts[1]);
          if (lat != null && lng != null) return LatLng(lat, lng);
        }
      }
    } catch (e) {
      // Log any parsing errors for debugging without crashing the app
      debugPrint("Error parsing URL: $e");
    }
    
    // Return null if no formats matched or parsing failed
    return null;
  }


  // ==========================================
  // UI BUILD METHOD
  // ==========================================

  @override
  Widget build(BuildContext context) {
    // LayoutBuilder gives us the constraints handed down by whatever parent
    // is hosting this widget (a Row, Column, SizedBox, full screen, etc.),
    // rather than assuming we always own the whole screen. This is what
    // makes widthFraction/heightFraction actually scale the map correctly
    // no matter where MapWidget is placed in the tree.
    return LayoutBuilder(
      builder: (context, constraints) {
        // Fall back to the screen size for any dimension the parent leaves
        // unbounded (e.g. an unconstrained Column), so the fraction still
        // has something sensible to scale against.
        final Size screenSize = MediaQuery.of(context).size;
        final double maxWidth =
            constraints.hasBoundedWidth ? constraints.maxWidth : screenSize.width;
        final double maxHeight =
            constraints.hasBoundedHeight ? constraints.maxHeight : screenSize.height;

        final double mapWidth = maxWidth * widget.widthFraction;
        final double mapHeight = maxHeight * widget.heightFraction;

        // No Scaffold/AppBar here on purpose: owning its own Scaffold would
        // stop this widget from being dropped into an existing layout (a
        // Row, a Card, another Scaffold's body, etc.) and resized. Snackbars
        // triggered from addPinsFromLinks() will still work as long as
        // MapWidget is placed somewhere below a Scaffold in the tree (see
        // main.dart).
        return Center(
          child: Container(
            width: mapWidth,
            height: mapHeight,
            // A soft blue "frame" around the map — rounded corners, a
            // light-blue border, and a diffuse shadow give it a bit of
            // that glassy Fruitiger Aero polish instead of a flat edge.
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.blueLight, width: 2),
              boxShadow: [
                BoxShadow(
                  color: AppColors.blueDark.withValues(alpha: 0.25),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Stack(
                children: [
                  // The actual Google Map widget, filling the sized box.
                  GoogleMap(
                    onMapCreated: _onMapCreated, // Link the controller callback
                    initialCameraPosition: CameraPosition(
                      target: _initialCenter, // Starting coordinates
                      zoom: 11.0, // Starting zoom level
                    ),
                    markers: _markers, // Pass the Set of markers to display
                    myLocationEnabled: true, // Shows the user's blue dot (requires permissions)
                    myLocationButtonEnabled: true, // Shows the button to snap back to user location
                  ),
                  // A thin glassy highlight streak across the top of the
                  // frame — purely decorative, ignored for hit-testing.
                  IgnorePointer(
                    child: Container(
                      height: 36,
                      decoration: const BoxDecoration(
                        gradient: AppColors.glossHighlight,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}