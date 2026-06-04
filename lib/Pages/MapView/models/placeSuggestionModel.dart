class PlaceSuggestionModel {
  final String description;
  final String placeId;

  PlaceSuggestionModel({
    required this.description,
    required this.placeId,
  });

  factory PlaceSuggestionModel.fromMap(Map<String, dynamic> map) {
    return PlaceSuggestionModel(
      description: map['description'],
      placeId: map['place_id'],
    );
  }
}