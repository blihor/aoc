package com.aoc;

import java.util.List;
import java.util.PriorityQueue;

public class DistanceCalculator {
    
    public int calculate(List<List<Integer>> columns) {
        List<PriorityQueue<Integer>> heaps = Utils.convertToMinHeaps(columns);
        int distance = 0;

        while (heaps.get(0).size() > 0) {
            distance += Math.abs(heaps.get(0).poll() - heaps.get(1).poll());
        }

        return distance;
    }
}
