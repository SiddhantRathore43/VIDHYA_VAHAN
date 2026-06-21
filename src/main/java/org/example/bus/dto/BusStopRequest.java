package org.example.bus.dto;

import jakarta.validation.constraints.NotBlank;

public class BusStopRequest {

    @NotBlank(message = "Stop name is required")
    private String stopName;

    @NotBlank(message = "Arrival time is required")
    private String arrivalTime;

    private String campusLocation;

    public String getStopName() {
        return stopName;
    }

    public void setStopName(String stopName) {
        this.stopName = stopName;
    }

    public String getArrivalTime() {
        return arrivalTime;
    }

    public void setArrivalTime(String arrivalTime) {
        this.arrivalTime = arrivalTime;
    }

    public String getCampusLocation() {
        return campusLocation;
    }

    public void setCampusLocation(String campusLocation) {
        this.campusLocation = campusLocation;
    }
}
