

class SliderModel {
  final String image;

  SliderModel({required this.image});

  factory SliderModel.fromJson(Map<String, dynamic> json) {
    return SliderModel(
      image: json['image'],
    );
  }
}

class DataModel {
  final List<SliderModel> sliders;

  DataModel({required this.sliders});

  factory DataModel.fromJson(Map<String, dynamic> json) {
    return DataModel(
      sliders: List<SliderModel>.from(
        json['sliders'].map((x) => SliderModel.fromJson(x)),
      ),
    );
  }
}

class ApiResponse {
  final DataModel data;
  final String message;
  final List<dynamic> error;
  final int status;

  ApiResponse({
    required this.data,
    required this.message,
    required this.error,
    required this.status,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      data: DataModel.fromJson(json['data']),
      message: json['message'],
      error: json['error'],
      status: json['status'],
    );
  }
}