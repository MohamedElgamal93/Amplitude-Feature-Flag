import 'dart:convert';

class ExperimentVariant {
  dynamic value;
  Map<dynamic, dynamic>? payload;

  ExperimentVariant({this.value, this.payload});

  factory ExperimentVariant.fromMap(Map<dynamic, dynamic> map) {
    final payloadOnMap = map['payload'];
    if (payloadOnMap['value'] != null) {
      return ExperimentVariant(value: map['value'] ?? "", payload: payloadOnMap['value'] ?? "");
    } else {
      return ExperimentVariant(value: map['value'] ?? "", payload: {});
    }
  }

  dynamic toJsonAsString() {
    final toEncode = {};

    toEncode['value'] = value;
    toEncode['payload'] = payload ?? {};

    return jsonEncode(toEncode);
  }
}
