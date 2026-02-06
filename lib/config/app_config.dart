enum NumberOfItems{
  twoItems,
  manyItems,
}

class AppConfig{
  static NumberOfItems numberOfItems = NumberOfItems.manyItems;

  static const String mock1 = 'https://api.mocklets.com/p26/mock1';
  static const String mock2 = 'https://api.mocklets.com/p26/mock2';

  static String get ApiUrl{
    switch(numberOfItems){
      case NumberOfItems.twoItems:
        return mock1;
      case NumberOfItems.manyItems:
        return mock2;
      }
  }
}