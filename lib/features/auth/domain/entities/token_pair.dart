// lib/features/auth/domain/entities/token_pair.dart
class TokenPair {
  final String accessToken;
  final String refreshToken;

  const TokenPair({
    required this.accessToken,
    required this.refreshToken,
  });
}
