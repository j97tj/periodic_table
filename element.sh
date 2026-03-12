#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"
if [[ -z $1 ]] 
then
  echo -e "Please provide an element as an argument."
  exit
else
  if [[ ! $1 =~ ^[0-9]+$ ]]
  then
    ELEMENT_INFO=$($PSQL "select elements.atomic_number, elements.symbol, elements.name, properties.atomic_mass, properties.melting_point_celsius, properties.boiling_point_celsius, types.type from elements join properties on elements.atomic_number = properties.atomic_number join types on properties.type_id = types.type_id where elements.name like '$1%' order by atomic_number limit 1;")
  else
    ELEMENT_INFO=$($PSQL "select elements.atomic_number, elements.symbol, elements.name, properties.atomic_mass, properties.melting_point_celsius, properties.boiling_point_celsius, types.type from elements join properties on elements.atomic_number = properties.atomic_number join types on properties.type_id = types.type_id where elements.atomic_number = $1;")
  fi
  if [[ -z $ELEMENT_INFO ]]
  then
    echo "I could not find that element in the database."
  else
    echo $ELEMENT_INFO | while IFS=\| read ATOMIC_NUMBER SYMBOL NAME ATOMIC_MASS MELTING_POINT BOILING_POINT TYPE
    do
      echo -e "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
    done
  fi
fi
