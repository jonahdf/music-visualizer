Feature: Visual settings only expose controls that work
  Settings that are not wired to the renderer must not be shown.

  Background:
    Given the app is initialized
    And the menu is open on the Settings tab

  Scenario: Visual subtab has no inert waveform, reactivity or particle sliders
    When I click the "Visual" subtab
    Then the Visual subtab should not show any inert sliders
    And blend time buttons should be visible
