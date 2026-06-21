# Salon-Appointment-Schedular
A Bash-based command-line application that automates customer registration and appointment booking using a relational PostgreSQL database backend.
Salon Appointment Scheduler
A Bash-based command-line application that automates customer registration and appointment booking using a relational PostgreSQL database backend.

🚀 Key Features
Dynamic Menu: Automatically fetches and formats available services directly from the database using clean psql piping.

Smart Input Validation: Loops users back to the service menu if an invalid selection is made.

Automated Customer Onboarding: Checks for existing phone numbers, registers new clients on the fly, and seamlessly links data across tables via foreign keys.

Regex Data Sanitization: Employs sed to strip out PostgreSQL whitespace artifacts, ensuring data integrity and crisp terminal formatting.

🛠️ Tech Stack
Scripting: Bash (Shell Scripting)

Database: PostgreSQL

Data Processing: sed, awk, read
