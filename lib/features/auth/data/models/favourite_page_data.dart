final Map<String, int> mainCategories = {
  "tourism": 6, // hotel, museum, attraction, apartment, aquarium, camp_site
  "amenity":
      8, // restaurant, cafe, atm, bank, pharmacy, parking, theatre, nightclub
  "shop": 4, // supermarket, clothes, bakery
  "natural": 3, // beach, ridge, peak
};

final List<Map<String, String>> subCategories = [
  // tourism
  {"name": "hotel", "parent": "tourism"},
  {"name": "museum", "parent": "tourism"},
  {"name": "attraction", "parent": "tourism"},
  {"name": "apartment", "parent": "tourism"},
  {"name": "aquarium", "parent": "tourism"},
  {"name": "camp_site", "parent": "tourism"},

  // amenity
  {"name": "restaurant", "parent": "amenity"},
  {"name": "cafe", "parent": "amenity"},
  {"name": "atm", "parent": "amenity"},
  {"name": "bank", "parent": "amenity"},
  {"name": "pharmacy", "parent": "amenity"},
  {"name": "parking", "parent": "amenity"},
  {"name": "theatre", "parent": "amenity"},
  {"name": "nightclub", "parent": "amenity"},

  // shop
  {"name": "supermarket", "parent": "shop"},
  {"name": "clothes", "parent": "shop"},
  {"name": "bakery", "parent": "shop"},
  {"name": "mall", "parent": "shop"},

  // natural
  {"name": "beach", "parent": "natural"},
  {"name": "ridge", "parent": "natural"},
  {"name": "peak", "parent": "natural"},
];
