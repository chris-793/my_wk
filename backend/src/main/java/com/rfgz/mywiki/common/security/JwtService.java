package com.rfgz.mywiki.common.security;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.io.Decoders;
import io.jsonwebtoken.security.Keys;
import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.Date;
import javax.crypto.SecretKey;
import org.springframework.stereotype.Service;
import org.springframework.util.StringUtils;

@Service
public class JwtService {

    private final JwtProperties jwtProperties;

    public JwtService(JwtProperties jwtProperties) {
        this.jwtProperties = jwtProperties;
    }

    public String generateAccessToken(SecurityUserDetails userDetails, String tokenId) {
        Instant now = Instant.now();
        Instant expireAt = now.plus(jwtProperties.getExpirationMinutes(), ChronoUnit.MINUTES);
        return Jwts.builder()
            .id(tokenId)
            .subject(userDetails.getUsername())
            .claim("uid", userDetails.getId())
            .claim("tokenType", "access")
            .issuedAt(Date.from(now))
            .expiration(Date.from(expireAt))
            .signWith(getSigningKey())
            .compact();
    }

    public String generateRefreshToken(SecurityUserDetails userDetails, String tokenId) {
        Instant now = Instant.now();
        Instant expireAt = now.plus(jwtProperties.getRefreshExpirationDays(), ChronoUnit.DAYS);
        return Jwts.builder()
            .id(tokenId)
            .subject(userDetails.getUsername())
            .claim("uid", userDetails.getId())
            .claim("tokenType", "refresh")
            .issuedAt(Date.from(now))
            .expiration(Date.from(expireAt))
            .signWith(getSigningKey())
            .compact();
    }

    public String extractUsername(String token) {
        return extractAllClaims(token).getSubject();
    }

    public String extractTokenId(String token) {
        return extractAllClaims(token).getId();
    }

    public String extractTokenType(String token) {
        return extractAllClaims(token).get("tokenType", String.class);
    }

    public Instant extractExpiration(String token) {
        return extractAllClaims(token).getExpiration().toInstant();
    }

    public boolean isTokenValid(String token, SecurityUserDetails userDetails, String expectedTokenType) {
        Claims claims = extractAllClaims(token);
        String username = claims.getSubject();
        return StringUtils.hasText(username)
            && username.equals(userDetails.getUsername())
            && expectedTokenType.equals(claims.get("tokenType", String.class))
            && !claims.getExpiration().before(new Date());
    }

    public Claims parseClaims(String token) {
        return extractAllClaims(token);
    }

    private Claims extractAllClaims(String token) {
        return Jwts.parser()
            .verifyWith(getSigningKey())
            .build()
            .parseSignedClaims(token)
            .getPayload();
    }

    private SecretKey getSigningKey() {
        String secret = jwtProperties.getSecret();
        byte[] keyBytes;
        if (secret.matches("^[A-Za-z0-9+/=]+$") && secret.length() % 4 == 0) {
            try {
                keyBytes = Decoders.BASE64.decode(secret);
                return Keys.hmacShaKeyFor(keyBytes);
            } catch (IllegalArgumentException ignored) {
            }
        }
        keyBytes = secret.getBytes(StandardCharsets.UTF_8);
        return Keys.hmacShaKeyFor(keyBytes);
    }
}
