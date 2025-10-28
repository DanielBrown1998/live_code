class Activity {
  final String id;
  final String type;
  final DateTime date;
  final Duration duration;
  final double note;
  Activity({
    required this.id,
    required this.type,
    required this.date,
    required this.duration,
    required this.note,
  });

  Activity copyWith({
    String? type,
    DateTime? date,
    Duration? duration,
    double? note,
  }) {
    return Activity(
      id: id,
      type: type ?? this.type,
      date: date ?? this.date,
      duration: duration ?? this.duration,
      note: note ?? this.note,
    );
  }

  @override
  String toString() {
    return 'Activity(type: $type, date: $date, duration: $duration, note: $note)';
  }

  @override
  bool operator ==(covariant Activity other) {
    if (identical(this, other)) return true;

    return other.type == type &&
        other.date == date &&
        other.duration == duration &&
        other.note == note &&
        other.id == id;
  }

  @override
  int get hashCode {
    return type.hashCode ^
        date.hashCode ^
        duration.hashCode ^
        note.hashCode ^
        id.hashCode;
  }
}
