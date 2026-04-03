package com.atribanking.repository;

import com.atribanking.model.Account;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface AccountRepository extends JpaRepository<Account, Integer> {

   
    Account findByEmail(String email);

    Account findByMobile(String mobile);


    public Account findFirstByFirstNameContainingIgnoreCase(String name);

    public Account findByAccountNo(int accountNo);

    public boolean existsByPan(String pan);

    public boolean existsByAadhaar(String aadhaar);
    
}
