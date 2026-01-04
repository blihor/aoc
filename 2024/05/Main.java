import java.io.BufferedReader;
import java.io.FileReader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class Main {
    public static void main(String[] args) {
    }

    public static List<String> readInput(String inputPath) {
        try {
            BufferedReader reader = new BufferedReader(new FileReader(inputPath));
            List<String> input = new ArrayList<>();
            String line;

            while ((line = reader.readLine()) != null) {
                input.add(line);
            }

            return input;
        } catch (Exception e) {
            return null;
        }
    }

    public static Map<Integer, List<Integer>> constructGraph(List<String> edges) {
        Map<Integer, List<Integer>> adj = new HashMap<>();

        for (String edge : edges) {
            int delimiteriIndex = edge.indexOf('|');
            int source = Integer.valueOf(edge.substring(0, delimiteriIndex));
            int destination = Integer.valueOf(edge.substring(delimiteriIndex, edge.length()));

            if (!adj.containsKey(source)) {
                adj.put(source, new ArrayList<>());
            }

            adj.get(source).add(destination);
        }

        return adj;
    }
}
