package com.example.koinintegration.service;

import com.example.koinintegration.repository.KoinPaymentRepository;
import org.springframework.stereotype.Service;

@Service
public class WebhookService {

    private final KoinPaymentRepository repo;

    public WebhookService(KoinPaymentRepository repo) {
        this.repo = repo;
    }

    public void process(String payload, String signature) {
        // Aqui você pode validar assinatura e atualizar status
        System.out.println("Webhook recebido: " + payload);
    }
}
