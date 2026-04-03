package com.atribanking.model;

import java.util.Date;
import javax.persistence.*;

@Entity
@Table(name = "account",
       uniqueConstraints = {
           @UniqueConstraint(columnNames = "aadhaar"),
           @UniqueConstraint(columnNames = "pan")
       })
public class Account {

    // ================= PRIMARY KEY =================

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "account_no")
    private int accountNo;


    // ================= PERSONAL DETAILS =================

    @Column(name = "first_name", nullable = false)
    private String firstName;

    @Column(name = "last_name", nullable = false)
    private String lastName;


    // ================= CONTACT =================

    @Column(nullable = false)
    private String email;

    @Column(nullable = false)
    private String mobile;


    // ================= ACCOUNT =================

    @Column(name = "account_type", nullable = false)
    private String accountType;

    @Column(nullable = false)
    private double balance;


    // ================= KYC =================

    @Column(nullable = false, length = 12)
    private String aadhaar;

    @Column(nullable = false, length = 10)
    private String pan;


    // ================= SYSTEM =================

    @Column(nullable = false)
    private String status;

    @Temporal(TemporalType.TIMESTAMP)
    @Column(name = "created_at", updatable = false)
    private Date createdAt;


    // ================= AUTO VALUES =================

    @PrePersist
    protected void onCreate() {
        this.createdAt = new Date();
        this.status = "ACTIVE"; // Only created if KYC passed
    }


    // ================= GETTERS & SETTERS =================

    public int getAccountNo() { return accountNo; }

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getMobile() { return mobile; }
    public void setMobile(String mobile) { this.mobile = mobile; }

    public String getAccountType() { return accountType; }
    public void setAccountType(String accountType) { this.accountType = accountType; }

    public double getBalance() { return balance; }
    public void setBalance(double balance) { this.balance = balance; }

    public String getAadhaar() { return aadhaar; }
    public void setAadhaar(String aadhaar) { this.aadhaar = aadhaar; }

    public String getPan() { return pan; }
    public void setPan(String pan) { this.pan = pan; }

    public String getStatus() { return status; }

    public Date getCreatedAt() { return createdAt; }

    public void setStatus(String status) {
    this.status = status;
    }
}