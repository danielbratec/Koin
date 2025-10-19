package com.example.koinintegration.entity;

import jakarta.persistence.*;
import lombok.Data;

@Data
@Entity
@Table(name = "orders")
public class Order {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(unique = true)
    private String orderReference;

    private Long totalAmountCents;
    private String currency = "BRL";
    private String status = "PENDING";

    @ManyToOne
    private Customer customer;
}
