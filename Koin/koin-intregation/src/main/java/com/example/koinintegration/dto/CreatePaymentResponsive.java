package com.example.koinintegration.dto;

import lombok.Data;

@Data
public class CreatePaymentResponse {
    private String id;
    private String status;
    private String referenceId;
    private String redirectUrl;
}
