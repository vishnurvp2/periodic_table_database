PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"
#select * from elements left join properties using(atomic_number) left join types using(type_id);

if [[ $# -eq 0 ]]
then
  echo "Please provide an element as an argument."
else
  #check if argument is number, it is atomic_number
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    #get result by atomic_number
    RESULT=$($PSQL "select atomic_number, symbol, name, type, atomic_mass, melting_point_celsius, boiling_point_celsius from elements left join properties using(atomic_number) left join types using(type_id) where atomic_number = $1")
    #if atomic_number found in database
    if [[ ! -z "$RESULT" ]]
    then
      #display formated result
      IFS="|" read -r ATOMIC_NUMBER SYMBOL NAME TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT <<< "$RESULT"
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
    else
      echo "I could not find that element in the database."
    fi
  fi
  #check if argument is 1 or 2 letter string, it is symbol
  if [[ "$1" =~ ^[a-zA-Z]{1,2}$ ]]
  then
    #get result by symbol
    RESULT=$($PSQL "select atomic_number, symbol, name, type, atomic_mass, melting_point_celsius, boiling_point_celsius from elements left join properties using(atomic_number) left join types using(type_id) where symbol = '$1';")
    #if symbol found in database
    if [[ ! -z "$RESULT" ]]
    then
      #display formated result
      IFS="|" read -r ATOMIC_NUMBER SYMBOL NAME TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT <<< "$RESULT"
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
    else
      echo "I could not find that element in the database."
    fi
  fi
  #check if argument is 3 or more letter string, it is name
  if [[ ${#1} -ge 3 ]] && [[ ! "$1" =~ ^[0-9]+$ ]]
  then
    #get result by name
    RESULT=$($PSQL "select atomic_number, symbol, name, type, atomic_mass, melting_point_celsius, boiling_point_celsius from elements left join properties using(atomic_number) left join types using(type_id) where name = '$1';")
    #if name found in database
    if [[ ! -z "$RESULT" ]]
    then
      #display formated result
      IFS="|" read -r ATOMIC_NUMBER SYMBOL NAME TYPE ATOMIC_MASS MELTING_POINT BOILING_POINT <<< "$RESULT"
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
    else
      echo "I could not find that element in the database."
    fi
  fi
fi