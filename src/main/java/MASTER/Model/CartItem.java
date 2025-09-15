package MASTER.Model;

public class CartItem {

    private int itemId;
    private String itemName;
    private String bookingType; // flight / train / hotel / tour / food
    private int quantity = 1;   // default 1 (adults or main quantity)
    private double price;
    private double totalPrice;

    // Optional / extended fields
    private String flightLogo;  
    private String trainLogo;   
    private String tourImage;    
    private String imageUrl;    
    private String location;    
    private int duration;       
    private String contactNumber; 
    private double rating;      

    // Hotel-specific fields
    private int capacityAdults;
    private int capacityChildren;
    private int childQty = 0;   // Number of children
    private int nights = 1;     // Number of nights
    private double childDiscount = 0.7; // Children pay 70% of adult price

    // Customer info
    private String customerName;
    private String bookingDate;
    private String bookingTime;

    // Default constructor
    public CartItem() {}

    // Constructor for basic fields
    public CartItem(int itemId, String itemName, String bookingType, int quantity, double price) {
        this.itemId = itemId;
        this.itemName = itemName;
        this.bookingType = bookingType != null ? bookingType.toLowerCase() : "";
        this.quantity = quantity > 0 ? quantity : 1;
        this.price = price;
        updateTotalPrice();
    }

    // Constructor with customer info
    public CartItem(int itemId, String itemName, String bookingType, int quantity, double price,
                    String customerName, String bookingDate, String bookingTime) {
        this.itemId = itemId;
        this.itemName = itemName;
        this.bookingType = bookingType != null ? bookingType.toLowerCase() : "";
        this.quantity = quantity > 0 ? quantity : 1;
        this.price = price;
        this.customerName = customerName;
        this.bookingDate = bookingDate;
        this.bookingTime = bookingTime;
        updateTotalPrice();
    }

    // GETTERS
    public int getItemId() { 
        return itemId; 
    }
    
    public String getItemName() { 
        return itemName; 
    }
    
    public String getBookingType() { 
        return bookingType; 
    }
    
    public int getQuantity() { 
        return quantity > 0 ? quantity : 1; 
    }
    
    public double getPrice() { 
        return price; 
    }
    
    public double getTotalPrice() { 
        return totalPrice; 
    }
    
    public String getFlightLogo() { 
        return flightLogo; 
    }
    
    public String getTrainLogo() { 
        return trainLogo; 
    }
    
    public String getTourImage() { 
        return tourImage; 
    }
    
    public String getImageUrl() { 
        return imageUrl; 
    }
    
    public String getLocation() { 
        return location; 
    }
    
    public int getDuration() { 
        return duration; 
    }
    
    public String getContactNumber() { 
        return contactNumber; 
    }
    
    public double getRating() { 
        return rating; 
    }
    
    public int getCapacityAdults() { 
        return capacityAdults; 
    }
    
    public int getCapacityChildren() { 
        return capacityChildren; 
    }
    
    public int getChildQty() { 
        return Math.max(0, childQty); 
    }
    
    public int getNights() { 
        return nights > 0 ? nights : 1; 
    }
    
    public double getChildDiscount() { 
        return childDiscount; 
    }
    
    public String getCustomerName() { 
        return customerName; 
    }
    
    public String getBookingDate() { 
        return bookingDate; 
    }
    
    public String getBookingTime() { 
        return bookingTime; 
    }

    // SETTERS
    public void setItemId(int itemId) { 
        this.itemId = itemId; 
    }
    
    public void setItemName(String itemName) { 
        this.itemName = itemName; 
    }
    
    public void setBookingType(String bookingType) { 
        this.bookingType = bookingType != null ? bookingType.toLowerCase() : ""; 
        updateTotalPrice(); 
    }
    
    public void setQuantity(int quantity) { 
        this.quantity = quantity > 0 ? quantity : 1; 
        updateTotalPrice(); 
    }
    
    public void setPrice(double price) { 
        this.price = price; 
        updateTotalPrice(); 
    }
    
    public void setTotalPrice(double totalPrice) { 
        this.totalPrice = totalPrice; 
    }
    
    public void setFlightLogo(String flightLogo) { 
        this.flightLogo = flightLogo; 
    }
    
    public void setTrainLogo(String trainLogo) { 
        this.trainLogo = trainLogo; 
    }
    
    public void setTourImage(String tourImage) { 
        this.tourImage = tourImage; 
    }
    
    public void setImageUrl(String imageUrl) { 
        this.imageUrl = imageUrl; 
    }
    
    public void setLocation(String location) { 
        this.location = location; 
    }
    
    public void setDuration(int duration) { 
        this.duration = duration; 
    }
    
    public void setContactNumber(String contactNumber) { 
        this.contactNumber = contactNumber; 
    }
    
    public void setRating(double rating) { 
        this.rating = rating; 
    }
    
    public void setCapacityAdults(int capacityAdults) { 
        this.capacityAdults = capacityAdults; 
    }
    
    public void setCapacityChildren(int capacityChildren) { 
        this.capacityChildren = capacityChildren; 
    }
    
    public void setChildQty(int childQty) { 
        this.childQty = Math.max(0, childQty); 
        updateTotalPrice(); 
    }
    
    public void setNights(int nights) { 
        this.nights = Math.max(1, nights); 
        updateTotalPrice(); 
    }
    
    public void setChildDiscount(double childDiscount) { 
        this.childDiscount = childDiscount; 
        updateTotalPrice(); 
    }
    
    public void setCustomerName(String customerName) { 
        this.customerName = customerName; 
    }
    
    public void setBookingDate(String bookingDate) { 
        this.bookingDate = bookingDate; 
    }
    
    public void setBookingTime(String bookingTime) { 
        this.bookingTime = bookingTime; 
    }

    // BUSINESS LOGIC METHODS
    
    /**
     * Updates the total price based on booking type
     * Hotel: (adults * full_price + children * discounted_price) * nights
     * Other services: quantity * price
     */
    private void updateTotalPrice() {
        if ("hotel".equalsIgnoreCase(this.bookingType)) {
            // Hotel pricing calculation
            double adultTotal = getQuantity() * this.price;
            double childTotal = getChildQty() * (this.price * this.childDiscount);
            this.totalPrice = (adultTotal + childTotal) * getNights();
        } else {
            // Standard pricing for flights, trains, tours, food
            this.totalPrice = this.price * getQuantity();
        }
    }
    
    /**
     * Force recalculation of total price
     * Useful when external factors change
     */
    public void recalculateTotalPrice() {
        updateTotalPrice();
    }
    
    /**
     * Get formatted total price as string
     */
    public String getFormattedTotalPrice() {
        return String.format("₹%.2f", this.totalPrice);
    }
    
    /**
     * Get formatted unit price as string
     */
    public String getFormattedPrice() {
        return String.format("₹%.2f", this.price);
    }
    
    /**
     * Check if this is a hotel booking
     */
    public boolean isHotelBooking() {
        return "hotel".equalsIgnoreCase(this.bookingType);
    }
    
    /**
     * Get total number of people (adults + children)
     */
    public int getTotalPeople() {
        if (isHotelBooking()) {
            return getQuantity() + getChildQty();
        }
        return getQuantity();
    }
    
    /**
     * Get booking summary string
     */
    public String getBookingSummary() {
        StringBuilder summary = new StringBuilder();
        summary.append(this.itemName);
        
        if (isHotelBooking()) {
            summary.append(" - ").append(getQuantity()).append(" Adult(s)");
            if (getChildQty() > 0) {
                summary.append(", ").append(getChildQty()).append(" Child(ren)");
            }
            summary.append(" for ").append(getNights()).append(" night(s)");
        } else {
            summary.append(" - Quantity: ").append(getQuantity());
        }
        
        return summary.toString();
    }
    
    /**
     * Validate CartItem data
     */
    public boolean isValid() {
        return this.itemId > 0 && 
               this.itemName != null && !this.itemName.trim().isEmpty() &&
               this.bookingType != null && !this.bookingType.trim().isEmpty() &&
               this.quantity > 0 && 
               this.price >= 0;
    }
    
    @Override
    public String toString() {
        return String.format("CartItem{id=%d, name='%s', type='%s', qty=%d, price=%.2f, total=%.2f}", 
                           this.itemId, this.itemName, this.bookingType, this.quantity, this.price, this.totalPrice);
    }
    
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        
        CartItem cartItem = (CartItem) obj;
        return this.itemId == cartItem.itemId && 
               this.bookingType.equals(cartItem.bookingType);
    }
    
    @Override
    public int hashCode() {
        return Integer.hashCode(this.itemId) + this.bookingType.hashCode();
    }
}
