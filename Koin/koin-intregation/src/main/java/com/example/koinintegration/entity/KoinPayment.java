package com.example.koinintegration.entity;

import jakarta.persistence.*;
import lombok.Data;

@Data
@Entity
@Table(name = "koin_payments")
public class KoinPayment {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String koinPaymentId;
    private String referenceId;
    private String transactionId;
    private String status;

    @ManyToOne
    private Order order;

    @Lob
    private String rawResponse;
}
