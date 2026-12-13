package com.classroom.ksh.service;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.time.LocalDateTime;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.classroom.ksh.entity.RememberToken;
import com.classroom.ksh.model.LoginModel;
import com.classroom.ksh.model.UsersModel;
import com.classroom.ksh.repository.RememberTokenRepository;
import com.classroom.ksh.service.interfaces.LoginServiceInterface;
import com.classroom.ksh.service.interfaces.UsersServiceInterface;

@Service
public class RememberMeService {

    private static final String COOKIE_NAME = "AUDITORIA_REMEMBER";

    private static final int REMEMBER_DAYS = 30;

    private static final int SELECTOR_BYTES = 16;
    private static final int VALIDATOR_BYTES = 32;

    private final SecureRandom secureRandom = new SecureRandom();

    @Autowired
    private RememberTokenRepository rememberTokenRepository;

    @Autowired
    private UsersServiceInterface userService;

    @Autowired
    private LoginServiceInterface loginService;


    // --------------------------------------------------
    // 1. Handle a successful manual login
    // --------------------------------------------------

    @Transactional
    public void rememberLogin(
            String userId,
            boolean rememberMe,
            HttpServletRequest request,
            HttpServletResponse response) {

        // Remove any previous remember-me token from this browser.
        revokeCurrentToken(request, response);

        if (!rememberMe) {
            return;
        }

        rememberTokenRepository.deleteExpiredTokens();

        createNewToken(userId, request, response);
    }


    // --------------------------------------------------
    // 2. Generate and save a new persistent token
    // --------------------------------------------------

    private void createNewToken(
            String userId,
            HttpServletRequest request,
            HttpServletResponse response) {

        String selector = generateRandomHex(SELECTOR_BYTES);
        String validator = generateRandomHex(VALIDATOR_BYTES);

        String tokenHash = hashToken(validator);

        LocalDateTime expiration =
                LocalDateTime.now().plusDays(REMEMBER_DAYS);

        RememberToken token = new RememberToken();

        token.setTokenId(selector);
        token.setUserId(userId);
        token.setTokenHash(tokenHash);
        token.setExpiresAt(expiration);
        token.setCreatedAt(LocalDateTime.now());

        rememberTokenRepository.save(token);

        // The browser receives the original validator, not its hash.
        String cookieValue = selector + ":" + validator;

        addRememberCookie(
                request,
                response,
                cookieValue,
                REMEMBER_DAYS * 24 * 60 * 60
        );
    }


    // --------------------------------------------------
    // 3. Automatically authenticate using the cookie
    // --------------------------------------------------

    @Transactional
    public LoginModel autoLogin(
            HttpServletRequest request,
            HttpServletResponse response) {

        String cookieValue = getRememberCookie(request);

        if (cookieValue == null) {
            return null;
        }

        int separator = cookieValue.indexOf(':');

        if (separator <= 0 || separator == cookieValue.length() - 1) {
            clearRememberCookie(request, response);
            return null;
        }

        String selector = cookieValue.substring(0, separator);
        String validator = cookieValue.substring(separator + 1);

        // Our selector must be 32 hexadecimal characters.
        if (!selector.matches("[a-fA-F0-9]{32}")
                || !validator.matches("[a-fA-F0-9]{64}")) {

            clearRememberCookie(request, response);
            return null;
        }

        RememberToken token =
                rememberTokenRepository.findByTokenId(selector);

        if (token == null) {
            clearRememberCookie(request, response);
            return null;
        }

        // Check expiration.
        if (token.getExpiresAt().isBefore(LocalDateTime.now())) {

            rememberTokenRepository.delete(token);

            clearRememberCookie(request, response);
            return null;
        }

        // Verify the validator against its stored hash.
        String submittedHash = hashToken(validator);

        boolean validToken = MessageDigest.isEqual(
                submittedHash.getBytes(StandardCharsets.UTF_8),
                token.getTokenHash().getBytes(StandardCharsets.UTF_8)
        );

        if (!validToken) {
            // Do not accept a token that doesn't match its database record.
            clearRememberCookie(request, response);
            return null;
        }

        String userId = token.getUserId();

        // Retrieve the account.
        UsersModel user = userService.getByUserId(userId);

        // Do not restore removed, suspended or unverified accounts.
        if (user == null
                || Boolean.TRUE.equals(user.getIsRemoved())
                || Boolean.TRUE.equals(user.getIsSuspended())
                || !Boolean.TRUE.equals(user.getEmailVerified())) {

            rememberTokenRepository.delete(token);

            clearRememberCookie(request, response);
            return null;
        }

        // Retrieve the LoginModel used by the existing application.
        LoginModel login = loginService.findByEmail(user.getEmail());

        if (login == null) {
            rememberTokenRepository.delete(token);

            clearRememberCookie(request, response);
            return null;
        }

        // Rotate the token after successful authentication.
        rememberTokenRepository.delete(token);

        createNewToken(userId, request, response);

        return login;
    }


    // --------------------------------------------------
    // 4. Revoke the token currently held by this browser
    // --------------------------------------------------

    @Transactional
    public void revokeCurrentToken(
            HttpServletRequest request,
            HttpServletResponse response) {

        String cookieValue = getRememberCookie(request);

        if (cookieValue != null) {

            int separator = cookieValue.indexOf(':');

            if (separator > 0) {

                String selector = cookieValue.substring(0, separator);

                if (selector.matches("[a-fA-F0-9]{32}")) {
                    rememberTokenRepository.deleteByTokenId(selector);
                }
            }
        }

        clearRememberCookie(request, response);
    }


    // --------------------------------------------------
    // 5. Revoke all persistent tokens for a user
    // --------------------------------------------------

    @Transactional
    public void revokeAllTokens(String userId) {

        rememberTokenRepository.deleteByUserId(userId);
    }


    // --------------------------------------------------
    // 6. Cookie helper methods
    // --------------------------------------------------

    private String getRememberCookie(HttpServletRequest request) {

        Cookie[] cookies = request.getCookies();

        if (cookies == null) {
            return null;
        }

        for (Cookie cookie : cookies) {

            if (COOKIE_NAME.equals(cookie.getName())) {
                return cookie.getValue();
            }
        }

        return null;
    }


    private void addRememberCookie(
            HttpServletRequest request,
            HttpServletResponse response,
            String value,
            int maxAge) {

        String path = request.getContextPath();

        if (path == null || path.isEmpty()) {
            path = "/";
        }

        StringBuilder cookie = new StringBuilder();

        cookie.append(COOKIE_NAME)
              .append("=")
              .append(value)
              .append("; Path=")
              .append(path)
              .append("; Max-Age=")
              .append(maxAge)
              .append("; HttpOnly")
              .append("; SameSite=Lax");

        if (request.isSecure()) {
            cookie.append("; Secure");
        }

        response.addHeader("Set-Cookie", cookie.toString());
    }


    private void clearRememberCookie(
            HttpServletRequest request,
            HttpServletResponse response) {

        String path = request.getContextPath();

        if (path == null || path.isEmpty()) {
            path = "/";
        }

        StringBuilder cookie = new StringBuilder();

        cookie.append(COOKIE_NAME)
              .append("=")
              .append("; Path=")
              .append(path)
              .append("; Max-Age=0")
              .append("; HttpOnly")
              .append("; SameSite=Lax");

        if (request.isSecure()) {
            cookie.append("; Secure");
        }

        response.addHeader("Set-Cookie", cookie.toString());
    }


    // --------------------------------------------------
    // 7. Generate random hexadecimal strings
    // --------------------------------------------------

    private String generateRandomHex(int byteLength) {

        byte[] randomBytes = new byte[byteLength];

        secureRandom.nextBytes(randomBytes);

        StringBuilder hex = new StringBuilder();

        for (byte b : randomBytes) {
            hex.append(String.format("%02x", b & 0xff));
        }

        return hex.toString();
    }


    // --------------------------------------------------
    // 8. SHA-256 hashing
    // --------------------------------------------------

    private String hashToken(String token) {

        try {

            MessageDigest digest = MessageDigest.getInstance("SHA-256");

            byte[] hash = digest.digest(
                    token.getBytes(StandardCharsets.UTF_8)
            );

            StringBuilder hex = new StringBuilder();

            for (byte b : hash) {
                hex.append(String.format("%02x", b & 0xff));
            }

            return hex.toString();

        } catch (NoSuchAlgorithmException e) {

            throw new IllegalStateException(
                    "SHA-256 algorithm is unavailable.", e
            );
        }
    }
}