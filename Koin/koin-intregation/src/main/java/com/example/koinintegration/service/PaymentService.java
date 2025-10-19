package com.example.koinintegration.service;

import com.example.koinintegration.dto.CreatePaymentRequest;
import com.example.koinintegration.dto.CreatePaymentResponse;
import com.example.koinintegration.entity.KoinPayment;
import com.example.koinintegration.entity.Order;
import com.example.koinintegration.repository.KoinPaymentRepository;
import com.example.koinintegration.repository.OrderRepository;
import org.springframework.stereotype.Service;
import reactor.core.publisher.Mono;

@Service
public class PaymentService {

    private final KoinClient client;
    private final OrderRepository orderRepo;
    private final KoinPaymentRepository koinRepo;

    public PaymentService(KoinClient client, OrderRepository orderRepo, KoinPaymentRepository koinRepo) {
        this.client = client;
        this.orderRepo = orderRepo;
        this.koinRepo = koinRepo;
    }

    public Mono<CreatePaymentResponse> createPayment(Long orderId) {
        Order order = orderRepo.findById(orderId).orElseThrow();
        CreatePaymentRequest req = CreatePaymentRequest.fromOrder(order);
        return client.createPayment(req)
                .doOnNext(resp -> {
                    KoinPayment p = new KoinPayment();
                    p.setOrder(order);
                    p.setKoinPaymentId(resp.getId());
                    p.setReferenceId(resp.getReferenceId());
                    p.setStatus(resp.getStatus());
                    p.setRawResponse(resp.toString());
                    koinRepo.save(p);
                });
    }
}
