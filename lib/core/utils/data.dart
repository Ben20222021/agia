String getDay() {
  DateTime now = DateTime.now();
  int day = now.day;
  int month = now.month;
  String monthlitt;
  switch (month) {
    case 1:
      monthlitt = "Janvier";
      break;
    case 2:
      monthlitt = "Février";
      break;
    case 3:
      monthlitt = "Mars";
      break;
    case 4:
      monthlitt = "Avril";
      break;
    case 5:
      monthlitt = "Mai";
      break;
    case 6:
      monthlitt = "Juin";
      break;
    case 7:
      monthlitt = "Juillet";
      break;
    case 8:
      monthlitt = "Août";
      break;
    case 9:
      monthlitt = "Septembre";
      break;
    case 10:
      monthlitt = "Octobre";
      break;
    case 11:
      monthlitt = "Novembre";
      break;
    case 12:
      monthlitt = "Décembre";
      break;
    default:
      monthlitt = "";
  }
  return "$day $monthlitt";
}
