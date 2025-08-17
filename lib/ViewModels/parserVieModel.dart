
import 'package:dart_ping/dart_ping.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final parser = PingParser(
  responseRgx: RegExp(
    r'(?<bytes>\d+)\s+bytes from (?<ip>[\d\.]+): icmp_seq=\d+ ttl=(?<ttl>\d+) time=(?<time>[\d\.]+) ms',
    caseSensitive: false,
  ),

  summaryRgx: RegExp(
    r'Sent = (?<tx>\d+), Received = (?<rx>\d+), Lost = \d+',
    caseSensitive: false,
  ),

  timeoutRgx: RegExp(
    r'(Request timed out|Destination Host Unreachable|Destination host unreachable)',
    caseSensitive: false,
  ),

  timeToLiveRgx: RegExp(
    r'TTL=(?<ttl>\d+)',
    caseSensitive: false,
  ),

  unknownHostStr: RegExp(
    r'Ping request could not find host',
    caseSensitive: false,
  ),
);
final ParserProvider=Provider((ref)=>parser);