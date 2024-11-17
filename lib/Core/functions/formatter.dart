part of 'functions.dart';

extension Formatter on  Functions
{
  String formatPrice(String? price) 
  {
    if(price != null)
    {
      if (price.contains('.') && price.split('.')[1] == '00') 
      {
      return price.split('.')[0];
      }
    }
    return price ?? '0';
  }

  String formatHours(String? sessionTime) 
  {
    if(sessionTime != null)
    {
      List<String> timeParts = sessionTime.split(':');
    
      int hours = int.parse(timeParts[0]);
      int minutes = int.parse(timeParts[1]);

      if (hours >= 1) {
        int totalMinutes = (hours * 60) + minutes;
        return "$totalMinutes";
      }
      
      return "$minutes";
    }
    return '0';
  }

  String formatDate(String? dateString) 
  {
    if(dateString == null) return '';
    DateTime parsedDate = DateTime.parse(dateString);

    String monthName = DateFormat.MMMM().format(parsedDate); 
    String dayNumber = DateFormat.d().format(parsedDate);    

    return '$dayNumber  $monthName';
  }
}
