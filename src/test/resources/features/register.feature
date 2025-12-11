#noinspection CucumberPlusUndefinedStep
Feature: Register functionality

@sanity
  Scenario: User should navigate to register page successfully
    When I click on register link
    Then I should see register text

@smoke
  Scenario: Validate mandatory fields
    When I click on register link
    And I click register button
    Then I should see firstname error
    And I should see lastname error
    And I should see email error
    And I should see password error
    And I should see confirmPassword error

@regression
  Scenario: User should create account successfully
    When I click on register link
    And I select gender "Female"
    And I enter firstname "Hardeep"
    And I enter lastname "Sehgal"
    And I enter email "khardeep@gmail.com"
    And I enter password "sehgal1234"
    And I enter confirm password "sehgal1234"
    And I click register button
    Then I should see message "Your registration completed"
