package com.atribanking.repository;

import com.atribanking.model.WorkLog;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface WorkLogRepository extends JpaRepository<WorkLog, Long> {

     List<WorkLog> findByEmpid(int empid);
}
