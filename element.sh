#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

#cheaking if there was an input
if [[  -z $1  ]]
then
  #if it wasn't
  echo "Please provide an element as an argument." 
  exit
else
  INPUT=$1
fi
  #Here we validate the input
  if [[ $INPUT =~ ^[0-9]+$ ]]
  then
    #If input is atomic number
    WHERE_VARIABLE="atomic_number = $INPUT"
  else
    #If input is a letter or name
    if [[ ${#INPUT} -gt 2 ]]
    then
      WHERE_VARIABLE="name = '$INPUT'"
    else
      WHERE_VARIABLE="symbol = '$INPUT'"
    fi
  fi
  
  ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE $WHERE_VARIABLE")

  if [[ -z $ATOMIC_NUMBER ]]
  then 
    echo "I could not find that element in the database."
    exit
  else
  SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE atomic_number=$ATOMIC_NUMBER")
  TYPE_ID=$($PSQL "SELECT type_id FROM properties WHERE atomic_number=$ATOMIC_NUMBER")
  TYPE=$($PSQL "SELECT DISTINCT(type) FROM types INNER JOIN properties USING (type_id) WHERE type_ID=$TYPE_ID")
  ATOMIC_MASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number=$ATOMIC_NUMBER")
  MELTING_POINT=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number=$ATOMIC_NUMBER")
  BOILING_POINT=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number=$ATOMIC_NUMBER")
  NAME=$($PSQL "SELECT name FROM elements WHERE $WHERE_VARIABLE")
  #Тут вивід
  echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."


  fi

  #Some comments
