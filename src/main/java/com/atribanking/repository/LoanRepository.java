package com.atribanking.repository;

import com.atribanking.model.Loan;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface LoanRepository extends JpaRepository<Loan, Integer> {
    Loan findByAccountNo(int accountNo);
    
    List<Loan> findByStatus(String status);

}
