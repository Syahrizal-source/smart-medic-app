class Prescription {
  final int id;
  final String patient;
  final String medicine;
  final String dosage;
  final String createdAt;

  Prescription({
    required this.id,
    required this.patient,
    required this.medicine,
    required this.dosage,
    required this.createdAt,
  });

  factory Prescription.fromJson(Map<String, dynamic> json) => Prescription(
    id: int.parse(json['id'].toString()),
    patient: json['patient'],
    medicine: json['medicine'],
    dosage: json['dosage'],
    createdAt: json['created_at'],
  );
}
