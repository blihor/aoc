package com.aoc;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

public class Main {
    public static void main(String[] args) {
        String logFilePath = "red-nosed-reports/src/main/resources/logs.txt";

        String testInputFilePath = "red-nosed-reports/src/main/resources/real_input.txt";
        List<List<Integer>> reports = readInputFile(testInputFilePath);
        int validReportsCount = 0;
        int validReportsProblemDampenerCount = 0;

        try {
            BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(logFilePath));

            for (List<Integer> report : reports) {
                validReportsCount += validateReport(report) ? 1 : 0;
                validReportsProblemDampenerCount += validateReportProblemDampener(report) ? 1 : 0;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        System.out.println(validReportsCount);
        System.out.println(validReportsProblemDampenerCount);
    }

    public static List<List<Integer>> readInputFile(String inputFilePath) {
        List<List<Integer>> reports = new ArrayList<>();

        try (BufferedReader bufferedReader = new BufferedReader(new FileReader(inputFilePath))) {
            String line;
            
            while ((line = bufferedReader.readLine()) != null) {
                List<Integer> report = Arrays.asList(line.split(" "))
                                            .stream()
                                            .map(e -> Integer.valueOf(e))
                                            .collect(Collectors.toList());
                
                reports.add(report);
            }

            return reports;
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
    }

    public static boolean validateReport(List<Integer> report) {
        int previousSign = 0; // 0 undefined : -1 - : 1 +

        for (int i = 0; i < report.size() - 1; ++i) {
            int difference = report.get(i) - report.get(i + 1);

            if (!validateLevel(difference, previousSign)) {
                return false;
            }
            
            previousSign = difference > 0 ? 1 : -1;
        }

        return true;
    }

    private static boolean validateReportProblemDampener(List<Integer> report) {
        System.out.print(report);

        if (validateReport(report)) {
            System.out.println("\tValid without changes");
            return true;
        } else {
            List<Integer> subReport = new ArrayList<>(report.subList(1, report.size()));

            for (int i = 0; i < report.size(); ++i) {
                if (validateReport(subReport)) {
                    System.out.println("\t Valid subreport: " + subReport);
                    return true;
                } else if (i < subReport.size()) {
                    subReport.set(i, report.get(i));
                }
            }
        }

        System.out.println("\t Not valid");
        return false;
    }

    public static boolean validateLevel(Integer difference, Integer previousSign) {

        if (difference < -3 || difference > 3 ||
            difference == 0 || (previousSign != 0 && previousSign * difference < 0)) {

            return false;
        }

        return true;
    }

    public static boolean validateLevel(Integer difference) {

        if (difference < -3 || difference > 3 || difference == 0) {

            return false;
        }

        return true;
    }

}