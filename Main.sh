#!/bin/bash
num=$((RANDOM%100+1))
play='y'
echo "Guess a Random Number between 1 and 100:" 
read -p "Guess a number: " INPUT
while [ $play == 'y' ]; do
    while [ $INPUT -ne $num ]; do
        read -p "Guess a number: " INPUT
        i=$((i+1))
        diff=$((INPUT-num))
        mod=$((diff<0? diff*-1 : diff*1))
        if [ $INPUT -lt $num ]
        then 
            if [ $mod -lt 11 ]; then
                echo " You are close. Go higher"
            else
                echo "Too Low!"
            fi
        elif [ $INPUT -gt $num ]; then
            if [ $mod -lt 11 ]; then
                echo " You are close. Go lower"
            else
                echo "Too High!"
            fi
        elif [ $INPUT -eq $num ]; then
            echo "You found the Correct number of $num , Congratulations! You did it in  $i Tries"
        else
            echo "Invalid Input"
        fi
    done
    read -p "Play again? (y/n): " play
    if [ $play == 'y' ]; then
        num=$((RANDOM%100+1))
    fi
done
