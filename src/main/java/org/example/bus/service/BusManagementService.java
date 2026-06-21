package org.example.bus.service;

import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.concurrent.ThreadLocalRandom;

import org.example.bus.dto.BusRequest;
import org.example.bus.dto.BusResponse;
import org.example.bus.dto.BusStopRequest;
import org.example.bus.dto.BusStopResponse;
import org.example.bus.model.Bus;
import org.example.bus.model.BusStop;
import org.example.bus.repository.BusRepository;
import org.springframework.cache.annotation.CacheEvict;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
/**
 * Implements admin-side bus CRUD operations and stop-to-campus mapping rules.
 */
public class BusManagementService {

    private static final String DEFAULT_LNCT_CAMPUS_LOCATION = "LNCT Campus";
    private static final Map<String, double[]> LNCT_CAMPUS_LOCATIONS = Map.of(
            DEFAULT_LNCT_CAMPUS_LOCATION, new double[]{23.2518, 77.5244},
            "Academic Block", new double[]{23.2523, 77.5251},
            "Hostel Block", new double[]{23.2509, 77.5236},
            "Admin Block", new double[]{23.2514, 77.5249}
    );


    private final BusRepository busRepository;

    public BusManagementService(BusRepository busRepository) {
        this.busRepository = busRepository;
    }

    @Transactional
    /**
     * Loads every bus for the admin dashboard and backfills missing campus values when required.
     *
     * @return list of buses with ordered stop details
     */
    public List<BusResponse> getAllBuses() {
        return busRepository.findAll().stream()
                .peek(this::applyDefaultCampusLocations)
                .map(this::toResponse)
                .toList();
    }

    @Cacheable("stopNames")
    @Transactional(readOnly = true)
    public List<String> getAllStopNames() {
        return busRepository.findAllDistinctStopNames();
    }

    @Cacheable(value = "busSearch", key = "#source.toLowerCase() + '-' + #destination.toLowerCase()")
    @Transactional(readOnly = true)
    public List<BusResponse> searchBuses(String source, String destination) {
        String normalizedSource = normalizeRequiredValue(source, "Source is required");
        String normalizedDestination = normalizeRequiredValue(destination, "Destination is required");

        if (normalizedSource.equalsIgnoreCase(normalizedDestination)) {
            throw new IllegalArgumentException("Source and destination cannot be the same");
        }

        return busRepository.findBySourceAndDestination(normalizedSource, normalizedDestination).stream()
                .map(bus -> toSearchResponse(bus, normalizedSource, normalizedDestination))
                .toList();
    }

    @CacheEvict(value = {"busSearch", "stopNames"}, allEntries = true)
    @Transactional
    public BusResponse createBus(BusRequest request) {
        if (busRepository.existsByBusNumber(request.getBusNumber())) {
            throw new IllegalArgumentException("Bus number already exists");
        }
        Bus bus = new Bus();
        applyRequest(bus, request);
        return toResponse(busRepository.save(bus));
    }

    @CacheEvict(value = {"busSearch", "stopNames"}, allEntries = true)
    @Transactional
    public BusResponse updateBus(Long id, BusRequest request) {
        Bus bus = busRepository.findWithStopsById(id)
                .orElseThrow(() -> new IllegalArgumentException("Bus not found"));

        if (busRepository.existsByBusNumberAndIdNot(request.getBusNumber(), id)) {
            throw new IllegalArgumentException("Bus number already exists");
        }

        applyRequest(bus, request);
        return toResponse(busRepository.save(bus));
    }

    @CacheEvict(value = {"busSearch", "stopNames"}, allEntries = true)
    @Transactional
    public void deleteBus(Long id) {
        Bus bus = busRepository.findWithStopsById(id)
                .orElseThrow(() -> new IllegalArgumentException("Bus not found"));
        busRepository.delete(bus);
    }

    /**
     * Copies request values into the bus entity and rebuilds the ordered stop collection.
     *
     * @param bus target entity being created or updated
     * @param request payload submitted by the admin UI
     */
    private void applyRequest(Bus bus, BusRequest request) {
        bus.setBusNumber(request.getBusNumber());
        bus.setBusName(request.getBusName());
        bus.setRouteName(request.getRouteName());
        bus.setDriverName(request.getDriverName());
        bus.setStatus(request.getStatus());
        bus.setCapacity(request.getCapacity());
        bus.setCampusLocation(resolveBusCampusLocation(request.getCampusLocation()));
        if (bus.getSpeed() == null) {
            bus.setSpeed(30);
        }

        // Replace the entire stop list so the UI remains the single source of truth.
        bus.getStops().clear();
        List<BusStop> stops = new ArrayList<>();
        for (int i = 0; i < request.getStops().size(); i++) {
            BusStop stop = toStopEntity(request.getStops().get(i), i, bus.getCampusLocation());
            stop.setBus(bus);
            stops.add(stop);
        }
        bus.getStops().addAll(stops);
    }

    /**
     * Builds a stop entity and applies campus coordinates when the stop is the LNCT drop point.
     *
     * @param request stop payload submitted by the admin UI
     * @param order stop sequence within the bus route
     * @param busCampusLocation campus drop location selected for the bus
     * @return fully populated stop entity
     */
    private BusStop toStopEntity(BusStopRequest request, int order, String busCampusLocation) {
        BusStop stop = new BusStop();
        stop.setStopName(request.getStopName());
        stop.setArrivalTime(request.getArrivalTime());
        stop.setStopOrder(order);

        // LNCT stops reuse the selected campus drop location and fixed coordinates.
        if (isLnctCampusStop(request.getStopName())) {
            applyLnctCampusDefaults(stop, busCampusLocation);
        } else {
            // Non-campus stops keep generated coordinates only for route display/tracking.
            stop.setCampusLocation(null);
            stop.setLatitude(randomCoordinate(23.2599));
            stop.setLongitude(randomCoordinate(77.4126));
        }

        return stop;
    }

    /**
     * Generates a nearby coordinate so non-campus stops still render on the map.
     *
     * @param base base latitude or longitude around which to randomize
     * @return randomized coordinate value
     */
    private double randomCoordinate(double base) {
        return base + (ThreadLocalRandom.current().nextDouble() - 0.5) * 0.1;
    }

    /**
     * Converts a bus entity and its stops into the response shape expected by the frontend.
     *
     * @param bus persisted bus entity
     * @return API response with ordered stops and current-location summary
     */
    private BusResponse toResponse(Bus bus) {
        List<BusStopResponse> stops = bus.getStops().stream()
                .map(stop -> new BusStopResponse(
                        stop.getId(),
                        stop.getStopName(),
                        stop.getArrivalTime(),
                        stop.getCampusLocation(),
                        stop.getLatitude(),
                        stop.getLongitude()))
                .toList();

        String currentLocation = stops.isEmpty() ? "" : stops.get(0).getName();

        return new BusResponse(
                bus.getId(),
                bus.getBusNumber(),
                bus.getBusName(),
                bus.getRouteName(),
                bus.getCapacity(),
                bus.getCampusLocation(),
                bus.getDriverName(),
                bus.getStatus(),
                bus.getSpeed() == null ? 30 : bus.getSpeed(),
                currentLocation,
                stops
        );
    }

    /**
     * Converts a bus entity into a search result enriched with source/destination timing details.
     *
     * @param bus persisted bus entity
     * @param source requested source stop
     * @param destination requested destination stop
     * @return search response containing timing information for the selected route segment
     */
    private static final DateTimeFormatter TIME_FMT =
            DateTimeFormatter.ofPattern("hh:mm a", Locale.US);

    private static final Map<String, LocalTime> SHIFT_DEPARTURE_TIMES = Map.of(
            "shift 1", LocalTime.of(16, 0),
            "shift 2", LocalTime.of(17, 30)
    );

    private BusResponse toSearchResponse(Bus bus, String source, String destination) {
        BusStop sourceStop = findStop(bus, source)
                .orElseThrow(() -> new IllegalArgumentException("Source stop not found for bus " + bus.getBusNumber()));
        BusStop destinationStop = findStop(bus, destination)
                .orElseThrow(() -> new IllegalArgumentException("Destination stop not found for bus " + bus.getBusNumber()));

        boolean reversed = sourceStop.getStopOrder() > destinationStop.getStopOrder();

        if (!reversed) {
            return new BusResponse(
                    bus.getId(), bus.getBusNumber(), bus.getBusName(), bus.getRouteName(),
                    bus.getCapacity(), bus.getCampusLocation(), bus.getDriverName(), bus.getStatus(),
                    bus.getSpeed() == null ? 30 : bus.getSpeed(),
                    sourceStop.getStopName(), sourceStop.getStopName(), destinationStop.getStopName(),
                    sourceStop.getArrivalTime(), destinationStop.getArrivalTime(),
                    false, toStopResponses(bus));
        }

        LocalTime collegeDeparture = detectShiftDeparture(bus);
        BusStop collegeStop = findStop(bus, "LNCT College").orElse(sourceStop);
        long morningCollegeMinutes = parseMinutesSinceMidnight(collegeStop.getArrivalTime());

        String estDepartTime = formatTime(collegeDeparture);
        long offsetFromCollege = morningCollegeMinutes - parseMinutesSinceMidnight(destinationStop.getArrivalTime());
        String estArriveTime = formatTime(collegeDeparture.plusMinutes(Math.abs(offsetFromCollege)));

        List<BusStopResponse> reversedStops = buildReversedStops(bus, collegeDeparture, morningCollegeMinutes);

        return new BusResponse(
                bus.getId(), bus.getBusNumber(), bus.getBusName(), bus.getRouteName(),
                bus.getCapacity(), bus.getCampusLocation(), bus.getDriverName(), bus.getStatus(),
                bus.getSpeed() == null ? 30 : bus.getSpeed(),
                sourceStop.getStopName(), sourceStop.getStopName(), destinationStop.getStopName(),
                estDepartTime, estArriveTime,
                true, reversedStops);
    }

    private LocalTime detectShiftDeparture(Bus bus) {
        String routeLower = bus.getRouteName() != null ? bus.getRouteName().toLowerCase() : "";
        String nameLower = bus.getBusName() != null ? bus.getBusName().toLowerCase() : "";
        for (var entry : SHIFT_DEPARTURE_TIMES.entrySet()) {
            if (routeLower.contains(entry.getKey()) || nameLower.contains(entry.getKey())) {
                return entry.getValue();
            }
        }
        return SHIFT_DEPARTURE_TIMES.get("shift 1");
    }

    private List<BusStopResponse> buildReversedStops(Bus bus, LocalTime collegeDeparture, long morningCollegeMinutes) {
        List<BusStop> sorted = new ArrayList<>(bus.getStops());
        sorted.sort((a, b) -> Integer.compare(b.getStopOrder(), a.getStopOrder()));

        return sorted.stream().map(stop -> {
            long morningMinutes = parseMinutesSinceMidnight(stop.getArrivalTime());
            long offset = morningCollegeMinutes - morningMinutes;
            String estTime = formatTime(collegeDeparture.plusMinutes(Math.abs(offset)));
            return new BusStopResponse(stop.getId(), stop.getStopName(), estTime,
                    stop.getCampusLocation(), stop.getLatitude(), stop.getLongitude());
        }).toList();
    }

    private long parseMinutesSinceMidnight(String timeStr) {
        if (timeStr == null || timeStr.isBlank()) return 0;
        try {
            LocalTime t = LocalTime.parse(timeStr.trim().toUpperCase(), TIME_FMT);
            return t.getHour() * 60L + t.getMinute();
        } catch (Exception e) {
            return 0;
        }
    }

    private String formatTime(LocalTime time) {
        return time.format(TIME_FMT);
    }

    private List<BusStopResponse> toStopResponses(Bus bus) {
        return bus.getStops().stream()
                .map(stop -> new BusStopResponse(
                        stop.getId(),
                        stop.getStopName(),
                        stop.getArrivalTime(),
                        stop.getCampusLocation(),
                        stop.getLatitude(),
                        stop.getLongitude()))
                .toList();
    }

    private java.util.Optional<BusStop> findStop(Bus bus, String stopName) {
        return bus.getStops().stream()
                .filter(stop -> stop.getStopName() != null && stop.getStopName().equalsIgnoreCase(stopName))
                .findFirst();
    }

    /**
     * Applies the selected LNCT campus label and matching coordinates to the final campus stop.
     *
     * @param stop stop entity being populated
     * @param requestedCampusLocation bus-level campus location selected in the UI
     */
    private void applyLnctCampusDefaults(BusStop stop, String requestedCampusLocation) {
        String campusLocation = normalizeCampusLocation(requestedCampusLocation);
        if (isBlank(campusLocation) || !LNCT_CAMPUS_LOCATIONS.containsKey(campusLocation)) {
            campusLocation = DEFAULT_LNCT_CAMPUS_LOCATION;
        }

        double[] coordinates = LNCT_CAMPUS_LOCATIONS.get(campusLocation);
        stop.setCampusLocation(campusLocation);
        stop.setLatitude(coordinates[0]);
        stop.setLongitude(coordinates[1]);
    }

    /**
     * Checks whether the stop is the LNCT campus drop point.
     *
     * @param stopName route stop name
     * @return {@code true} when the stop is LNCT College
     */
    private boolean isLnctCampusStop(String stopName) {
        return Objects.nonNull(stopName) && "LNCT College".equalsIgnoreCase(stopName.trim());
    }

    /**
     * Backfills missing bus-level and LNCT stop-level campus values for older records.
     *
     * @param bus persisted bus entity being prepared for response
     */
    private void applyDefaultCampusLocations(Bus bus) {
        boolean updated = false;
        if (isBlank(bus.getCampusLocation())) {
            bus.setCampusLocation(DEFAULT_LNCT_CAMPUS_LOCATION);
            updated = true;
        }

        // Keep the final LNCT stop aligned with the bus-level campus drop location.
        for (BusStop stop : bus.getStops()) {
            if (isLnctCampusStop(stop.getStopName()) && isBlank(stop.getCampusLocation())) {
                applyLnctCampusDefaults(stop, bus.getCampusLocation());
                updated = true;
            }
        }

        if (updated) {
            busRepository.save(bus);
        }
    }

    /**
     * Trims blank campus values to {@code null} for simpler downstream handling.
     *
     * @param campusLocation raw campus value from the request or entity
     * @return normalized campus value or {@code null}
     */
    private String normalizeCampusLocation(String campusLocation) {
        return isBlank(campusLocation) ? null : campusLocation.trim();
    }

    /**
     * Resolves the effective bus-level campus location and falls back to the default when needed.
     *
     * @param campusLocation raw campus value from the request
     * @return supported campus location label
     */
    private String resolveBusCampusLocation(String campusLocation) {
        String normalized = normalizeCampusLocation(campusLocation);
        if (isBlank(normalized) || !LNCT_CAMPUS_LOCATIONS.containsKey(normalized)) {
            return DEFAULT_LNCT_CAMPUS_LOCATION;
        }
        return normalized;
    }

    private String normalizeRequiredValue(String value, String message) {
        String normalized = normalizeCampusLocation(value);
        if (isBlank(normalized)) {
            throw new IllegalArgumentException(message);
        }
        return normalized;
    }

    /**
     * Checks whether a string is {@code null}, empty, or whitespace-only.
     *
     * @param value input value to test
     * @return {@code true} when the value has no meaningful content
     */
    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
    }
}
