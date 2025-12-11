#noinspection CucumberPlusUndefinedStep
Feature: Login functionality

@sanity
  Scenario: User should navigate to login page successfully
    Given I am on the home page
    When I click on login link
    Then I should see "Welcome, Please Sign In!"

@smoke
  Scenario: Verify error message with invalid credentials
    Given I am on the home page
    When I click on login link
    And I enter email "khardeep@gmail.com"
    And I enter password "sehgal1234"
    And I click login button
    Then I should see error message "Login was unsuccessful"

@regression
  Scenario: User should login successfully with valid credentials
    Given I am on the home page
    When I click on login link
    And I enter email "khardeep@gmail.com"
    And I enter password "sehgal1234"
    And I click login button
    Then logout link should be displayed

@regression
  Scenario: User should logout successfully
    Given I am logged in with valid credentials
    When I click logout link
    Then login link should be displayed
