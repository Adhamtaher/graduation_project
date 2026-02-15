abstract class DoctorsEvent{}

class GetDoctors extends DoctorsEvent{}

class SearchDoctors extends DoctorsEvent{
  final String name;
  SearchDoctors(this.name);
}

class FilterDoctors extends DoctorsEvent{
  final int specialization;
  FilterDoctors(this.specialization);
}