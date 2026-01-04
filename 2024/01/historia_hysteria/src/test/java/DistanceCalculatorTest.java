import java.util.List;

import org.testng.Assert;
import org.testng.annotations.BeforeClass;
import org.testng.annotations.Test;

import com.aoc.DistanceCalculator;

public class DistanceCalculatorTest {

    private DistanceCalculator distanceCalculator;

    @BeforeClass
    public void SetUp () {
        distanceCalculator = new DistanceCalculator();
    }

    @Test
    public void testDistanceCalculator () {
        List<List<Integer>> columns = List.of(List.of(3, 4, 2, 1, 3, 3), List.of(4, 3, 5, 3, 9, 3));
        int expectedDistance = 11;
        int actualDistance = distanceCalculator.calculate(columns);

        Assert.assertEquals(actualDistance, expectedDistance);
    }
}
