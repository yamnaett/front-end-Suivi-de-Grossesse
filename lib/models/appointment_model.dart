class Appointment {
  final int? id;
  final String title;
  final DateTime dateTime;
  final String? location;
  final String? description;
  final int? reminderMinutes;

  Appointment({
    this.id,
    required this.title,
    required this.dateTime,
    this.location,
    this.description,
    this.reminderMinutes,
  });

  Appointment copyWith({
    int? id,
    String? title,
    DateTime? dateTime,
    String? location,
    String? description,
    int? reminderMinutes,
  }) {
    return Appointment(
      id: id ?? this.id,
      title: title ?? this.title,
      dateTime: dateTime ?? this.dateTime,
      location: location ?? this.location,
      description: description ?? this.description,
      reminderMinutes: reminderMinutes ?? this.reminderMinutes,
    );
  }
}
