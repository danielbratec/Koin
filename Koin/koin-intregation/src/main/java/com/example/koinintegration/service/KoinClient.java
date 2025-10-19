package com.example.koinintegration.service;

import com.example.koinintegration.dto.CreatePaymentRequest;
import com.example.koinintegration.dto.CreatePaymentResponse;
import org.springframework.stereotype.Service;
import org.springframework.web.reactive.function.client.WebClient;
import reactor.core.publisher.Mono;

@Service
public class KoinClient {

    private final WebClient webClient;

    public KoinClient(WebClient koinWebClient) {
        this.webClient = koinWebClient;
    }

    public Mono<CreatePaymentResponse> createPayment(CreatePaymentRequest req) {
        return webClient.post()
                .uri("/payment/orders")
                .bodyValue(req)
                .retrieve()
                .bodyToMono(CreatePaymentResponse.class);
    }
}
