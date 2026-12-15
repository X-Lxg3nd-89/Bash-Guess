#!/bin/bash

play='y'
read_dif() {
    i=0
    num=$((RANDOM%100+1))
    read -p "Enter Difficulty (1,2,3,4): " mode
    case $mode in
        1)
            lives=15
            ;;
        2)
            lives=12
            ;;
        3)
            lives=7
            ;;
        4)
            lives=5
            ;;
        *)
            echo "Invalid Command. Defaulting to 2"
            lives=12
            ;;
    esac
}
read_dif
echo "Guess a Random Number between 1 and 100. You have $lives Lives. Each wrong guess removes one." 
INPUT=0

while [ $play == 'y' ]; do
    while [ $INPUT -ne $num ] && [ $lives -gt 0 ]; do
        read -p "Guess a number: " INPUT
        i=$((i+1))
        diff=$((INPUT-num))
        mod=$((diff<0? diff*-1 : diff*1))
        if [ $INPUT -ne $num ]; then
            lives=$((lives-1))
        fi
        if [ $INPUT -lt $num ]; then 
            if [ $mod -lt 11 ]; then
                echo " You are close. Go higher. $lives lives remaining."
            else
                echo "Too Low!. $lives lives remaining."
            fi
        elif [ $INPUT -gt $num ]; then
            if [ $mod -lt 11 ]; then
                echo " You are close. Go lower. $lives lives remaining."
            else
                echo "Too High!. $lives lives remaining."
            fi
        elif [ $INPUT -eq $num ]; then
            echo "You found the Correct number of $num , Congratulations! You did it in  $i Tries"
        else
            echo "Invalid Input"
        fi
    done
    if [ $INPUT -ne $num ]; then
        echo "You ran out of Lives!"
    fi
    read -p "Play again? (y/n): " play
    if [ $play == 'y' ]; then
        read_dif
    else
        break
    fi
done
