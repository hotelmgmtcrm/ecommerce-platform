package com.ecommerce.platform.service;

import com.ecommerce.platform.model.Order;
import com.ecommerce.platform.model.OrderItem;
import com.ecommerce.platform.model.Product;
import com.ecommerce.platform.model.User;
import com.ecommerce.platform.repository.OrderRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class OrderService {

    private final OrderRepository orderRepository;
    private final ProductService productService;

    public Order placeOrder(User user, String name, String email, String address, Map<Long, Integer> cartItems) {
        List<OrderItem> items = cartItems.entrySet().stream()
                .map(entry -> {
                    Product product = productService.getProductById(entry.getKey())
                            .orElseThrow(() -> new RuntimeException("Product not found: " + entry.getKey()));
                    return OrderItem.builder()
                            .product(product)
                            .quantity(entry.getValue())
                            .price(product.getPrice())
                            .build();
                })
                .collect(Collectors.toList());

        BigDecimal total = items.stream()
                .map(item -> item.getPrice().multiply(BigDecimal.valueOf(item.getQuantity())))
                .reduce(BigDecimal.ZERO, BigDecimal::add);

        Order order = Order.builder()
                .user(user)
                .customerName(name)
                .customerEmail(email)
                .shippingAddress(address)
                .totalAmount(total)
                .orderDate(LocalDateTime.now())
                .status(Order.Status.RECEIVED)
                .items(items)
                .build();

        return orderRepository.save(order);
    }

    public List<Order> getAllOrders() {
        return orderRepository.findAll();
    }

    public List<Order> getOrdersByUser(User user) {
        return orderRepository.findByUser(user);
    }

    public void updateOrderStatus(Long orderId, Order.Status status) {
        Order order = orderRepository.findById(orderId)
                .orElseThrow(() -> new RuntimeException("Order not found"));
        order.setStatus(status);
        orderRepository.save(order);
    }
}
