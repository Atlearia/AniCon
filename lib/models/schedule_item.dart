class ScheduleItem {
  ScheduleItem({
    required this.title,
    required this.time,
    required this.location,
    this.remind = true,
  });

  final String title;
  final String time;
  final String location;
  bool remind;
}