package MASTER.Dto;
import java.math.BigDecimal;

public class HotelDto {
    private int id;
    private String hotel_name;
    private String location;
    private BigDecimal price_per_night;
    private String contact_number;
    private String email;
    private int capacity_adults;
    private int capacity_children;
    private BigDecimal rating;
    private String image_url;

    // Default Constructor
    public HotelDto() {
    }

    // Parameterized Constructor
    public HotelDto(int id, String hotel_name, String location, BigDecimal price_per_night,
                   String contact_number, String email, int capacity_adults, int capacity_children,
                   BigDecimal rating, String image_url) {
        this.id = id;
        this.hotel_name = hotel_name;
        this.location = location;
        this.price_per_night = price_per_night;
        this.contact_number = contact_number;
        this.email = email;
        this.capacity_adults = capacity_adults;
        this.capacity_children = capacity_children;
        this.rating = rating;
        this.image_url = image_url;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getHotel_name() {
        return hotel_name;
    }

    public void setHotel_name(String hotel_name) {
        this.hotel_name = hotel_name;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public BigDecimal getPrice_per_night() {
        return price_per_night;
    }

    public void setPrice_per_night(BigDecimal price_per_night) {
        this.price_per_night = price_per_night;
    }

    public String getContact_number() {
        return contact_number;
    }

    public void setContact_number(String contact_number) {
        this.contact_number = contact_number;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public int getCapacity_adults() {
        return capacity_adults;
    }

    public void setCapacity_adults(int capacity_adults) {
        this.capacity_adults = capacity_adults;
    }

    public int getCapacity_children() {
        return capacity_children;
    }

    public void setCapacity_children(int capacity_children) {
        this.capacity_children = capacity_children;
    }

    public BigDecimal getRating() {
        return rating;
    }

    public void setRating(BigDecimal rating) {
        this.rating = rating;
    }

    public String getImage_url() {
        return image_url;
    }

    public void setImage_url(String image_url) {
        this.image_url = image_url;
    }

    // ✅ NEW: Helper Methods for JSP
    
    /**
     * Get rating as int value for star display in JSP
     * @return rating as int (0 if null)
     */
    public int getRatingAsInt() {
        return (rating != null) ? rating.intValue() : 0;
    }

    /**
     * Get price as double for easier display in JSP
     * @return price as double (0.0 if null)
     */
    public double getPriceAsDouble() {
        return (price_per_night != null) ? price_per_night.doubleValue() : 0.0;
    }

    /**
     * Get formatted price as string with currency symbol
     * @return formatted price string
     */
    public String getFormattedPrice() {
        if (price_per_night != null) {
            return "₹" + String.format("%.2f", price_per_night.doubleValue());
        }
        return "₹0.00";
    }

    /**
     * Check if hotel has a valid rating
     * @return true if rating is not null and greater than 0
     */
    public boolean hasRating() {
        return rating != null && rating.compareTo(BigDecimal.ZERO) > 0;
    }

    /**
     * Get hotel capacity as total (adults + children)
     * @return total capacity
     */
    public int getTotalCapacity() {
        return capacity_adults + capacity_children;
    }

    /**
     * Check if hotel has image URL
     * @return true if image URL is not null and not empty
     */
    public boolean hasImage() {
        return image_url != null && !image_url.trim().isEmpty();
    }

    /**
     * Get safe image URL (returns default if null/empty)
     * @return image URL or default hotel image
     */
    public String getSafeImageUrl() {
        if (hasImage()) {
            return image_url;
        }
        return "https://images.unsplash.com/photo-1564501049412-61c2a3083791";
    }

    /**
     * Get hotel name safely (returns "Unknown Hotel" if null/empty)
     * @return hotel name or default
     */
    public String getSafeHotelName() {
        return (hotel_name != null && !hotel_name.trim().isEmpty()) ? 
               hotel_name : "Unknown Hotel";
    }

    /**
     * Get location safely (returns "Unknown Location" if null/empty)
     * @return location or default
     */
    public String getSafeLocation() {
        return (location != null && !location.trim().isEmpty()) ? 
               location : "Unknown Location";
    }

    /**
     * Get contact number safely (returns "N/A" if null/empty)
     * @return contact number or default
     */
    public String getSafeContactNumber() {
        return (contact_number != null && !contact_number.trim().isEmpty()) ? 
               contact_number : "N/A";
    }

    /**
     * Get email safely (returns "N/A" if null/empty)
     * @return email or default
     */
    public String getSafeEmail() {
        return (email != null && !email.trim().isEmpty()) ? 
               email : "N/A";
    }

    @Override
    public String toString() {
        return "HotelDto{" +
                "id=" + id +
                ", hotel_name='" + hotel_name + '\'' +
                ", location='" + location + '\'' +
                ", price_per_night=" + price_per_night +
                ", contact_number='" + contact_number + '\'' +
                ", email='" + email + '\'' +
                ", capacity_adults=" + capacity_adults +
                ", capacity_children=" + capacity_children +
                ", rating=" + rating +
                ", image_url='" + image_url + '\'' +
                '}';
    }
}
