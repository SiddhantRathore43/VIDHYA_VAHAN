package org.example.bus.controller;

import java.util.List;

import org.example.bus.dto.BusRequest;
import org.example.bus.dto.BusResponse;
import org.example.bus.service.BusManagementService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import jakarta.validation.Valid;

@RestController
/**
 * Exposes admin-side bus management endpoints.
 */
public class BusManagementController {

    private final BusManagementService busManagementService;

    public BusManagementController(BusManagementService busManagementService) {
        this.busManagementService = busManagementService;
    }

    @GetMapping("/api/stops")
    public ResponseEntity<List<String>> getAllStopNames() {
        return ResponseEntity.ok(busManagementService.getAllStopNames());
    }

    @GetMapping("/api/admin/buses")
    /**
     * Returns all buses and stop details for the admin dashboard.
     *
     * @return list of persisted buses with their ordered stops
     */
    public ResponseEntity<List<BusResponse>> getAllBuses() {
        return ResponseEntity.ok(busManagementService.getAllBuses());
    }

    @GetMapping("/buses/search")
    /**
     * Searches buses between the requested source and destination stops.
     *
     * @param source source stop selected by the user
     * @param destination destination stop selected by the user
     * @return list of matching buses for the selected route segment
     */
    public ResponseEntity<List<BusResponse>> searchBuses(@RequestParam String source,
                                                         @RequestParam String destination) {
        return ResponseEntity.ok(busManagementService.searchBuses(source, destination));
    }

    @PostMapping("/api/admin/buses")
    /**
     * Creates a new bus from the admin bus form.
     *
     * @param request bus details submitted by the admin UI
     * @return created bus payload used to refresh the dashboard
     */
    public ResponseEntity<BusResponse> createBus(@Valid @RequestBody BusRequest request) {
        return ResponseEntity.ok(busManagementService.createBus(request));
    }

    @PutMapping("/api/admin/buses/{id}")
    /**
     * Updates an existing bus and replaces its stop list with the submitted values.
     *
     * @param id bus identifier to update
     * @param request updated bus details from the admin UI
     * @return updated bus payload used to refresh the dashboard
     */
    public ResponseEntity<BusResponse> updateBus(@PathVariable Long id, @Valid @RequestBody BusRequest request) {
        return ResponseEntity.ok(busManagementService.updateBus(id, request));
    }

    @DeleteMapping("/api/admin/buses/{id}")
    /**
     * Deletes the selected bus and its child stops.
     *
     * @param id bus identifier to delete
     * @return empty response when deletion succeeds
     */
    public ResponseEntity<Void> deleteBus(@PathVariable Long id) {
        busManagementService.deleteBus(id);
        return ResponseEntity.noContent().build();
    }
}
