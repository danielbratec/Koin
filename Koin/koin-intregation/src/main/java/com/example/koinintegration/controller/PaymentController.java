package com.example.koinintegration.controller;

import com.example.koinintegration.dto.CreatePaymentResponse;
import com.example.koinintegration.service.PaymentService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import reactor.core.publisher.Mono;

@RestController
@RequestMapping("/api/payments")
public class PaymentController {

    private final PaymentService service;

    public PaymentController(PaymentService service) {
        this.service = service;
    }

    @PostMapping("/{orderId}")
    public Mono<ResponseEntity<CreatePaymentResponse>> create(@PathVariable Long orderId) {
        return service.createPayment(orderId)
                .map(ResponseEntity::ok);
    }
}
