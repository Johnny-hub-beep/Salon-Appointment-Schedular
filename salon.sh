#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=salon --tuples-only -c"

echo -e "\n~~~~~ MY SALON ~~~~~\n"
echo "Welcome to My Salon, how can I help you?"

DISPLAY_SERVICES() {
  if [[ $1 ]]
  then
    echo -e "\n$1"
  fi

  # Get available services
  SERVICES_LIST=$($PSQL "SELECT service_id, name FROM services ORDER BY service_id;")
  
  # Format and display the services
  echo "$SERVICES_LIST" | while read SERVICE_ID BAR NAME
  do
    echo "$SERVICE_ID) $NAME"
  done

  # 1. Read SERVICE_ID_SELECTED
  read SERVICE_ID_SELECTED

  # Check if valid service
  HAVE_SERVICE=$($PSQL "SELECT name FROM services WHERE service_id = $SERVICE_ID_SELECTED;")

  if [[ -z $HAVE_SERVICE ]]
  then
    DISPLAY_SERVICES "I could not find that service. What would you like today?"
  else
    # Clean up service name whitespace
    SERVICE_NAME=$(echo $HAVE_SERVICE | sed -r 's/^ *| *$//g')

    # 2. Read CUSTOMER_PHONE
    echo -e "\nWhat's your phone number?"
    read CUSTOMER_PHONE

    # Get customer name and clean it up
    CUSTOMER_NAME_RAW=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE';")
    CUSTOMER_NAME=$(echo $CUSTOMER_NAME_RAW | sed -r 's/^ *| *$//g')

    # If customer doesn't exist
    if [[ -z $CUSTOMER_NAME ]]
    then
      # 3. Read CUSTOMER_NAME (if new)
      echo -e "\nI don't have a record for that phone number, what's your name?"
      read CUSTOMER_NAME

      # Insert new customer
      INSERT_CUSTOMER_RESULT=$($PSQL "INSERT INTO customers(name, phone) VALUES('$CUSTOMER_NAME', '$CUSTOMER_PHONE');")
    fi

    # Get customer_id
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE';")

    # 4. Read SERVICE_TIME
    echo -e "\nWhat time would you like your $SERVICE_NAME, $CUSTOMER_NAME?"
    read SERVICE_TIME

    # Insert appointment
    INSERT_APPOINTMENT_RESULT=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME');")
    
    # Final Confirmation Message
    echo -e "\nI have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
  fi
}

DISPLAY_SERVICES
