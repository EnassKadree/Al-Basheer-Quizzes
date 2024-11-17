class EndPoint 
{
  // BASE URL
  static const String baseUrl = 'https://tamshiyah.com/api/';
  // AUTH
  static const String smsSend = 'send/sms/customer';
  static const String login = 'login/customer';

  // CONSULTING
  // CONSULTING -> country
  static const String countries = 'customer/consultants/countries';
  // CONSULTING -> consulting people
  static const String consultants = 'customer/consultants';
  static const String availableTimeAndDate = 'customer/consultants';

  // APPOINTMENTS
  static const String appointments = 'customer/sessions/get-all';

  // OTHER
  static const String domainName = 'tamshiyah.com';
}
