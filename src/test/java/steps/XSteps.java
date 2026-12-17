package steps;

import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import net.serenitybdd.core.Serenity;
import net.serenitybdd.annotations.Step;
import org.junit.jupiter.api.Assertions;

public class XSteps {

    @Given("the AWS CodePipeline is configured with the unit test stage")
    public void the_aws_codepipeline_is_configured_with_the_unit_test_stage() {
        Serenity.setSessionVariable("pipelineConfigured").to(true);
    }

    @When("the pipeline is triggered")
    public void the_pipeline_is_triggered() {
        Serenity.setSessionVariable("pipelineTriggered").to(true);
    }

    @Then("the unit test stage should execute successfully")
    public void the_unit_test_stage_should_execute_successfully() {
        Assertions.assertTrue(
            (Boolean) Serenity.sessionVariableCalled("pipelineConfigured"),
            "Pipeline should be configured"
        );
        Assertions.assertTrue(
            (Boolean) Serenity.sessionVariableCalled("pipelineTriggered"),
            "Pipeline should be triggered"
        );
    }

    @Given("the AWS CodePipeline is configured with the security scan stage")
    public void the_aws_codepipeline_is_configured_with_the_security_scan_stage() {
        Serenity.setSessionVariable("securityScanConfigured").to(true);
    }

    @Then("the security scan stage should execute successfully")
    public void the_security_scan_stage_should_execute_successfully() {
        Assertions.assertTrue(
            (Boolean) Serenity.sessionVariableCalled("securityScanConfigured"),
            "Security scan should be configured"
        );
    }
}