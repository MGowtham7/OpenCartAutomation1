Feature: Checkout Process
  As a customer
  I want to complete the checkout process

  Background:
    Given User is on home page
    And User has items in cart and proceeds to checkout
    And User enters billing details "Machavaram", "Gowtham", "12/1/777", "Banglore", "524003", "India", "Karnataka"

  @TC19 @all
  Scenario: Proceed to checkout
    Then Shipping method page is displayed

  @TC20 @all
  Scenario: Enter billing details
    Then Shipping method page is displayed

  @TC21 @all
  Scenario: Select payment method
    When User selects shipping method and payment method
    Then Payment information page is displayed

  @TC22 @all
  Scenario: Confirm order successfully
    When User selects shipping method and payment method
    And User enters payment details "Visa", "Machavaram Gowtham", "12345678987654321", "12", "2028", "123"
    And User confirms the order
    Then Order should be successful with confirmation message