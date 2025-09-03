package MASTER.Dto;

import java.sql.Timestamp;

/**
 * Data Transfer Object for Tour Package
 * Matches the MySQL tours table structure
 */
public class TourDto {
    
    // Primary fields matching MySQL table
    private int id;
    private String name;
    private int duration;
    private double price;
    private String description;
    private String location;
    private String imageUrl;
    private String category;
    private int maxCapacity;
    private boolean isActive;
    private Timestamp createdDate;
    private Timestamp updatedDate;

    /**
     * Default constructor
     */
    public TourDto() {
        this.isActive = true;
        this.category = "General";
        this.maxCapacity = 20;
        this.createdDate = new Timestamp(System.currentTimeMillis());
    }

    /**
     * Parameterized constructor for basic tour creation
     */
    public TourDto(String name, int duration, double price, String description) {
        this();
        this.name = name;
        this.duration = duration;
        this.price = price;
        this.description = description;
    }

    /**
     * Full parameterized constructor
     */
    public TourDto(int id, String name, int duration, double price, String description, 
                   String location, String imageUrl) {
        this();
        this.id = id;
        this.name = name;
        this.duration = duration;
        this.price = price;
        this.description = description;
        this.location = location;
        this.imageUrl = imageUrl;
    }

    // ========== Getters and Setters ==========
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public int getDuration() { return duration; }
    public void setDuration(int duration) { this.duration = duration; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public int getMaxCapacity() { return maxCapacity; }
    public void setMaxCapacity(int maxCapacity) { this.maxCapacity = maxCapacity; }

    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { this.isActive = active; }

    public Timestamp getCreatedDate() { return createdDate; }
    public void setCreatedDate(Timestamp createdDate) { this.createdDate = createdDate; }

    public Timestamp getUpdatedDate() { return updatedDate; }
    public void setUpdatedDate(Timestamp updatedDate) { this.updatedDate = updatedDate; }

    // ========== Utility Methods ==========

    public String getFormattedPrice() {
        return String.format("₹%.2f", this.price);
    }

    public String getFormattedDuration() {
        return this.duration + " day" + (this.duration > 1 ? "s" : "");
    }

    public String getShortDescription(int maxLength) {
        if (this.description == null) return "";
        if (this.description.length() <= maxLength) return this.description;
        return this.description.substring(0, maxLength) + "...";
    }

    public boolean hasImage() {
        return this.imageUrl != null && !this.imageUrl.trim().isEmpty();
    }

    public boolean isValid() {
        return this.name != null && !this.name.trim().isEmpty() &&
               this.duration > 0 && this.price >= 0;
    }

    public void updateTimestamp() {
        this.updatedDate = new Timestamp(System.currentTimeMillis());
    }

    @Override
    public String toString() {
        return "TourDto{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", duration=" + duration +
                ", price=" + price +
                ", location='" + location + '\'' +
                ", category='" + category + '\'' +
                ", isActive=" + isActive +
                '}';
    }
}
