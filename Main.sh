#! bin/bash
num=$RANDOM
echo "Guess a Random Number between 1 and 100:" 
read INPUT

while [ $INPUT -ne $num ]; do
    diff=(($INPUT - $num))
    if [ $INPUT -lt $num ]
    then 
        if [ (($INPUT - $num)) -lt 11 ]
        do
            echo " You are close. Go higher"
        else
        do 
            echo "Too Low!"
    elif [ $INPUT -gt $num ]; then
        if [ (($INPUT - $num)) -lt 11 ]
        do
            echo " You are close. Go higher"
        else
        do 
            echo "Too Low!"

