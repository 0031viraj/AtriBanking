package com.atribanking.controller;

import com.atribanking.model.Account;
import com.atribanking.model.TransactionLog;
import com.atribanking.repository.AccountRepository;
import com.atribanking.repository.TransactionLogRepository;
import com.atribanking.service.PdfService;
import java.io.IOException;

import java.io.OutputStream;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.Date;
import java.util.List;

import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class PdfController {

    @Autowired
    private PdfService pdfService;

    @Autowired
    private AccountRepository accountRepo;

    @Autowired
    private TransactionLogRepository txnRepo;

    
    @GetMapping("/pdf/mini-statement")
    public void miniStatement(
            @RequestParam int accountNo,
            HttpServletResponse response,
            HttpSession session) throws Exception {

        checkSession(session);

        Account acc = accountRepo.findByAccountNo(accountNo);
        List<TransactionLog> txns =
                txnRepo.findTop5ByAccountNoOrderByCreatedAtDesc(accountNo);

        response.setContentType("application/pdf");
        response.setHeader(
            "Content-Disposition",
            "attachment; filename=mini-statement.pdf"
        );

        OutputStream out = response.getOutputStream();
        pdfService.generateMiniStatement(acc, txns, out);
        out.flush();
    }

   @GetMapping("/pdf/full-statement")
public void fullStatement(
        @RequestParam(name = "accNo") int accountNo,
        @RequestParam String fromDate,
        @RequestParam String toDate,
        HttpServletResponse response,
        HttpSession session) throws IOException {

       System.out.println("Comeas Here");
    try {
        checkSession(session);

        Account acc = accountRepo.findByAccountNo(accountNo);
        if (acc == null) {
            response.sendError(
                HttpServletResponse.SC_NOT_FOUND,
                "Account not found"
            );
            return;
        }

        
        LocalDate localDatefrom = LocalDate.parse(fromDate);

        Date from = Date.from( localDatefrom.atStartOfDay(ZoneId.systemDefault()).toInstant());
        
        LocalDate localDateto = LocalDate.parse(toDate);

        Date to = Date.from(localDateto.atTime(23, 59, 59).atZone(ZoneId.systemDefault()).toInstant());

        List<TransactionLog> txns =
            txnRepo.findByAccountNoAndCreatedAtBetween(
                accountNo,
                from,
                to
            );

        response.setContentType("application/pdf");
        response.setHeader(
            "Content-Disposition",
            "attachment; filename=full-statement.pdf"
        );

        pdfService.generateFullStatement(
            acc,
            txns,
            response.getOutputStream()
        );

    } catch (Exception e) {

        e.printStackTrace(); 
        response.sendError(
            HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
            "Unable to generate statement"
        );
    }
    }
    
    @GetMapping("/pdf/admin-audit")
    public void adminAudit(
            HttpServletResponse response,
            HttpSession session) throws Exception {

        checkSession(session);

        List<TransactionLog> txns =
                txnRepo.findAllByOrderByCreatedAtDesc();

        response.setContentType("application/pdf");
        response.setHeader(
            "Content-Disposition",
            "attachment; filename=admin-audit.pdf"
        );

        OutputStream out = response.getOutputStream();
        pdfService.generateAudit(txns, out);
        out.flush();
    }

    
    private void checkSession(HttpSession session) {
        if (session.getAttribute("LOGGED_IN_USER") == null) {
            throw new RuntimeException("Session expired");
        }
    }

    private static class LocalDateTime {

        public LocalDateTime() {
        }
    }
}
