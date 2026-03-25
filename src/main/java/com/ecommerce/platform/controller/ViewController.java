package com.ecommerce.platform.controller;

import com.ecommerce.platform.model.Product;
import com.ecommerce.platform.model.User;
import com.ecommerce.platform.service.CartService;
import com.ecommerce.platform.service.OrderService;
import com.ecommerce.platform.service.ProductService;
import com.ecommerce.platform.service.UserService;
import jakarta.servlet.http.HttpSession;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@Controller
@RequiredArgsConstructor
public class ViewController {

    private final ProductService productService;
    private final CartService cartService;
    private final OrderService orderService;
    private final UserService userService;

    @GetMapping("/login")
    public String login() {
        return "login";
    }

    @GetMapping("/register")
    public String register() {
        return "register";
    }

    @PostMapping("/register")
    public String registerUser(@RequestParam("fullName") String name, @RequestParam String email, @RequestParam String password) {
        userService.registerUser(name, email, password, User.Role.USER);
        return "redirect:/login";
    }

    @GetMapping("/")
    public String index() {
        return "index";
    }

    @GetMapping("/shop")
    public String shop(Model model) {
        model.addAttribute("products", productService.getAllProducts());
        return "products";
    }

    @GetMapping("/add-to-cart/{id}")
    public String addToCart(@PathVariable Long id, HttpSession session) {
        cartService.addToCart(session, id);
        return "redirect:/shop";
    }

    @GetMapping("/cart")
    public String cart(HttpSession session, Model model) {
        Map<Long, Integer> cart = cartService.getCart(session);
        List<Map<String, Object>> items = new ArrayList<>();
        for (Map.Entry<Long, Integer> entry : cart.entrySet()) {
            productService.getProductById(entry.getKey()).ifPresent(p -> {
                Map<String, Object> item = Map.of(
                    "product", p,
                    "quantity", entry.getValue(),
                    "total", p.getPrice().multiply(BigDecimal.valueOf(entry.getValue()))
                );
                items.add(item);
            });
        }
        model.addAttribute("cartItems", items);
        model.addAttribute("total", cartService.calculateTotal(session, productService));
        return "cart";
    }

    @GetMapping("/checkout")
    public String checkout(HttpSession session, Model model) {
        model.addAttribute("total", cartService.calculateTotal(session, productService));
        return "checkout";
    }

    @PostMapping("/place-order")
    public String placeOrder(
            @AuthenticationPrincipal UserDetails userDetails,
            @RequestParam String name,
            @RequestParam String email,
            @RequestParam String address,
            HttpSession session,
            Model model) {
        Map<Long, Integer> cart = cartService.getCart(session);
        if (cart.isEmpty()) return "redirect:/shop";

        User user = null;
        if (userDetails != null) {
            user = userService.findByEmail(userDetails.getUsername()).orElse(null);
        }

        orderService.placeOrder(user, name, email, address, cart);
        cartService.clearCart(session);
        model.addAttribute("message", "Thank you for your order, " + name + "!");
        return "order-success";
    }
}
