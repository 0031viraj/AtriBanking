package com.atribanking.controller;

import com.atribanking.dto.ChangePasswordRequest;
import com.atribanking.model.Account;
import com.atribanking.model.Loan;
import com.atribanking.model.TransactionLog;
import com.atribanking.model.User;
import com.atribanking.model.WorkLog;

import com.atribanking.repository.UserRepository;
import com.atribanking.repository.AccountRepository;
import com.atribanking.repository.LoanRepository;
import com.atribanking.repository.TransactionLogRepository;
import com.atribanking.repository.WorkLogRepository;
import com.atribanking.util.PasswordHashUtil;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;

import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class PageController {

    @Autowired
    private AccountRepository accountRepository;
    
    @Autowired
    private LoanRepository loanRepository;
    
    @Autowired
    private TransactionLogRepository transactionRepository;
    
    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private WorkLogRepository workLogRepository;

    @GetMapping({"/", "/login"})
    public String login() {
        return "login";
    }

    @GetMapping("/home")
    public String home(HttpSession session) {
    User user = (User) session.getAttribute("LOGGED_IN_USER");
    if (user == null) {
        return "redirect:/login";
    }
    if ("ADMIN".equals(user.getRole())) {
        return "redirect:/admin/home";
    }
    if ("EMPLOYEE".equals(user.getRole())) {
        return "redirect:/employee/home";
    }
    return "redirect:/login";
    }
    @GetMapping("/admin/home")
    public String adminHome(HttpSession session) {
    User user = (User) session.getAttribute("LOGGED_IN_USER");
    if (user == null || !"ADMIN".equals(user.getRole())) {
        return "redirect:/login";
    }
    return "adminhome"; 
    }
    @GetMapping("/employee/home")
    public String employeeHome(HttpSession session) {
    User user = (User) session.getAttribute("LOGGED_IN_USER");
    if (user == null || !"EMPLOYEE".equals(user.getRole())) {
        return "redirect:/login";
    }
    return "home"; 
    }

    
    @GetMapping("/create-account")
    public String createAccount(HttpSession session) {
        if (session.getAttribute("LOGGED_IN_USER") == null) {
            return "redirect:/login";
        }
        return "create-account";
    }
    
    @PostMapping("/create-account")
    @ResponseBody
    public Map<String, Object> createAccountPost(
        @RequestBody Account ac,
        HttpSession session) {

    Map<String, Object> response = new HashMap<>();

    if (session.getAttribute("LOGGED_IN_USER") == null) {
        response.put("status", "9");
        response.put("message", "Session Time Out");
        return response;
    }
    if (ac.getBalance() < 1000) {
        response.put("status", "1");
        response.put("message", "Minimum deposit should be ₹1000");
        return response;
    }
    if (ac.getAadhaar() == null || !ac.getAadhaar().matches("\\d{12}")) {
        response.put("status", "1");
        response.put("message", "Invalid Aadhaar Number");
        return response;
    }
    if (ac.getPan() == null ||
        !ac.getPan().toUpperCase().matches("[A-Z]{5}[0-9]{4}[A-Z]")) {
        response.put("status", "1");
        response.put("message", "Invalid PAN Format");
        return response;
    }
    ac.setPan(ac.getPan().toUpperCase());
    if (accountRepository.existsByPan(ac.getPan())) {
        response.put("status", "1");
        response.put("message", "PAN already linked");
        return response;
    }
    if (accountRepository.existsByAadhaar(ac.getAadhaar())) {
        response.put("status", "1");
        response.put("message", "Aadhaar already linked");
        return response;
    }
    String fullName =
        (ac.getFirstName() + " " + ac.getLastName()).toUpperCase();
    if (!fullName.contains(ac.getFirstName().toUpperCase()) ||
        !fullName.contains(ac.getLastName().toUpperCase())) {
        response.put("status", "1");
        response.put("message", "Name mismatch with PAN");
        return response;
    }
    accountRepository.save(ac);
    response.put("status", "0");
    response.put("message",
            "Account Created Successfully. Account No: "
                    + ac.getAccountNo());
    return response;
    }
   

    @GetMapping("/deposit-withdraw")
    public String depositWithdraw(HttpSession session) {
        if (session.getAttribute("LOGGED_IN_USER") == null) {
            return "redirect:/login";
        }
        return "deposit-withdraw";
    }
    
    @PostMapping("/deposit-withdraw")
    @ResponseBody
       public Map<String, Object> depositWithdrawPost(
        @RequestParam String type,      
        @RequestParam int accountNo,
        @RequestParam(required = false) Double amount,
        HttpSession session) {

        Map<String, Object> response = new HashMap<>();
        String msg = "";
        if (session.getAttribute("LOGGED_IN_USER") == null) {
            response.put("status", "9");
            response.put("message", "Session Time Out");
            return response;
        }

        Account account = accountRepository.findByAccountNo(accountNo);
        if (account == null) {
            response.put("status", "99");
            response.put("message", "Account does not exist");
            return response;
        }

        if (!"ACTIVE".equalsIgnoreCase(account.getStatus())) {
            response.put("status", "98");
            response.put("message", "Account is not active");
            return response;
        }

        if ("check".equalsIgnoreCase(type)) {
            response.put("status", "0");
            response.put("balance", account.getBalance());
            return response;
        }

        if ("deposit".equalsIgnoreCase(type)) {
            account.setBalance(account.getBalance() + amount);
            msg = "deposited";
        }else if("withdraw".equalsIgnoreCase(type)){
            if (account.getBalance() < amount) {
                response.put("status", "96");
                response.put("message", "Insufficient balance");
                return response;
            }
            msg = "withdrawed";
            account.setBalance(account.getBalance() - amount);
        }else{
            response.put("status", "95");
            response.put("message", "Invalid transaction type");
            return response;
        }

        TransactionLog log = new TransactionLog();
        log.setAccountNo(accountNo);
        log.setTxnType(type.toUpperCase());
        log.setAmount(amount);
        log.setBalanceAfter(account.getBalance());
        accountRepository.saveAndFlush(account);
        transactionRepository.saveAndFlush(log);
        response.put("status", "0");
        response.put("message", "Amount " + msg + " successfully");
        return response;
    }

    
    @GetMapping("/apply-loan")
    public String applyLoan(HttpSession session) {
        if (session.getAttribute("LOGGED_IN_USER") == null) {
            return "redirect:/login";
        }
        return "apply-loan";
    }
       
    @PostMapping("/apply-loan")
    @ResponseBody
      public Map<String, Object> applyLoanPost(
        @RequestParam int accountNo,
        @RequestParam String loanType,
        @RequestParam double loanAmount,
        @RequestParam int durationYears,
        @RequestParam String purpose,
        HttpSession session) {

    Map<String, Object> response = new HashMap<>();

    if (session.getAttribute("LOGGED_IN_USER") == null) {
        response.put("status", "9");
        response.put("message", "Session Time Out");
        return response;
    }

    Account account = accountRepository.findByAccountNo(accountNo);
    if (account == null) {
        response.put("status", "99");
        response.put("message", "Account does not exist");
        return response;
    }


    if (!"ACTIVE".equalsIgnoreCase(account.getStatus())) {
        response.put("status", "98");
        response.put("message", "Account is not active");
        return response;
    }

    Loan loan = new Loan();
    loan.setAccountNo(accountNo);
    loan.setLoanType(loanType);
    loan.setLoanAmount(loanAmount);
    loan.setDurationYears(durationYears);
    loan.setPurpose(purpose);
    loan.setStatus("PENDING");

    loanRepository.saveAndFlush(loan);

    response.put("status", "0");
    response.put(
        "message",
        "Loan applied successfully. Status: PENDING"
    );

    return response;
   }

    @GetMapping("/delete-account")
    public String deleteaccount(HttpSession session) {
        if (session.getAttribute("LOGGED_IN_USER") == null) {
            return "redirect:/login";
        }
        return "delete-account";
    }
    
    @PostMapping("/close-account")
    @ResponseBody
    public Map<String, Object> closeAccountPost(
    @RequestBody Map<String, Object> payload, 
    HttpSession session) {

    Map<String, Object> response = new HashMap<>();
    if (session.getAttribute("LOGGED_IN_USER") == null) {
        response.put("status", "9");
        response.put("message", "Session Time Out");
        return response;
    }
    int accountNo = Integer.parseInt(payload.get("accountNo").toString());
    Account account = accountRepository.findByAccountNo(accountNo);
    if (account == null) {
        response.put("status", "99");
        response.put("message", "Account does not exist");
        return response;
    }

    if (!"ACTIVE".equalsIgnoreCase(account.getStatus())) {
        response.put("status", "98");
        response.put("message", "Account is not active or already closed");
        return response;
    }
    account.setStatus("CLOSED");
    accountRepository.saveAndFlush(account);
    response.put("status", "0");
    response.put("message", "Account closed successfully");
    return response;
   }

    
    @GetMapping("/account360")
     public String account360Page(HttpSession session) {
    User user = (User) session.getAttribute("LOGGED_IN_USER");
    if (user == null) {
        return "redirect:/login";
    }
    return "account360";
    }

    @PostMapping(value = "/api/account360", produces = "application/json")
    @ResponseBody
    public Map<String, Object> account360Api(
        @RequestParam(required = false) Integer accountNo,
        @RequestParam(required = false) String name,
        @RequestParam(required = false) String email,
        @RequestParam(required = false) String mobile,
        HttpSession session) {

    Map<String, Object> response = new HashMap<>();

    User user = (User) session.getAttribute("LOGGED_IN_USER");
    if (user == null) {
        response.put("status", "9");
        response.put("message", "Session Time Out");
        return response;
    }

    Account account = null;

    if (accountNo != null) {
        account = accountRepository.findByAccountNo(accountNo);
    } else if (email != null && !email.isEmpty()) {
        account = accountRepository.findByEmail(email);
    } else if (mobile != null && !mobile.isEmpty()) {
        account = accountRepository.findByMobile(mobile);
    } else if (name != null && !name.isEmpty()) {
        account = accountRepository
                .findFirstByFirstNameContainingIgnoreCase(name);
    } else {
        response.put("status", "98");
        response.put("message", "Enter search input");
        return response;
    }
    if (account == null) {
        response.put("status", "99");
        response.put("message", "Account not found");
        return response;
    }
    response.put("status", "0");
    response.put("account", account);
    return response;
    }  
    
    @GetMapping("/change-password")
    public String changePasswordPage() {
    return "change-password";
    }
     
    @PostMapping("/api/change-password")
    @ResponseBody
      public Map<String, String> changePassword(
        @RequestBody ChangePasswordRequest req) {
    Map<String, String> res = new HashMap<>();
     if (req == null ||
    req.getEmpid() <= 0 ||
    req.getOldPassword() == null ||
    req.getNewPassword() == null){

        res.put("status", "1");
        res.put("message", "Invalid request data");
        return res;
    }

    String oldHashed =
        PasswordHashUtil.hashPassword(req.getOldPassword());

    User dbUser = userRepository
            .findByEmpidAndPassword(req.getEmpid(), oldHashed);

    if (dbUser == null) {
        res.put("status", "1");
        res.put("message", "Old password is incorrect");
        return res;
    }

    String newHashed =
        PasswordHashUtil.hashPassword(req.getNewPassword());

    dbUser.setPassword(newHashed);
    userRepository.save(dbUser);

    res.put("status", "0");
    res.put("message", "Password changed successfully");
    return res;
   }
   
   @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }   
    
    @GetMapping("/create-employee")
    public String createEmployee(HttpSession session) {
    if (session.getAttribute("LOGGED_IN_USER") == null) {
        return "redirect:/login";
    }
    return "create-employee";
    }
    
    @PostMapping("/create-employee")
    @ResponseBody
    public Map<String, String> createEmployee(
            @RequestBody User user,
            HttpSession session) {

     Map<String, String> res = new HashMap<>();

    User loginUser = (User) session.getAttribute("LOGGED_IN_USER");
        if (loginUser == null) {
            res.put("status", "9");
            res.put("message", "Session expired");
            return res;
        }
        if (!"ADMIN".equals(loginUser.getRole())) {
            res.put("status", "1");
            res.put("message", "Unauthorized access");
            return res;
        }
        if (user.getEmpid() <= 0 ||
            user.getPassword() == null ||
            user.getRole() == null) {

            res.put("status", "1");
            res.put("message", "Invalid request");
            return res;
        }
        User exist = userRepository.findByEmpid(user.getEmpid());
        if (exist != null) {
            res.put("status", "1");
            res.put("message", "Employee already exists");
            return res;
        }
        String newHashed = PasswordHashUtil.hashPassword(user.getPassword());
        user.setPassword(newHashed);
        userRepository.save(user);
        res.put("status", "0");
        res.put("message", "Employee created successfully");
        return res;
    }
    
    @GetMapping("/delete-employee")
    public String deleteEmployee(HttpSession session) {
    if (session.getAttribute("LOGGED_IN_USER") == null) {
        return "redirect:/login";
    }
    return "delete-employee";
   }
    @PostMapping("/delete-employee")
    @ResponseBody
    public Map<String, String> deleteEmployee(
        @RequestBody User reqUser,
        HttpSession session) {

    Map<String, String> res = new HashMap<>();
    User sessionUser = (User) session.getAttribute("LOGGED_IN_USER");
    if (sessionUser == null) {
        res.put("status", "9");
        res.put("message", "Session Expired");
        return res;
    }
    try {
        User dbUser = userRepository.findByEmpid(reqUser.getEmpid());
        if (dbUser == null) {
            res.put("status", "1");
            res.put("message", "Employee not found");
            return res;
        }
        userRepository.delete(dbUser);
        res.put("status", "0");
        res.put("message", "Employee deleted successfully");
    } catch (Exception e) {
        res.put("status", "1");
        res.put("message", "Error while deleting employee");
    }
    return res;
    }
    
    @GetMapping("/track-employee-work")
    public String trackEmployeeWork(HttpSession session) {
    User user = (User) session.getAttribute("LOGGED_IN_USER");
    if (user == null || !"ADMIN".equals(user.getRole())) {
        return "redirect:/login";
    }
    return "track-employee-work";
    }
    
    @PostMapping("/api/work-log")
    @ResponseBody
    public Map<String, Object> getLogsPost(
        @RequestBody Map<String, Object> req,
        HttpSession session) {
    Map<String, Object> res = new HashMap<>();
    User sessionUser = (User) session.getAttribute("LOGGED_IN_USER");
    if (sessionUser == null) {
        res.put("status", "9");
        res.put("message", "Session Expired");
        return res;
    }
    if (!"ADMIN".equals(sessionUser.getRole())) {
        res.put("status", "1");
        res.put("message", "Unauthorized access");
        return res;
    }
    try {
        List<WorkLog> logs;
        Integer empid = null;
        if (req.get("empid") != null) {
            empid = Integer.parseInt(req.get("empid").toString());
        }
        if (empid != null) {
            logs = workLogRepository.findByEmpid(empid);
        } else {
            logs = workLogRepository.findAll();
        }
        res.put("status", "0");
        res.put("logs", logs);
    } catch (Exception e) {
        res.put("status", "1");
        res.put("message", "Error loading work logs");
    }
    return res;
    }
    
    
    @GetMapping("/manage-loans")
    public String manageLoans(HttpSession session) {
    User user = (User) session.getAttribute("LOGGED_IN_USER");
    if (user == null || !"ADMIN".equals(user.getRole())) {
        return "redirect:/login";
    }
    return "manage-loans";
    }
    @PostMapping("/api/pending-loans")
    @ResponseBody
    public Map<String, Object> getPendingLoans(HttpSession session) {
    Map<String, Object> res = new HashMap<>();
    User user = (User) session.getAttribute("LOGGED_IN_USER");
    if (user == null || !"ADMIN".equals(user.getRole())) {
        res.put("status", "9");
        res.put("message", "Unauthorized");
        return res;
    }
    List<Loan> loans = loanRepository.findByStatus("PENDING");
    res.put("status", "0");
    res.put("loans", loans);
    return res;
    }
    @PostMapping("/api/update-loan-status")
    @ResponseBody
    public Map<String, String> updateLoanStatus(
        @RequestParam int loanId,
        @RequestParam String status,
        HttpSession session) {
    Map<String, String> res = new HashMap<>();
    User user = (User) session.getAttribute("LOGGED_IN_USER");
    if (user == null || !"ADMIN".equals(user.getRole())) {
        res.put("status", "9");
        res.put("message", "Unauthorized");
        return res;
    }
    Loan loan = loanRepository.findById(loanId).orElse(null);
    if (loan == null) {
        res.put("status", "1");
        res.put("message", "Loan not found");
        return res;
    }
    loan.setStatus(status.toUpperCase());
    loanRepository.save(loan);
    res.put("status", "0");
    res.put("message", "Loan " + status + " successfully");
    return res;
    }
}


