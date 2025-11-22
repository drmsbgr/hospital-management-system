Feature: Hasta Randevu Alma
  As a logged-in Patient,
  I want to be able to book an appointment
  So that I can see a doctor.

  Scenario: Başarılı Randevu Oluşturma
    Given a registered doctor "Dr. Ayşe Yılmaz" is available on "2025-12-10" at "10:00"
    And I am logged in as a patient "Ahmet Kaya"
    When I send a POST request to "/api/v1/appointments" with:
      | doctor_id | start_time           |
      | 1         | 2025-12-10T10:00:00Z |
    Then the response status code should be 201
    And the response should contain the appointment details
