package com.atribanking.service;


import com.atribanking.model.Account;
import com.atribanking.model.TransactionLog;

import com.lowagie.text.*;
import com.lowagie.text.pdf.*;

import java.awt.Color;
import java.io.OutputStream;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.List;

import org.springframework.stereotype.Service;

@Service
public class PdfService {

    private static final Font BANK_TITLE =
            new Font(Font.HELVETICA, 18, Font.BOLD);

    private static final Font SUB_TITLE =
            new Font(Font.HELVETICA, 12, Font.BOLD);

    private static final Font TABLE_HEADER =
            new Font(Font.HELVETICA, 10, Font.BOLD);

    private static final Font TABLE_BODY =
            new Font(Font.HELVETICA, 10);

    private static final DateTimeFormatter DATE_FMT =
            DateTimeFormatter.ofPattern("dd/MM/yyyy");
    public void generateMiniStatement(
            Account account,
            List<TransactionLog> transactions,
            OutputStream out) throws Exception {

        Document document = new Document(PageSize.A4);
        PdfWriter.getInstance(document, out);
        document.open();

        addBankHeader(document, "Mini Statement");
        addAccountDetails(document, account);

        PdfPTable table = new PdfPTable(4);
        table.setWidthPercentage(100);
        table.setSpacingBefore(10);

        addHeader(table, "Date");
        addHeader(table, "Type");
        addHeader(table, "Amount (INR)");
        addHeader(table, "Balance (INR)");

        for (TransactionLog t : transactions) {
            table.addCell(body(formatDate(t)));
            table.addCell(body(t.getTxnType()));
            table.addCell(body(formatMoney(t.getAmount())));
            table.addCell(body(formatMoney(t.getBalanceAfter())));
        }

        document.add(table);
        document.close();
    }

    public void generateFullStatement(
            Account account,
            List<TransactionLog> transactions,
            OutputStream out) throws Exception {

        Document document = new Document(PageSize.A4.rotate());
        PdfWriter.getInstance(document, out);
        document.open();

        addBankHeader(document, "Full Statement");
        addAccountDetails(document, account);

        PdfPTable table = new PdfPTable(5);
        table.setWidthPercentage(100);
        table.setSpacingBefore(10);

        addHeader(table, "Date");
        addHeader(table, "Type");
        addHeader(table, "Amount (INR)");
        addHeader(table, "Balance (INR)");
        addHeader(table, "Txn ID");

        for (TransactionLog t : transactions) {
            table.addCell(body(formatDate(t)));
            table.addCell(body(t.getTxnType()));
            table.addCell(body(formatMoney(t.getAmount())));
            table.addCell(body(formatMoney(t.getBalanceAfter())));
            table.addCell(body(String.valueOf(t.getTxnId())));
        }

        document.add(table);
        document.close();
    }
    public void generateAudit(
            List<TransactionLog> transactions,
            OutputStream out) throws Exception {

        Document document = new Document(PageSize.A4.rotate());
        PdfWriter.getInstance(document, out);
        document.open();

        addBankHeader(document, "Admin Audit Report");

        PdfPTable table = new PdfPTable(5);
        table.setWidthPercentage(100);
        table.setSpacingBefore(10);

        addHeader(table, "Account No");
        addHeader(table, "Type");
        addHeader(table, "Amount (INR)");
        addHeader(table, "Balance (INR)");
        addHeader(table, "Date");

        for (TransactionLog t : transactions) {
            table.addCell(body(String.valueOf(t.getAccountNo())));
            table.addCell(body(t.getTxnType()));
            table.addCell(body(formatMoney(t.getAmount())));
            table.addCell(body(formatMoney(t.getBalanceAfter())));
            table.addCell(body(formatDate(t)));
        }

        document.add(table);
        document.close();
    }

    private void addBankHeader(Document doc, String title)
            throws Exception {

        Paragraph bank = new Paragraph("ATRI BANKING", BANK_TITLE);
        bank.setAlignment(Element.ALIGN_CENTER);
        doc.add(bank);

        Paragraph sub = new Paragraph(title, SUB_TITLE);
        sub.setAlignment(Element.ALIGN_CENTER);
        doc.add(sub);

        doc.add(new Paragraph(" "));
    }

    private void addAccountDetails(Document doc, Account acc)
            throws Exception {

        doc.add(new Paragraph(
                "Account No : " + acc.getAccountNo(),
                TABLE_BODY));

        doc.add(new Paragraph(
                "Account Holder : " +
                acc.getFirstName() + " " + acc.getLastName(),
                TABLE_BODY));

        doc.add(new Paragraph(" "));
    }

    private void addHeader(PdfPTable table, String text) {
        PdfPCell cell = new PdfPCell(new Phrase(text, TABLE_HEADER));
        cell.setBackgroundColor(new Color(230, 230, 230));
        cell.setHorizontalAlignment(Element.ALIGN_CENTER);
        cell.setPadding(6);
        table.addCell(cell);
    }

    private PdfPCell body(String text) {
        PdfPCell cell = new PdfPCell(new Phrase(text, TABLE_BODY));
        cell.setPadding(5);
        return cell;
    }

    private String formatMoney(double amt) {
        return String.format("%,.2f", amt);
    }

    private String formatDate(TransactionLog t) {
        return t.getCreatedAt()
                .toInstant()
                .atZone(ZoneId.systemDefault())
                .toLocalDate()
                .format(DATE_FMT);
    }
}
