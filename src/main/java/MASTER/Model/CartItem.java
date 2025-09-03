package MASTER.Model;

public class CartItem {

    private int itemId;
    private String itemName;
    private String bookingType; // flight / train / hotel / tour / food
    private int quantity = 0;   // default 0
    private double price;
    private double totalPrice;

    // Optional / extended fields
    private String flightLogo;  
    private String trainLogo;   
    private String tourImage;    // ✅ added for tour
    private String imageUrl;    
    private String location;    
    private int duration;       
    private String contactNumber; 
    private double rating;      

    // Hotel-specific fields
    private int capacityAdults;
    private int capacityChildren;

    private int adultQty = 0;   
    private int childQty = 0;   
    private int nights = 0;     
    private double childDiscount = 0.7;

    // Customer info
    private String customerName;
    private String bookingDate;
    private String bookingTime;

    public CartItem() {}

    // Constructor for basic fields
    public CartItem(int itemId, String itemName, String bookingType, int quantity, double price) {
        this.itemId = itemId;
        this.itemName = itemName;
        this.bookingType = bookingType != null ? bookingType.toLowerCase() : "";
        this.quantity = quantity > 0 ? quantity : 0;
        this.price = price;
        updateTotalPrice();
    }

    // Constructor with customer info
    public CartItem(int itemId, String itemName, String bookingType, int quantity, double price,
                    String customerName, String bookingDate, String bookingTime) {
        this.itemId = itemId;
        this.itemName = itemName;
        this.bookingType = bookingType != null ? bookingType.toLowerCase() : "";
        this.quantity = quantity > 0 ? quantity : 0;
        this.price = price;
        this.customerName = customerName;
        this.bookingDate = bookingDate;
        this.bookingTime = bookingTime;
        updateTotalPrice();
    }

    // Getters
    public int getItemId() { return itemId; }
    public String getItemName() { return itemName; }
    public String getBookingType() { return bookingType; }
    public int getQuantity() { return quantity > 0 ? quantity : 0; }
    public double getPrice() { return price; }
    public double getTotalPrice() { return totalPrice; }
    public String getFlightLogo() { return flightLogo; }
    public String getTrainLogo() { return trainLogo; }
    public String getTourImage() { return tourImage; } // ✅ getter for tour
    public String getImageUrl() { return imageUrl; }
    public String getLocation() { return location; }
    public int getDuration() { return duration; }
    public String getContactNumber() { return contactNumber; }
    public double getRating() { return rating; }
    public int getCapacityAdults() { return capacityAdults; }
    public int getCapacityChildren() { return capacityChildren; }
    public int getAdultQty() { return adultQty > 0 ? adultQty : 0; }
    public int getChildQty() { return Math.max(0, childQty); }
    public int getNights() { return nights > 0 ? nights : 0; }
    public String getCustomerName() { return customerName; }
    public String getBookingDate() { return bookingDate; }
    public String getBookingTime() { return bookingTime; }

    // Setters
    public void setItemId(int itemId) { this.itemId = itemId; }
    public void setItemName(String itemName) { this.itemName = itemName; }
    public void setBookingType(String bookingType) { this.bookingType = bookingType != null ? bookingType.toLowerCase() : ""; updateTotalPrice(); }
    public void setQuantity(int quantity) { this.quantity = quantity > 0 ? quantity : 0; updateTotalPrice(); }
    public void setPrice(double price) { this.price = price; updateTotalPrice(); }
    public void setTotalPrice(double totalPrice) { this.totalPrice = totalPrice; }
    public void setFlightLogo(String flightLogo) { this.flightLogo = flightLogo; }
    public void setTrainLogo(String trainLogo) { this.trainLogo = trainLogo; }
    public void setTourImage(String tourImage) { this.tourImage = tourImage; } // ✅ setter for tour
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }
    public void setLocation(String location) { this.location = location; }
    public void setDuration(int duration) { this.duration = duration; }
    public void setContactNumber(String contactNumber) { this.contactNumber = contactNumber; }
    public void setRating(double rating) { this.rating = rating; }
    public void setCapacityAdults(int capacityAdults) { this.capacityAdults = capacityAdults; }
    public void setCapacityChildren(int capacityChildren) { this.capacityChildren = capacityChildren; }
    public void setAdultQty(int adultQty) { this.adultQty = Math.max(1, adultQty); updateTotalPrice(); }
    public void setChildQty(int childQty) { this.childQty = Math.max(0, childQty); updateTotalPrice(); }
    public void setNights(int nights) { this.nights = Math.max(1, nights); updateTotalPrice(); }
    public void setCustomerName(String customerName) { this.customerName = customerName; }
    public void setBookingDate(String bookingDate) { this.bookingDate = bookingDate; }
    public void setBookingTime(String bookingTime) { this.bookingTime = bookingTime; }

    // Update total price
    private void updateTotalPrice() {
        if ("hotel".equalsIgnoreCase(this.bookingType)) {
            this.totalPrice = ((getAdultQty() * price) + (getChildQty() * (price * childDiscount))) * getNights();
        } else {
            this.totalPrice = this.price * getQuantity();
        }
    }
}