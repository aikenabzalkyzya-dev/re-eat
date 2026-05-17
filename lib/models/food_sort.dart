enum FoodSort { nearest, priceLow, priceHigh, bestDiscount }

extension FoodSortLabel on FoodSort {
  String get label => switch (this) {
        FoodSort.nearest => 'Nearest',
        FoodSort.priceLow => 'Price: Low to High',
        FoodSort.priceHigh => 'Price: High to Low',
        FoodSort.bestDiscount => 'Best Discount',
      };
}
