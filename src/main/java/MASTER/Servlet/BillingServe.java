package MASTER.Servlet;

import MASTER.Model.CartItem;
import com.itextpdf.text.*;
import com.itextpdf.text.pdf.PdfPCell;
import com.itextpdf.text.pdf.PdfPTable;
import com.itextpdf.text.pdf.PdfWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Date;
import java.util.List;
import java.util.Random;

@WebServlet("/BillingServe")
public class BillingServe extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String customerName = (String) session.getAttribute("customerName");
        String email = (String) session.getAttribute("email");
        String phone = (String) session.getAttribute("phone");
        Double totalAmountObj = (Double) session.getAttribute("totalAmount");
        double totalAmount = (totalAmountObj != null) ? totalAmountObj : 0.0;
        List<CartItem> cartData = (List<CartItem>) session.getAttribute("cartData");

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=invoice.pdf");

        try {
            OutputStream out = response.getOutputStream();
            Document document = new Document(PageSize.A4, 40, 40, 40, 40);
            PdfWriter.getInstance(document, out);
            document.open();

            // Fonts
            Font titleFont = new Font(Font.FontFamily.HELVETICA, 18, Font.BOLD);
            Font headerFont = new Font(Font.FontFamily.HELVETICA, 12, Font.BOLD);
            Font normalFont = new Font(Font.FontFamily.HELVETICA, 12);
            Font boldFont = new Font(Font.FontFamily.HELVETICA, 12, Font.BOLD);
            Font tableHeaderFont = new Font(Font.FontFamily.HELVETICA, 11, Font.BOLD, BaseColor.WHITE);

            // Title
            Paragraph title = new Paragraph("INVOICE", titleFont);
            title.setAlignment(Element.ALIGN_LEFT);
            document.add(title);
            document.add(new Paragraph(" "));

            // --- Company Info & Logo ---
            PdfPTable companyTable = new PdfPTable(2);
            companyTable.setWidthPercentage(100);
            companyTable.setWidths(new float[]{3f, 1f});

            PdfPCell companyCell = new PdfPCell();
            companyCell.setBorder(Rectangle.NO_BORDER);
            companyCell.setPaddingBottom(10f);
            companyCell.addElement(new Paragraph("Tripzy", boldFont));
            companyCell.addElement(new Paragraph("Asansol Engineering College, West Bengal", normalFont));
            companyCell.addElement(new Paragraph("+91 98765 43210", normalFont));
            companyTable.addCell(companyCell);

            PdfPCell logoCell = new PdfPCell(new Paragraph("LOGO", boldFont));
            logoCell.setHorizontalAlignment(Element.ALIGN_CENTER);
            logoCell.setVerticalAlignment(Element.ALIGN_MIDDLE);
            logoCell.setFixedHeight(50);
            logoCell.setBorder(Rectangle.NO_BORDER);
            companyTable.addCell(logoCell);

            document.add(companyTable);
            document.add(new Paragraph(" "));

            // --- Invoice Number and Date ---
            PdfPTable infoTable = new PdfPTable(2);
            infoTable.setWidthPercentage(100);
            infoTable.setWidths(new float[]{1f, 1f});
            infoTable.getDefaultCell().setBorder(Rectangle.NO_BORDER);
            infoTable.getDefaultCell().setPadding(5f);

            PdfPCell invoiceCell = new PdfPCell(new Paragraph("INVOICE NO: " + new Random().nextInt(100000), boldFont));
            invoiceCell.setBorder(Rectangle.NO_BORDER);
            infoTable.addCell(invoiceCell);

            PdfPCell dateCell = new PdfPCell(new Paragraph("DATE: " + new Date(), normalFont));
            dateCell.setHorizontalAlignment(Element.ALIGN_RIGHT);
            dateCell.setBorder(Rectangle.NO_BORDER);
            infoTable.addCell(dateCell);

            document.add(infoTable);
            document.add(new Paragraph(" "));

            // --- Customer Info (BILL TO only) ---
            PdfPTable customerTable = new PdfPTable(1);
            customerTable.setWidthPercentage(100);
            customerTable.getDefaultCell().setBorder(Rectangle.NO_BORDER);
            customerTable.getDefaultCell().setPadding(5f);

            PdfPCell billTo = new PdfPCell();
            billTo.setBorder(Rectangle.NO_BORDER);
            billTo.setPaddingBottom(5f);
            billTo.addElement(new Paragraph("BILL TO", headerFont));
            billTo.addElement(new Paragraph(customerName, normalFont));
            billTo.addElement(new Paragraph(phone, normalFont));
            billTo.addElement(new Paragraph(email, normalFont));
            customerTable.addCell(billTo);

            document.add(customerTable);
            document.add(new Paragraph(" "));

            // --- Items Table ---
            PdfPTable table = new PdfPTable(4);
            table.setWidthPercentage(100);
            table.setWidths(new float[]{4f, 1f, 2f, 2f});

            PdfPCell c1 = new PdfPCell(new Paragraph("DESCRIPTION", tableHeaderFont));
            c1.setBackgroundColor(BaseColor.DARK_GRAY);
            c1.setHorizontalAlignment(Element.ALIGN_CENTER);
            table.addCell(c1);

            PdfPCell c2 = new PdfPCell(new Paragraph("QTY", tableHeaderFont));
            c2.setBackgroundColor(BaseColor.DARK_GRAY);
            c2.setHorizontalAlignment(Element.ALIGN_CENTER);
            table.addCell(c2);

            PdfPCell c3 = new PdfPCell(new Paragraph("UNIT PRICE (₹)", tableHeaderFont));
            c3.setBackgroundColor(BaseColor.DARK_GRAY);
            c3.setHorizontalAlignment(Element.ALIGN_CENTER);
            table.addCell(c3);

            PdfPCell c4 = new PdfPCell(new Paragraph("TOTAL (₹)", tableHeaderFont));
            c4.setBackgroundColor(BaseColor.DARK_GRAY);
            c4.setHorizontalAlignment(Element.ALIGN_CENTER);
            table.addCell(c4);

            if (cartData != null) {
                for (CartItem item : cartData) {
                    table.addCell(new PdfPCell(new Paragraph(item.getItemName(), normalFont)));
                    PdfPCell qtyCell = new PdfPCell(new Paragraph(String.valueOf(item.getQuantity()), normalFont));
                    qtyCell.setHorizontalAlignment(Element.ALIGN_CENTER);
                    table.addCell(qtyCell);

                    PdfPCell priceCell = new PdfPCell(new Paragraph(item.getBookingType(), normalFont));
                    priceCell.setHorizontalAlignment(Element.ALIGN_CENTER);
                    table.addCell(priceCell);

                    PdfPCell totalCell = new PdfPCell(new Paragraph("₹ " + item.getTotalPrice(), normalFont));
                    totalCell.setHorizontalAlignment(Element.ALIGN_RIGHT);
                    table.addCell(totalCell);
                }
            }

            document.add(table);
            document.add(new Paragraph(" "));

            // --- Totals & Remarks ---
            PdfPTable totalsTable = new PdfPTable(2);
            totalsTable.setWidthPercentage(100);
            totalsTable.setWidths(new float[]{2f, 1f});
            totalsTable.getDefaultCell().setBorder(Rectangle.NO_BORDER);
            totalsTable.getDefaultCell().setPadding(5f);

            PdfPCell remarksCell = new PdfPCell(new Paragraph("Remarks / Payment instructions:", boldFont));
            remarksCell.setBorder(Rectangle.NO_BORDER);
            totalsTable.addCell(remarksCell);

            PdfPTable subTable = new PdfPTable(2);
            subTable.setWidthPercentage(100);
            subTable.addCell("SUBTOTAL");
            subTable.addCell("₹ " + totalAmount);
            subTable.addCell("DISCOUNT");
            subTable.addCell("₹ 0.00");
            subTable.addCell("SUBTOTAL LESS DISCOUNT");
            subTable.addCell("₹ " + totalAmount);
            subTable.addCell("TAX RATE");
            subTable.addCell("0%");
            subTable.addCell("TOTAL TAX");
            subTable.addCell("₹ 0.00");
            subTable.addCell("SHIPPING/HANDLING");
            subTable.addCell("₹ 0.00");

            PdfPCell totalsCell = new PdfPCell(subTable);
            totalsCell.setBorder(Rectangle.NO_BORDER);
            totalsTable.addCell(totalsCell);

            document.add(totalsTable);
            document.add(new Paragraph(" "));

            // --- Balance Due Bar ---
            PdfPTable balanceTable = new PdfPTable(1);
            balanceTable.setWidthPercentage(100);
            PdfPCell balanceCell = new PdfPCell(new Paragraph("Balance Due: ₹ " + totalAmount, boldFont));
            balanceCell.setBackgroundColor(BaseColor.DARK_GRAY);
            balanceCell.setHorizontalAlignment(Element.ALIGN_RIGHT);
            balanceCell.setPadding(8f);
            balanceCell.setBorder(Rectangle.NO_BORDER);
            balanceTable.addCell(balanceCell);
            document.add(balanceTable);

            document.close();
            out.close();

        } catch (Exception e) {
            throw new IOException(e.getMessage());
        }
    }
}