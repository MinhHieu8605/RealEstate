package com.javaweb.repository;

import com.javaweb.entity.CustomerEntity;
import com.javaweb.entity.TransactionEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface TransactionRepository extends JpaRepository<TransactionEntity, Long> {
    List<TransactionEntity> findByCodeAndCustomerEntity_Id(String code, Long customerId);
    void deleteById(Long id);

    Optional<TransactionEntity> findByIdAndCodeAndCustomerEntity_Id(Long id, String code, Long customerEntity);
}
