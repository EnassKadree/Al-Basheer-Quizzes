part of'functions.dart';


extension LoadImage on Functions
{
  Image? loadImage(String uri) {
    try {
      return Image.network(uri, width: 32,);
    } catch (e) {
      return null;
    }
  }
}