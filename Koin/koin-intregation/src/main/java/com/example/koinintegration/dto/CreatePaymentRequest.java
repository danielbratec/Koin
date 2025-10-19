package com.example.koinintegration.dto;

import com.example.koinintegration.entity.Order;
import lombok.Data;
import java.util.List;

@Data
public class CreatePaymentRequest {
    private String referenceId;
    private Long amount;
    private String currency = "BRL";
    private PayerDTO payer;
    private List<ItemDTO> items;

    public static CreatePaymentRequest fromOrder(Order order) {
        CreatePaymentRequest req = new CreatePaymentRequest();
        req.setReferenceId(order.getOrderReference());
        req.setAmount(order.getTotalAmountCents());
        req.setCurrency(order.getCurrency());
        return req;
    }
}
