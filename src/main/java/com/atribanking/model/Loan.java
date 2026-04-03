
package com.atribanking.model;

import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Table;

@Entity
@Table(name = "loan")
public class Loan {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int loanId;

    private int accountNo;
    private String loanType;
    private double loanAmount;
    private int durationYears;
    private String purpose;
    private String status;

    public int getLoanId() {
        return loanId;
    }

    public int getAccountNo() {
        return accountNo;
    }

    public String getLoanType() {
        return loanType;
    }

    public double getLoanAmount() {
        return loanAmount;
    }

    public int getDurationYears() {
        return durationYears;
    }

    public String getPurpose() {
        return purpose;
    }

    public String getStatus() {
        return status;
    }

    public void setLoanId(int loanId) {
        this.loanId = loanId;
    }

    public void setAccountNo(int accountNo) {
        this.accountNo = accountNo;
    }

    public void setLoanType(String loanType) {
        this.loanType = loanType;
    }

    public void setLoanAmount(double loanAmount) {
        this.loanAmount = loanAmount;
    }

    public void setDurationYears(int durationYears) {
        this.durationYears = durationYears;
    }

    public void setPurpose(String purpose) {
        this.purpose = purpose;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}
