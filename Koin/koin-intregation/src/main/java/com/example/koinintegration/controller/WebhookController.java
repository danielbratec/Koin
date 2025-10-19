package com.example.koinintegration.controller;

import com.example.koinintegration.service.WebhookService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/webhook/koin")
public class WebhookController {

    private final WebhookService service;

    public WebhookController(WebhookService service) {
        this.service = service;
    }

    @PostMapping
    public ResponseEntity<String> handle(@RequestBody String payload,
                                         @RequestHeader(value = "X-Koin-Signature", required = false) String signature) {
        service.process(payload, signature);
        return ResponseEntity.ok("ok");
    }
}
