package com.ecommerce.platform.service;

import com.ecommerce.platform.model.Product;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.math.BigDecimal;
import java.util.*;

@Service
@RequiredArgsConstructor
public class CartService {

    private static final String CART_SESSION_KEY = "current_cart";

    @SuppressWarnings("unchecked")
    public Map<Long, Integer> getCart(HttpSession session) {
        Map<Long, Integer> cart = (Map<Long, Integer>) session.getAttribute(CART_SESSION_KEY);
        if (cart == null) {
            cart = new HashMap<>();
            session.setAttribute(CART_SESSION_KEY, cart);
        }
        return cart;
    }

    public void addToCart(HttpSession session, Long productId) {
        Map<Long, Integer> cart = getCart(session);
        cart.put(productId, cart.getOrDefault(productId, 0) + 1);
    }

    public void removeFromCart(HttpSession session, Long productId) {
        Map<Long, Integer> cart = getCart(session);
        cart.remove(productId);
    }

    public void clearCart(HttpSession session) {
        session.setAttribute(CART_SESSION_KEY, new HashMap<Long, Integer>());
    }

    public BigDecimal calculateTotal(HttpSession session, ProductService productService) {
        Map<Long, Integer> cart = getCart(session);
        BigDecimal total = BigDecimal.ZERO;
        for (Map.Entry<Long, Integer> entry : cart.entrySet()) {
            BigDecimal price = productService.getProductById(entry.getKey())
                    .map(Product::getPrice)
                    .orElse(BigDecimal.ZERO);
            total = total.add(price.multiply(BigDecimal.valueOf(entry.getValue())));
        }
        return total;
    }
}
