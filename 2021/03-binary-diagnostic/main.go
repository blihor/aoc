package main

import (
	"bufio"
	"errors"
	"fmt"
	"math"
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
	var numbers []uint32
	var bitCount int

	for scanner.Scan() {
		line := scanner.Text()
		bitCount = len(line)
		number, err := strconv.ParseUint(line, 2, 32)
		if err != nil {
			fmt.Printf("%s", err.Error())
		}

		numbers = append(numbers, uint32(number))
	}

	var mostCommon uint32 = 0
	for i := 0; i < bitCount; i++ {
		var positiveBitCount int = 0
		for _, number := range numbers {
			if number&uint32(math.Pow(2, float64(i))) != 0 {
				positiveBitCount += 1
			}
		}

		if positiveBitCount > len(numbers)/2 {
			mostCommon += uint32(math.Pow(2, float64(i)) * 1)
		}
	}

	var leastCommon uint32 = ^mostCommon & uint32(math.Pow(2, float64(bitCount))-1)
	var gammaRate uint32 = mostCommon * leastCommon

	fmt.Printf("Gamma rate: %d\n", gammaRate)
}
