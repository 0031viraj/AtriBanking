package com.atribanking.repository;

import com.atribanking.model.TransactionLog;
import java.time.LocalDateTime;
import java.util.Date;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;


public interface TransactionLogRepository
        extends JpaRepository<TransactionLog, Integer> {

    List<TransactionLog> findAllByOrderByCreatedAtDesc();

    List<TransactionLog> findTop5ByAccountNoOrderByCreatedAtDesc(int accountNo);

    List<TransactionLog> findByAccountNoAndCreatedAtBetween(
            int accountNo,
            Date start,
            Date end
    );
}
