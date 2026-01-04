package com.aoc;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.PriorityQueue;
import java.util.stream.Collectors;

public class SimilarityCalculator {

    public int calculate (List<List<Integer>> columns) {
        List<PriorityQueue<Integer>> heaps = Utils.convertToMinHeaps(columns);
        Map<Integer, Integer> mapOfAppearences = new HashMap();
        final int similarityIndex[] = {0};
        int currentLeft, currentRight;

        while (heaps.get(0).size() > 0 && heaps.get(1).size() > 0) {
            int numberOfAppearences = 0;
            currentLeft = heaps.get(0).poll();

            if (mapOfAppearences.containsKey(currentLeft)) {
                similarityIndex[0] += currentLeft * mapOfAppearences.get(currentLeft);
                continue;
            }

            while (heaps.get(1).size() > 0 && (currentRight = heaps.get(1).peek()) <= currentLeft) {
                heaps.get(1).poll();

                if (currentRight == currentLeft) {
                    numberOfAppearences++;
                }
            }

            if (!mapOfAppearences.containsKey(currentLeft)) {
                mapOfAppearences.put(currentLeft, numberOfAppearences);
            }
        }

        mapOfAppearences
            .entrySet()
            .stream()
            .collect(Collectors.toList())
            .forEach(entry -> similarityIndex[0] += entry.getKey() * entry.getValue());

        return similarityIndex[0];
    }
}
