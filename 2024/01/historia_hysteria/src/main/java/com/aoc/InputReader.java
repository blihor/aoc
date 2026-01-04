package com.aoc;

import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

public class InputReader {

    public List<List<Integer>> readInput (String inputFilePath) {

        try (BufferedReader bufferedReader = new BufferedReader(new FileReader(inputFilePath))) {
            String line;
            List<Integer> singleColumn;
            List<List<Integer>> columns = new ArrayList<>();
            columns.add(new ArrayList<>());
            columns.add(new ArrayList<>());

            while ((line = bufferedReader.readLine()) != null) {
                singleColumn = Arrays.asList(line.split("   "))
                                .stream()
                                .map(e -> Integer.valueOf(e))
                                .collect(Collectors.toList());

                columns.get(0).add(singleColumn.get(0));
                columns.get(1).add(singleColumn.get(1));
            }

            return columns;
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
    }
}
