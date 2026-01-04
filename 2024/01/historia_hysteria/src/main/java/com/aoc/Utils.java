package com.aoc;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.PriorityQueue;
import java.util.Set;

public class Utils {

    public static List<PriorityQueue<Integer>> convertToMinHeaps (List<List<Integer>> columns) {
        List<PriorityQueue<Integer>> heaps = new ArrayList<>();

        heaps.add(new PriorityQueue<>(columns.get(0)));
        heaps.add(new PriorityQueue<>(columns.get(1)));

        return heaps;
    }

}
