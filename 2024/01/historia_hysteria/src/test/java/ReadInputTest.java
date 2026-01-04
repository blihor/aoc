import java.io.File;
import java.nio.file.Paths;
import java.util.List;

import org.testng.Assert;
import org.testng.annotations.BeforeClass;
import org.testng.annotations.Test;

import com.aoc.InputReader;

public class ReadInputTest {

    private InputReader inputReader;
    String inputFilePath = "src/main/resources/test_input.txt";

    @BeforeClass
    public void SetUp () {
        inputReader = new InputReader();
    }

    @Test
    public void testOpenFileException() {
        File inputFile = new File(inputFilePath);

        Assert.assertTrue(inputFile.exists());
    }

    @Test
    public void testReadTestInput () {
        List<List<Integer>> expectedColumns = List.of(List.of(3, 4, 2, 1, 3, 3), List.of(4, 3, 5, 3, 9, 3));
        List<List<Integer>> actualColumns = inputReader.readInput(inputFilePath);

        Assert.assertNotNull(actualColumns);
        Assert.assertEquals(actualColumns.get(0), expectedColumns.get(0));
        Assert.assertEquals(actualColumns.get(1), expectedColumns.get(1));
    }
}
