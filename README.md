# README

Monde_project

To see the rules of the test, just read the [rules](rules.md) readme in the project's root directory

## Versions
* **Ruby:** 3.4.5
* **Rails:** 8.0.2.1

## Run the Project 

### Set up the App 

1. `bundle install`
2. `rails db:create db:migrate db:seed`
3. run `bin/dev`
4. Access `http://localhost:3000` in your browser.
5. Done!

## How It Works

The project allows you to create and manage `payment methods`, such as credit card, PIX, and bank payment slips, and charge registered `clients` on the platform. It includes a modular system for processing invoices and billing clients based on specific conditions.

A client can only be billed if:
- It has a `payment_method` defined (e.g., :card, :pix, :bank_payment_slip).
- Its `due_day` matches the current day.
- It has not been billed yet for the current month.

### System Architecture
The application follows a service-oriented design with the following key components:
- **Models**: `Client` and `Invoice` manage client data and billing records.
- **Services**:
    - `Billing::DailyBillingService` automates daily billing for clients with matching `due_day`.
    - `Billing::BillingService` processes individual client invoices.
    - `Payment::PaymentContext` and `Payment::PaymentRegistry` handle payment strategy selection and execution.
- **Strategies**: `Payment::Strategies` (e.g., `CardStrategy`, `PixStrategy`, `BankPaymentSlipStrategy`) implement different payment methods with a shared interface.
- **Database Schema**: Includes unique constraints on `invoices` for `client_id`, `year`, and `month`.

This structure is visualized in the following diagram:
![diagram](diagram.png)


## Features Developed
- **Client Management**: Create and validate clients with dynamic attributes (name, email, due_day, payment_method_key) using FactoryBot and Faker.
- **Invoice Generation**: Automate invoice creation based on client due dates and status tracking (pending, paid, failed).
- **Payment Strategies**: Implement and test multiple payment methods (card, PIX, bank payment slip) with conditional error handling in development.
- **Billing Automation**: Schedule daily billing jobs to process eligible clients.
- **Testing Infrastructure**: Extensive RSpec tests for models, controllers, services, and strategies, including mocks for external dependencies.

## Testing 

This application uses **RSpec** for testing. To run all tests, navigate to the project's root directory and execute:

```bash
rspec
```

### Running Specific Tests
- For a specific file: `rspec spec/models/client_spec.rb`
- For a directory: `rspec spec/services/`
- With detailed output: `rspec --format documentation`
- To stop on first failure: `rspec --fail-fast`


Thank you for reviewing my project! ;)