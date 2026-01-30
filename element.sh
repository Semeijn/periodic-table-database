#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table --tuples-only --no-align --quiet --csv -c"

INPUT=$1;
COLUMNS="atomic_number, symbol, name, atomic_mass, melting_point_celsius, boiling_point_celsius, type"



if [[ -z $INPUT ]]
  then
  echo 'Please provide an element as an argument.';
else
  if [[ $INPUT =~ ^[+-]?[0-9]+$ ]]; then
    ELEMENT=$($PSQL "SELECT $COLUMNS FROM elements RIGHT JOIN properties USING (atomic_number) RIGHT JOIN types USING (type_id) WHERE atomic_number=$INPUT");
  else
    ELEMENT=$($PSQL "SELECT $COLUMNS FROM elements RIGHT JOIN properties USING (atomic_number) RIGHT JOIN types USING (type_id) WHERE name='$INPUT' OR symbol='$INPUT'");
  fi

  if [[ -z $ELEMENT ]]
   then
   echo "I could not find that element in the database.";
  else
    echo $ELEMENT | while IFS="," read ATOMIC_NUMBER SYMBOL NAME ATOMIC_MASS MELTING_POINT BOILING_POINT TYPE
    do
      echo -e "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius.";
    done
  fi
fi