package com.aoc;

import java.util.List;

public class Main {
    public static void main(String[] args) {
        InputReader inputReader = new InputReader();
        DistanceCalculator distanceCalculator = new DistanceCalculator();
        SimilarityCalculator similarityCalculator = new SimilarityCalculator();
        List<List<Integer>> input = inputReader.readInput("historia_hysteria/src/main/resources/real_input.txt");
        int distance;
        int similarityIndex;

        distance = distanceCalculator.calculate(input);
        similarityIndex = similarityCalculator.calculate(input);

        System.out.println("Distance: " + String.valueOf(distance));
        System.out.println("Similarity Index: " + String.valueOf(similarityIndex));
    }

}