package com.ecommerce.platform.controller;

import com.ecommerce.platform.model.User;
import com.ecommerce.platform.service.AddressService;
import com.ecommerce.platform.service.OrderService;
import com.ecommerce.platform.service.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/profile")
@RequiredArgsConstructor
public class UserProfileController {

    private final UserService userService;
    private final OrderService orderService;
    private final AddressService addressService;

    @GetMapping
    public String profile(@AuthenticationPrincipal UserDetails userDetails, Model model) {
        if (userDetails == null) return "redirect:/login";

        User user = userService.findByEmail(userDetails.getUsername())
                .orElseThrow(() -> new RuntimeException("User not found"));

        model.addAttribute("user", user);
        model.addAttribute("orders", orderService.getOrdersByUser(user));
        model.addAttribute("addresses", addressService.getAddressesByUser(user));
        return "profile";
    }

    @PostMapping("/address/add")
    public String addAddress(@AuthenticationPrincipal UserDetails userDetails,
                             @RequestParam String type,
                             @RequestParam String details) {
        if (userDetails == null) return "redirect:/login";

        User user = userService.findByEmail(userDetails.getUsername())
                .orElseThrow(() -> new RuntimeException("User not found"));

        addressService.addAddress(user, type, details);
        return "redirect:/profile";
    }

    @GetMapping("/address/delete/{id}")
    public String deleteAddress(@PathVariable Long id) {
        addressService.deleteAddress(id);
        return "redirect:/profile";
    }
}
