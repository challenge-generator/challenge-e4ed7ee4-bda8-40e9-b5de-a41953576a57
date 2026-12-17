package runners;

import io.cucumber.junit.platform.Cucumber;
import io.cucumber.java.CucumberOptions;

@Cucumber
@CucumberOptions(
    features = "src/test/resources/features",
    glue = "steps",
    plugin = {
        "pretty",
        "html:target/cucumber-reports/cucumber.html",
        "json:target/cucumber-reports/cucumber.json"
    },
    tags = "@smoke"
)
public class RunCucumberTest {
}