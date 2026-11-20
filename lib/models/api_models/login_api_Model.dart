class TokenModel {
  final String accessToken;
  final String refreshToken;
  final String tokenType;

  TokenModel({
    required this.accessToken,
    required this.refreshToken,
    required this.tokenType,
  });

  factory TokenModel.fromJson(Map<String, dynamic> json) {
    final accessToken = json['access_token'];
    final refreshToken = json['refresh_token'];
    final tokenType = json['token_type'];

    // Validation: Tokens lazmi valid non-empty Strings hone chahiye
    if (accessToken is! String || accessToken.trim().isEmpty) {
      throw const FormatException("Invalid or missing 'access_token'");
    }
    if (refreshToken is! String || refreshToken.trim().isEmpty) {
      throw const FormatException("Invalid or missing 'refresh_token'");
    }

    return TokenModel(
      accessToken: accessToken,
      refreshToken: refreshToken,
      tokenType: (tokenType is String && tokenType.trim().isNotEmpty)
          ? tokenType
          : 'bearer',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'refresh_token': refreshToken,
      'token_type': tokenType,
    };
  }
}

// 2. UPPER MODEL (Main Login Response ke liye)
class LoginResponseModel {
  final String id;
  final String email;
  final TokenModel token;

  LoginResponseModel({
    required this.id,
    required this.email,
    required this.token,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final email = json['email'];
    final tokenData = json['token'];

    // Validation checks
    if (id is! String || id.trim().isEmpty) {
      throw const FormatException("Invalid or missing user 'id'");
    }
    if (email is! String || !email.contains('@')) {
      throw const FormatException("Invalid or missing user 'email'");
    }
    if (tokenData is! Map<String, dynamic>) {
      throw const FormatException("Invalid or missing 'token' object");
    }

    return LoginResponseModel(
      id: id.trim(),
      email: email.trim().toLowerCase(),
      token: TokenModel.fromJson(tokenData), // Lower model ko call kiya
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'token': token.toJson(),
    };
  }
}