class NoSubnetSetException implements Exception {
  final String message;

  NoSubnetSetException([this.message = 'No subnet information was set.']);

  @override
  String toString() => message;
}