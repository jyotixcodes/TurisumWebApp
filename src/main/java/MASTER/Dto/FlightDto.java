package MASTER.Dto;

import java.sql.Date;
import java.sql.Time;

public class FlightDto {
	private String flight_name;
    private String flight_no;
    private String origin;
    private String destination;
    private Date flight_date;
    private Time takeoff_time;
    private Time landing_time;
    private double price;
	public String getFlight_name() {
		return flight_name;
	}
	public void setFlight_name(String flight_name) {
		this.flight_name = flight_name;
	}
	public String getFlight_no() {
		return flight_no;
	}
	public void setFlight_no(String flight_no) {
		this.flight_no = flight_no;
	}
	public String getOrigin() {
		return origin;
	}
	public void setOrigin(String origin) {
		this.origin = origin;
	}
	public String getDestination() {
		return destination;
	}
	public void setDestination(String destination) {
		this.destination = destination;
	}
	public Date getFlight_date() {
		return flight_date;
	}
	public void setFlight_date(Date flight_date) {
		this.flight_date = flight_date;
	}
	public Time getTakeoff_time() {
		return takeoff_time;
	}
	public void setTakeoff_time(Time takeoff_time) {
		this.takeoff_time = takeoff_time;
	}
	public Time getLanding_time() {
		return landing_time;
	}
	public void setLanding_time(Time landing_time) {
		this.landing_time = landing_time;
	}
	public double getPrice() {
		return price;
	}
	public void setPrice(double price) {
		this.price = price;
	}
	

}