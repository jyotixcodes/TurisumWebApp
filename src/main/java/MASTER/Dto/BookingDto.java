package MASTER.Dto;

import java.sql.Timestamp;

public class BookingDto {
    private int bookingId;
    private String uname;
    private String customerName;
    private String email;
    private String phone;
    private String itemName;
    private int quantity;
    private int adults;
    private int children;
    private double totalAmount;
    private Timestamp bookingDate;

    // Constructors
    public BookingDto() {}

    public BookingDto(String uname, String customerName, String email, String phone, 
                     String itemName, int quantity, int adults, int children, 
                     double totalAmount) {
        this.uname = uname;
        this.customerName = customerName;
        this.email = email;
        this.phone = phone;
        this.itemName = itemName;
        this.quantity = quantity;
        this.adults = adults;
        this.children = children;
        this.totalAmount = totalAmount;
    }

    // Getters and Setters
    public int getBookingId() { return bookingId; }
    public void setBookingId(int bookingId) { this.bookingId = bookingId; }
    
    public String getUname() { return uname; }
    public void setUname(String uname) { this.uname = uname; }
    
    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    
    public String getItemName() { return itemName; }
    public void setItemName(String itemName) { this.itemName = itemName; }
    
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    
    public int getAdults() { return adults; }
    public void setAdults(int adults) { this.adults = adults; }
    
    public int getChildren() { return children; }
    public void setChildren(int children) { this.children = children; }
    
    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }
    
    public Timestamp getBookingDate() { return bookingDate; }
    public void setBookingDate(Timestamp bookingDate) { this.bookingDate = bookingDate; }
}