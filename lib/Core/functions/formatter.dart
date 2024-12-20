part of 'functions.dart';

extension Formatter on  Functions
{
  String formatSeconds(int seconds) 
  {
    int minutes = seconds ~/ 60; 
    int remainingSeconds = seconds % 60; 

    String formattedTime = [
      minutes.toString().padLeft(2, '0'),
      remainingSeconds.toString().padLeft(2, '0'),
    ].join(':');

    return formattedTime;
  }

  String formatLatex(String content) 
  {
    Map<String, String> replacements = {
      r'\!': '', 
      r'\exponentialE': 'e', 
      r'\left': '',
      r'\right': '', 
      r'\left\vert': '|', 
      r'\right\vert': '|',
      r'\imaginaryI': ' i'
    };

    if (content.startsWith(r'\displaylines{') && content.endsWith('}')) 
    {
      content = content.substring(14, content.length - 1);
    }

    replacements.forEach((key, value) {
      content = content.replaceAll(key, value);
    });

    return content;
  }
}
