package com.example.koinintegration.repository;

import com.example.koinintegration.entity.KoinPayment;
import org.springframework.data.jpa.repository.JpaRepository;

public interface KoinPaymentRepository extends JpaRepository<KoinPayment, Long> { }
