class PenetrationEntry {
  final String penetrationId;
  final String photoImageId;
  String locationDescription;
  String fireRatedElementDescription;
  String elementThickness;
  String frl;
  String fireRatingSystem;
  String brand;
  String testReportNumber;
  String reportDate;
  String frlAchieved;
  String wrapLength;
  String sealantFilletSize;
  String coreHoleSize;
  String minimumSpacing;
  String certificationRequired;
  String notes;

  PenetrationEntry({
    required this.penetrationId,
    required this.photoImageId,
    this.locationDescription = '',
    this.fireRatedElementDescription = '',
    this.elementThickness = '',
    this.frl = '',
    this.fireRatingSystem = '',
    this.brand = '',
    this.testReportNumber = '',
    this.reportDate = '',
    this.frlAchieved = '',
    this.wrapLength = '',
    this.sealantFilletSize = '',
    this.coreHoleSize = '',
    this.minimumSpacing = '',
    this.certificationRequired = '',
    this.notes = '',
  });
}

class RegisterProject {
  String siteAddress;
  String jobNumber;
  DateTime date;
  int unitPenos;
  int floorPenos;
  int riserPenos;
  int wallPenos;
  List<PenetrationEntry> entries;

  RegisterProject({
    required this.siteAddress,
    required this.jobNumber,
    required this.date,
    this.unitPenos = 0,
    this.floorPenos = 0,
    this.riserPenos = 0,
    this.wallPenos = 0,
    List<PenetrationEntry>? entries,
  }) : entries = entries ?? [];

  void generateEntries() {
    entries.clear();
    int id = 1;

    for (int i = 1; i <= unitPenos; i++) {
      entries.add(PenetrationEntry(
        penetrationId: '$id',
        photoImageId: 'U$i',
      ));
      id++;
    }
    for (int i = 1; i <= floorPenos; i++) {
      entries.add(PenetrationEntry(
        penetrationId: '$id',
        photoImageId: 'F$i',
      ));
      id++;
    }
    for (int i = 1; i <= riserPenos; i++) {
      entries.add(PenetrationEntry(
        penetrationId: '$id',
        photoImageId: 'R$i',
      ));
      id++;
    }
    for (int i = 1; i <= wallPenos; i++) {
      entries.add(PenetrationEntry(
        penetrationId: '$id',
        photoImageId: 'W$i',
      ));
      id++;
    }
  }

  int get totalPenos => unitPenos + floorPenos + riserPenos + wallPenos;
}
