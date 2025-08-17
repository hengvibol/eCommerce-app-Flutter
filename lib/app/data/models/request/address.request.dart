class AddressRequest {
  String? line1;
  String? line2;
  String? city;
  String? state;
  String? county;
  String? postalCode;
  double? longitude;
  double? latitude;

  AddressRequest(
      {this.line1,
        this.line2,
        this.city,
        this.state,
        this.county,
        this.postalCode,
        this.longitude,
        this.latitude});

  AddressRequest.fromJson(Map<String, dynamic> json) {
    line1 = json['line1'];
    line2 = json['line2'];
    city = json['city'];
    state = json['state'];
    county = json['county'];
    postalCode = json['postal_code'];
    longitude = json['longitude'];
    latitude = json['latitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['line1'] = this.line1;
    data['line2'] = this.line2;
    data['city'] = this.city;
    data['state'] = this.state;
    data['county'] = this.county;
    data['postal_code'] = this.postalCode;
    data['longitude'] = this.longitude;
    data['latitude'] = this.latitude;
    return data;
  }
}
