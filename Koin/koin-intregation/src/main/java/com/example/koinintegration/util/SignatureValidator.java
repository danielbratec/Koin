package com.koin.security;

import org.apache.commons.codec.binary.Hex;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.nio.charset.StandardCharsets;

public class SignatureValidator {

    private static final String HMAC_SHA256 = "HmacSHA256";

    public static boolean isValid(String payload, String signature, String secretKey) {
        try {
            Mac hasher = Mac.getInstance(HMAC_SHA256);
            hasher.init(new SecretKeySpec(secretKey.getBytes(StandardCharsets.UTF_8), HMAC_SHA256));
            byte[] hash = hasher.doFinal(payload.getBytes(StandardCharsets.UTF_8));
            String expected = Hex.encodeHexString(hash);
            return expected.equalsIgnoreCase(signature);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
