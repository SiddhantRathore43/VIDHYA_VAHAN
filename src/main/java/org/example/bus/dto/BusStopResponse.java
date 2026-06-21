package org.example.bus.dto;

public class BusStopResponse {

    private final Long id;
    private final String name;
    private final String time;
    private final String campusLocation;
    private final double latitude;
    private final double longitude;

    public BusStopResponse(Long id, String name, String time, String campusLocation, double latitude, double longitude) {
        this.id = id;
        this.name = name;
        this.time = time;
        this.campusLocation = campusLocation;
        this.latitude = latitude;
        this.longitude = longitude;
    }

    public Long getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getTime() {
        return time;
    }

    public String getCampusLocation() {
        return campusLocation;
    }

    public double getLatitude() {
        return latitude;
    }

    public double getLongitude() {
        return longitude;
    }
}
