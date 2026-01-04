import java.util.List;

import org.testng.Assert;
import org.testng.annotations.BeforeClass;
import org.testng.annotations.Test;

import com.aoc.SimilarityCalculator;

public class SimilarityCalculatorTest {

    private SimilarityCalculator similarityCalculator;

    @BeforeClass
    public void SetUp () {
        similarityCalculator = new SimilarityCalculator();
    }

    @Test
    public void testDistanceCalculator () {
        List<List<Integer>> columns = List.of(List.of(3, 4, 2, 1, 3, 3), List.of(4, 3, 5, 3, 9, 3));
        int expectedSimilarity = 31;
        int actualSimilarity = similarityCalculator.calculate(columns);

        Assert.assertEquals(actualSimilarity, expectedSimilarity);
    }
}
