# Currency calculator

This application is created to solve the following programming task: 
On https://fixer.io/ you can sign up to get access to an WebApi that provides you with currency
exchange rates. The API provides the rates in JSON structures.
Sign up to get access and familiarize you with the API.
Below are a few programming tasks that utilize this service in different ways.
1. Create a console application that takes two currency codes and one amount as input.
The amount is in the first currency. The program should calculate the currency amount
for the second currency code (using the latest exchange rates). The program should do
the calculation in process and not utilize any external calculation api.
2. Extend the program with an optional input date, do the same calculation as in step 1 but
use the currency rate for the date inputted to the program. You need to find out the url
for retrieving exchange rate a given date using the documentation on fixer.io.
3. Create a program that will be executed once a day. The program should retrieve the
latest exchange rate and store it in a database. Using SqlServer and Entity framework is
preferred but not mandatory. This task involves designing a suitable database structure.

Optional tasks (time permitting)

A. Create a WebAPI (Rest/Json) that offers the same calculations as in task 1 and task 2
but as a service.

B. Build a simple web on top of the service you created in task 2, that offers this calculation
service to the user.

C. Extend the WebAPI from task A, with a new method to return all the exchange rates for
one currency for a given period of time. The exchange rates should be extracted from
the database created in task 3.

D. Build a web page on top of task C, to show how an exchange rate develops for a time
period, find a satiable graphical component to visualize the exchange rate.

## Console application
You can start the console application by running `ruby ./app/classes/console_application.rb`

## Setup

### mysql database:
```
CREATE DATABASE currency_calculator_dev CHARACTER SET = utf8mb4 COLLATE = utf8mb4_danish_ci;
CREATE DATABASE currency_calculator_test CHARACTER SET = utf8mb4 COLLATE = utf8mb4_danish_ci;
CREATE USER dev_user@localhost IDENTIFIED BY 'password';
GRANT ALL ON currency_calculator_dev.* TO dev_user@localhost;
GRANT ALL ON currency_calculator_test.* TO dev_user@localhost;
```

## TODO
### Database
Add index on rate and date 

Save rate_cents as decimals instead. This will ensure we get a more precise calculation

Refactor graph to a class
