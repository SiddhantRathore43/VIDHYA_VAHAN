package org.example.bus.repository;

import java.util.Optional;

import org.example.bus.model.Bus;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.repository.query.Param;

public interface BusRepository extends JpaRepository<Bus, Long> {

    @Query("SELECT DISTINCT s.stopName FROM BusStop s ORDER BY s.stopName")
    java.util.List<String> findAllDistinctStopNames();

    boolean existsByBusNumberAndIdNot(String busNumber, Long id);

    boolean existsByBusNumber(String busNumber);

    @Override
    @EntityGraph(attributePaths = "stops")
    java.util.List<Bus> findAll();

    @EntityGraph(attributePaths = "stops")
    Optional<Bus> findWithStopsById(Long id);

    @EntityGraph(attributePaths = "stops")
    @Query("""
            select distinct b
            from Bus b
            join b.stops sourceStop
            join b.stops destinationStop
            where lower(sourceStop.stopName) = lower(:source)
              and lower(destinationStop.stopName) = lower(:destination)
              and sourceStop.stopOrder <> destinationStop.stopOrder
            """)
    java.util.List<Bus> findBySourceAndDestination(@Param("source") String source,
                                                   @Param("destination") String destination);
}
