// This program checks if you can fly from one city to another using one or more flights.

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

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

    // TODO: Search the flights to see if a route exists (not done yet, always says false for now).
    private static boolean hasRoute(String from, String to) {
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
