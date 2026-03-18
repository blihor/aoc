package main

import (
	"bufio"
	"errors"
	"fmt"
	"os"
	"strconv"
	"strings"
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
	pos := []int{0, 0}
	posp2 := []int{0, 0}
	dirToVector := map[string][]int{
		"forward": {1, 0},
		"down":    {0, 1},
		"up":      {0, -1},
	}
	var aim int = 0

	for scanner.Scan() {
		var s []string = strings.Split(scanner.Text(), " ")
		var direction string = s[0]
		amount, err := strconv.Atoi(s[1])

		if err != nil {
			fmt.Printf("%s", err.Error())
		}

		vector := dirToVector[direction]
		// part 1
		pos[0] += vector[0] * amount
		pos[1] += vector[1] * amount
		// part 2
		if direction == "forward" {
			posp2[0] += vector[0] * amount
			posp2[1] += aim * amount
		} else {
			aim += vector[1] * amount
		}

	}

	fmt.Printf("Position: {%d, %d}\tResult: %d\n", pos[0], pos[1], pos[0]*pos[1])
	fmt.Printf("Position: {%d, %d}\tResult: %d\n", posp2[0], posp2[1], posp2[0]*posp2[1])
}
