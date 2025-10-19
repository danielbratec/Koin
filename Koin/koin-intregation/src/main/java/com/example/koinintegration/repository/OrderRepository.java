package com.example.koinintegration.repository;

import com.example.koinintegration.entity.Order;
import org.springframework.data.jpa.repository.JpaRepository;

public interface OrderRepository extends JpaRepository<Order, Long> {
    Order findByOrderReference(String ref);
}
