import java.io.BufferedReader;
import java.io.FileReader;
import java.util.ArrayList;
import java.util.List;

public class Main {
    public static void main(String[] args) {
        List<String> input = readInput("/home/ihor/Documents/advent-of-code/2024/04/test.in");
        System.out.println(countInstances(input));
    }

    public static List<String> readInput(String filePath) {
        List<String> input = new ArrayList<>();

        try {
            BufferedReader reader = new BufferedReader(new FileReader(filePath));
            String line;

            while((line = reader.readLine()) != null) {
                input.add(line);
            }

            return input;
        } catch (Exception e) {
            // TODO: handle exception
            return null;
        }
    }

    public static class Point {
        public int x;
        public int y;

        public Point(int x, int y) {
            this.x = x;
            this.y = y;
        }

        public boolean equals(Point p) {
            return p.x == this.x && p.y == this.y;
        }
    }

    public static void dfs(List<String> input, Point current, Point direction, String word, int[] count) {
        if (word.equals("XMAS")) {
            count[0] += 1;
        }

        if (word.length() == 4) {
            return;
        } else if ("XMAS".indexOf(word) != 0) {
            word = word.length() > 1 ? word.substring(1) : "";
        }

        Point[] next = {new Point(current.x - 1, current.y + 1),
                                new Point(current.x, current.y + 1),
                                new Point(current.x + 1, current.y + 1),
                                new Point(current.x + 1, current.y)};

        for (Point n : next) {
            if ((n.x < input.get(0).length() && n.x >= 0)
                    && (n.y < input.size() && n.y >= 0)) {
                Point nextDirection = new Point(n.x - current.x, n.y - current.y);
                String letter = input.get(n.y).substring(n.x, n.x + 1); 

                if (direction == null || (direction != null && direction.equals(nextDirection)) || word.length() < 2) {
                    dfs(input, n, nextDirection, word.concat(letter), count);
                } else{
                    dfs(input, n, nextDirection, letter, count);
                }
            }
        }
    }

    public static int countInstances(List<String> input) {
        int[] count = {0};
        dfs(input, new Point(0, 0), null, input.get(0).substring(0, 1), count);

        return count[0];
    }
}