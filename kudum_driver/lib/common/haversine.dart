import 'dart:math';

// Convert degrees to radians
double toRadians(double degrees) {
  return degrees * pi / 180.0;
}

// Calculate Haversine distance
double haversineDistance(double lat1, double lon1, double lat2, double lon2) {
  // Radius of the Earth in kilometers
  const double earthRadius = 6371.0;

  // Convert latitude and longitude from degrees to radians
  double lat1Rad = toRadians(lat1);
  double lon1Rad = toRadians(lon1);
  double lat2Rad = toRadians(lat2);
  double lon2Rad = toRadians(lon2);

  // Differences
  double dLat = lat2Rad - lat1Rad;
  double dLon = lon2Rad - lon1Rad;

  // Haversine formula
  double a = sin(dLat / 2) * sin(dLat / 2) + cos(lat1Rad) * cos(lat2Rad) * sin(dLon / 2) * sin(dLon / 2);
  double c = 2 * atan2(sqrt(a), sqrt(1 - a));

  // Distance in kilometers
  return earthRadius * c;
}
