class CertificateModel {
  final String certificateId;
  final String courseName;
  final String studentName;
  final String issueDate;
  final bool verified;

  const CertificateModel({
    required this.certificateId,
    required this.courseName,
    required this.studentName,
    required this.issueDate,
    this.verified = true,
  });
}