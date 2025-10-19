package com.koin.controller;

import com.koin.security.SignatureValidator;
import com.koin.service.PaymentService;
import org.junit.jupiter.api.*;
import org.mockito.*;
import org.springframework.http.ResponseEntity;

import static org.mockito.Mockito.*;
import static org.junit.jupiter.api.Assertions.*;

class WebHookControllerTest {

    @InjectMocks
    private WebHookController controller;

    @Mock
    private PaymentService paymentService;

    @BeforeEach
    void init() {
        MockitoAnnotations.openMocks(this);
    }

    @Test
    void shouldAcceptValidSignature() {
        String payload = "{\"order\":\"ORD-KOIN-001\",\"status\":\"PAID\"}";
        String signature = "abc123"; // simulada
        String secret = "test_secret";

        mockStatic(SignatureValidator.class);
        when(SignatureValidator.isValid(payload, signature, secret)).thenReturn(true);

        ResponseEntity<String> response = controller.receiveWebhook(signature, payload);

        assertEquals(200, response.getStatusCodeValue());
        verify(paymentService, times(1)).updatePaymentStatus(any());
    }

    @Test
    void shouldRejectInvalidSignature() {
        String payload = "{\"order\":\"ORD-KOIN-001\"}";
        String signature = "invalid";

        mockStatic(SignatureValidator.class);
        when(SignatureValidator.isValid(anyString(), anyString(), anyString())).thenReturn(false);

        ResponseEntity<String> response = controller.receiveWebhook(signature, payload);

        assertEquals(401, response.getStatusCodeValue());
        verify(paymentService, never()).updatePaymentStatus(any());
    }
}
