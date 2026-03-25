package com.ecommerce.platform.repository;

import com.ecommerce.platform.model.Order;
import com.ecommerce.platform.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface OrderRepository extends JpaRepository<Order, Long> {
    List<Order> findByUser(User user);
    List<Order> findByCustomerEmail(String email);
}
