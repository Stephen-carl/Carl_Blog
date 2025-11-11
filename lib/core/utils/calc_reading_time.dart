int calulateReadingTime(String content){
  // i have to create my custom way of separately the words
  // then get the lenght of the result which is usually a list
  final words = content.split(RegExp(r'\s+'));

  final readingTime = words.length / 250; // 250 being the average reading time for a person

  return readingTime.ceil();

}