package com.ecommerce.platform.config;

import com.ecommerce.platform.model.Product;
import com.ecommerce.platform.model.User;
import com.ecommerce.platform.repository.ProductRepository;
import com.ecommerce.platform.service.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;
import java.math.BigDecimal;
import java.util.Arrays;

@Component
@RequiredArgsConstructor
public class DataSeeder implements CommandLineRunner {

    private final ProductRepository productRepository;
    private final UserService userService;

    @Override
    public void run(String... args) {
        if (userService.findByEmail("admin@avrotide.com").isEmpty()) {
            userService.registerUser("Admin User", "admin@avrotide.com", "admin123", User.Role.ADMIN);
            System.out.println("Admin user seeded: admin@avrotide.com / admin123");
        }
        if (productRepository.count() == 0) {
            Product p1 = Product.builder()
                    .name("Smartphone X1")
                    .description("Latest model with advanced camera features.")
                    .price(new BigDecimal("999.99"))
                    .stock(50)
                    .category("Electronics")
                    .build();

            Product p2 = Product.builder()
                    .name("Laptop Pro 14")
                    .description("High performance laptop for professionals.")
                    .price(new BigDecimal("1499.50"))
                    .stock(20)
                    .category("Electronics")
                    .build();

            Product p3 = Product.builder()
                    .name("Wireless Earbuds")
                    .description("Crystal clear sound with noise cancellation.")
                    .price(new BigDecimal("129.99"))
                    .stock(100)
                    .category("Accessories")
                    .build();

            Product p4 = Product.builder()
                    .name("Canvas Backpack")
                    .description("Durable and stylish backpack for daily use.")
                    .price(new BigDecimal("49.00"))
                    .stock(150)
                    .category("Fashion")
                    .build();

            productRepository.saveAll(Arrays.asList(p1, p2, p3, p4));
            System.out.println("Initial product data seeded successfully.");
        }
    }
}
