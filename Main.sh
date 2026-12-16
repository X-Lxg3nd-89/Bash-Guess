#!/bin/bash

play='y'
streak=0
read_dif() {
    i=0
    lives=15
    hint1=1
    read -p "Enter Difficulty (1,2,3,4): " mode
    case $mode in
        1)

            num=$((RANDOM%100+1))
            range=100
            ;;
        2)
            num=$((RANDOM%200+1))
            range=200
            ;;
        3)
            num=$((RANDOM%300+1))
            range=300
            ;;
        4)
            num=$((RANDOM%500+1))
            range=500
            ;;
        *)
            echo "Invalid Command. Defaulting to 2"
            num=$((RANDOM%200+1))
            range=200
            ;;
    esac
    echo "Guess a Random Number between 1 and $range. You have $lives Lives. Each wrong guess removes one. Type 'hint' for some clues but it will cost 1 life." 
}
read_dif
INPUT=0

while [ $play == 'y' ]; do
    while [ $INPUT -ne $num ] && [ $lives -gt 0 ]; do
        read -p "Guess a number: " INPUT
        case $INPUT in
            "hint")
                if [ $lives -gt 1 ]; then
                    case $hint1 in
                        1)
                            lives=$((lives-1))
                            check=$((num%2))
                            if [ $check -eq 1 ]; then
                                echo "(The Number is odd. $lives lives remaining.)"
                            else
                                echo "(The Number is even. $lives lives remaining.)"
                            fi
                            hint1=$((hint1+1))
                            ;;
                        2)
                            lives=$((lives-1))
                            near=$((range/4))
                            prox=$((num-near))
                            if [ $prox -lt 0 ]; then
                                echo "The number is between 0 and $((num+range/4)). $lives lives remaining."
                            else
                                echo "The number is between $((num-range/4)) and $((num+range/4)). $lives lives remaining."
                            fi
                            hint1=$((hint1+1))
                            ;;
                        3)
                            echo "Thats enough hints..."
                            ;;
                        *)
                            echo "Error."
                            ;;
                    esac
                else
                    echo "Only one life left..."
                fi
                INPUT=0
                continue
                ;;
            *[!0-9]*)
                echo "~Invalid Input"
                INPUT=0
                ;;
            "")
                echo "--Dont leave it empty!"
                INPUT=0
                ;;
            *)
                i=$((i+1))
                diff=$((INPUT-num))
                mod=$((diff<0? diff*-1 : diff*1))
                if [ $INPUT -ne $num ]; then
                    lives=$((lives-1))
                fi
                if [ $INPUT -lt $num ]; then 
                    if [ $mod -lt 11 ]; then
                        echo "-- You are close. Go higher. $lives lives remaining."
                    else
                        echo "-- Too Low!. $lives lives remaining."
                    fi
                elif [ $INPUT -gt $num ]; then
                    if [ $mod -lt 11 ]; then
                        echo "-- You are close. Go lower. $lives lives remaining."
                    else
                        echo "-- Too High!. $lives lives remaining."
                    fi
                elif [ $INPUT -eq $num ]; then
                    streak=$((streak+1))
                    echo "##You found the Correct number of $num , Congratulations! You did it in  $i Tries. $streak Win Streak!"
                else
                    echo "~Invalid Input"
                fi
                ;;
        esac
    done
    if [ $INPUT -ne $num ]; then
        echo "You ran out of Lives! Streak reset to 0."
        streak=0
    fi
    read -p "Play again? (y/n): " play
    if [ $play == 'y' ]; then
        read_dif
    else
        break
    fi
done
