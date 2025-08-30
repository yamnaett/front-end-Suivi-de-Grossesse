import 'package:flutter/foundation.dart';
import 'package:pregnancytrackerapp/models/appointment_model.dart';

class AppointmentService {
  AppointmentService._privateConstructor();
  static final AppointmentService _instance =
      AppointmentService._privateConstructor();
  factory AppointmentService() => _instance;

  final ValueNotifier<List<Appointment>> appointments =
      ValueNotifier<List<Appointment>>([]);
  int _nextId = 1;

  Future<List<Appointment>> getAll() async => appointments.value;

  Future<void> add(Appointment appointment) async {
    final newAppt = appointment.copyWith(id: _nextId++);
    final list = [...appointments.value, newAppt];
    list.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    appointments.value = list;
  }

  Future<void> update(Appointment appointment) async {
    final list = appointments.value
        .map((e) => e.id == appointment.id ? appointment : e)
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
    appointments.value = list;
  }

  Future<void> delete(int id) async {
    appointments.value = appointments.value.where((e) => e.id != id).toList();
  }
}
