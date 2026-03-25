package com.ecommerce.platform.service;

import com.ecommerce.platform.model.Address;
import com.ecommerce.platform.model.User;
import com.ecommerce.platform.repository.AddressRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@RequiredArgsConstructor
public class AddressService {

    private final AddressRepository addressRepository;

    public List<Address> getAddressesByUser(User user) {
        return addressRepository.findByUser(user);
    }

    public Address addAddress(User user, String type, String details) {
        Address address = Address.builder()
                .user(user)
                .type(type)
                .details(details)
                .build();
        return addressRepository.save(address);
    }

    public void deleteAddress(Long id) {
        addressRepository.deleteById(id);
    }
}
