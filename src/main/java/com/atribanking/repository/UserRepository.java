package com.atribanking.repository;

import com.atribanking.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface UserRepository extends JpaRepository<User, Integer> {

    User findByEmpid(int empid);

    User findByRole(String role);

    public User findByEmpidAndPassword(int empid, String hashedPassword);

   
   
}
