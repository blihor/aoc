package main

import (
	"bufio"
	"errors"
	"fmt"
	"os"
	"strconv"
)

func getFilename() (string, error) {
	var args []string = os.Args
	var filename string
	if len(args) > 1 {
		for i := 0; i < len(args); i++ {
			if args[i] == "-i" && i+1 < len(args) {
				filename = args[i+1]
			}
		}
	} else {
		return "", errors.New("Filename isn't specified")
	}

	return filename, nil
}

func main() {
	filename, err := getFilename()
	if err != nil {
		fmt.Printf("%s", err.Error())
	}

	file, err := os.Open(filename)
	if err != nil {
		fmt.Printf("%s", err.Error())
	}
	defer file.Close()

	scanner := bufio.NewScanner(file)
	var depthLevels []int16

	for scanner.Scan() {
		level, err := strconv.ParseInt(scanner.Text(), 10, 16)
		if err != nil {
			fmt.Printf("%s", err.Error())
		}

		depthLevels = append(depthLevels, int16(level))
	}

	var prev int16 = -1
	var countLarger int16 = 0
	for _, level := range depthLevels {
		if prev != -1 && level > prev {
			countLarger += 1
		}

		prev = level
	}

	var prevSum int16 = -1
	var countLargerSum int16 = 0
	var currentSum int16 = 0
	l := 0
	const windowSize int = 3

	for r := 0; r < len(depthLevels); r++ {
		// window isn't full yet
		if r-l < windowSize {
			currentSum += depthLevels[r]
			continue
		}

		if prevSum != -1 && currentSum > prevSum {
			countLargerSum += 1
		}

		prevSum = currentSum
		currentSum += (depthLevels[r] - depthLevels[l])
		l += 1
	}

	if currentSum > prevSum {
		countLargerSum += 1
	}

	fmt.Printf("Larger than previous one: %d\n", countLarger)
	fmt.Printf("larger than previous window: %d\n", countLargerSum)
}
