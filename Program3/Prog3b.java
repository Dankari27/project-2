// This program checks if you can fly from one city to another using one or more flights.

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

public class Prog3b {

    // Holds each city and the list of cities it has a direct flight to.
    private static final Map<String, List<String>> flights = new HashMap<>();

    // Adds one direct one-way flight to the map.
    private static void addFlight(String from, String to) {
        flights.computeIfAbsent(from, k -> new ArrayList<>()).add(to);
    }

    // Loads all the direct flights from the graph.
    private static void loadFlights() {
        addFlight("fresno", "seattle");
        addFlight("fresno", "albany");
        addFlight("fresno", "boston");
        addFlight("seattle", "omaha");
        addFlight("seattle", "dallas");
        addFlight("omaha", "albany");
        addFlight("omaha", "atlanta");
        addFlight("albany", "seattle");
        addFlight("albany", "dallas");
        addFlight("dallas", "seattle");
        addFlight("dallas", "albany");
        addFlight("atlanta", "dallas");
        addFlight("atlanta", "albany");
        addFlight("atlanta", "boston");
    }

    // Starts the search with an empty list of visited cities.
    private static boolean hasRoute(String from, String to) {
        return search(from, to, new HashSet<>());
    }

    // Tries every direct flight out of a city, skipping cities we already visited so we never loop forever.
    private static boolean search(String current, String to, Set<String> visited) {
        visited.add(current);
        for (String next : flights.getOrDefault(current, new ArrayList<>())) {
            if (next.equals(to)) {
                return true;
            }
            if (!visited.contains(next) && search(next, to, visited)) {
                return true;
            }
        }
        return false;
    }

    // Reads the two cities from the command line and prints true or false.
    public static void main(String[] args) {
        if (args.length != 2) {
            System.out.println("Usage: java -jar prog3b.jar <fromCity> <toCity>");
            return;
        }

        // Clean up the city names so "Omaha," and "omaha" are treated the same.
        String from = args[0].replace(",", "").trim().toLowerCase();
        String to = args[1].replace(",", "").trim().toLowerCase();

        loadFlights();
        System.out.println(hasRoute(from, to) + ".");
    }
}
