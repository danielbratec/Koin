package com.koin.service;

import com.koin.model.PaymentRequest;
import com.koin.model.PaymentResponse;
import org.junit.jupiter.api.*;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;
import static org.mockito.Mockito.*;
import static org.junit.jupiter.api.Assertions.*;

class PaymentServiceTest {

    @Mock
    private KoinApiClient apiClient;

    @InjectMocks
    private PaymentService paymentService;

    @BeforeEach
    void setUp() {
        MockitoAnnotations.openMocks(this);
    }

    @Test
    void shouldCreatePaymentSuccessfully() {
        PaymentRequest request = new PaymentRequest("ORD-KOIN-001", 2499.00);
        PaymentResponse response = new PaymentResponse("koin_001", "CREATED");

        when(apiClient.createPayment(request)).thenReturn(response);

        PaymentResponse result = paymentService.createPayment(request);

        assertNotNull(result);
        assertEquals("CREATED", result.getStatus());
        verify(apiClient, times(1)).createPayment(request);
    }

    @Test
    void shouldHandleApiErrorGracefully() {
        PaymentRequest request = new PaymentRequest("ORD-KOIN-002", 1999.00);
        when(apiClient.createPayment(request)).thenThrow(new RuntimeException("API error"));

        assertThrows(RuntimeException.class, () -> paymentService.createPayment(request));
    }
}
