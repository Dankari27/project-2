// This program checks if you can fly from one city to another using one or more flights.

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;

public class Prog3b {

    // holds each city and the list of cities it has a direct flight to
    private static HashMap<String, ArrayList<String>> flights = new HashMap<String, ArrayList<String>>();

    // adds one direct one way flight to the map.
    private static void addFlight(String from, String to) {
        if (!flights.containsKey(from)) {
            flights.put(from, new ArrayList<String>());
        }
        flights.get(from).add(to);
    }

    // Loads all the direct flights from the graph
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

    // starts the search with an empty set of visited cities
    private static boolean hasRoute(String from, String to) {
        HashSet<String> visited = new HashSet<String>();
        return search(from, to, visited);
    }

    // tries every direct flight out of a city skipping cities we already visited so
    // we never loop forever.
    private static boolean search(String current, String to, HashSet<String> visited) {
        visited.add(current);

        // A city with no flights out cannot lead anywhere.
        if (!flights.containsKey(current)) {
            return false;
        }

        ArrayList<String> nextCities = flights.get(current);
        for (int i = 0; i < nextCities.size(); i++) {
            String next = nextCities.get(i);

            // We found the city we were looking for
            if (next.equals(to)) {
                return true;
            }

            // Keep searching from this city if we have not been there yet.
            if (!visited.contains(next)) {
                boolean found = search(next, to, visited);
                if (found) {
                    return true;
                }
            }
        }
        return false;
    }

    // reads the two cities from the command line and prints true or false.
    public static void main(String[] args) {
        if (args.length != 2) {
            System.out.println("Usage: java -jar prog3b.jar <fromCity> <toCity>");
            return;
        }

        // clean up the city names so "Omaha," and "omaha" are treated the same
        String from = args[0].replace(",", "").trim().toLowerCase();
        String to = args[1].replace(",", "").trim().toLowerCase();

        loadFlights();

        boolean answer = hasRoute(from, to);
        if (answer) {
            System.out.println("true.");
        } else {
            System.out.println("false.");
        }
    }
}
