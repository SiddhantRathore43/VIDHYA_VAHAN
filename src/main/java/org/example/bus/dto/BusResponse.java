package org.example.bus.dto;

import java.util.List;

public class BusResponse {

    private final Long id;
    private final String busNumber;
    private final String name;
    private final String route;
    private final int capacity;
    private final String campusLocation;
    private final String driverName;
    private final String status;
    private final int speed;
    private final String currentLocation;
    private final String source;
    private final String destination;
    private final String departureTime;
    private final String arrivalTime;
    private final boolean reversed;
    private final List<BusStopResponse> stops;

    public BusResponse(Long id, String busNumber, String name, String route, int capacity, String campusLocation, String driverName,
                       String status, int speed, String currentLocation, List<BusStopResponse> stops) {
        this(id, busNumber, name, route, capacity, campusLocation, driverName, status, speed, currentLocation, null, null, null, null, false, stops);
    }

    public BusResponse(Long id, String busNumber, String name, String route, int capacity, String campusLocation, String driverName,
                       String status, int speed, String currentLocation, String source, String destination,
                       String departureTime, String arrivalTime, boolean reversed, List<BusStopResponse> stops) {
        this.id = id;
        this.busNumber = busNumber;
        this.name = name;
        this.route = route;
        this.capacity = capacity;
        this.campusLocation = campusLocation;
        this.driverName = driverName;
        this.status = status;
        this.speed = speed;
        this.currentLocation = currentLocation;
        this.source = source;
        this.destination = destination;
        this.departureTime = departureTime;
        this.arrivalTime = arrivalTime;
        this.reversed = reversed;
        this.stops = stops;
    }

    public Long getId() {
        return id;
    }

    public String getBusNumber() {
        return busNumber;
    }

    public String getName() {
        return name;
    }

    public String getRoute() {
        return route;
    }

    public int getCapacity() {
        return capacity;
    }

    public String getCampusLocation() {
        return campusLocation;
    }

    public String getDriverName() {
        return driverName;
    }

    public String getStatus() {
        return status;
    }

    public int getSpeed() {
        return speed;
    }

    public String getCurrentLocation() {
        return currentLocation;
    }

    public String getSource() {
        return source;
    }

    public String getDestination() {
        return destination;
    }

    public String getDepartureTime() {
        return departureTime;
    }

    public String getArrivalTime() {
        return arrivalTime;
    }

    public boolean isReversed() {
        return reversed;
    }

    public List<BusStopResponse> getStops() {
        return stops;
    }
}
