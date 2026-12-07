package com.FSD2project.Project.repository;

import com.FSD2project.Project.model.Bank;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface BankRepository extends JpaRepository<Bank, Integer> {
    List<Bank> findAllByOrderByIdAsc();
}