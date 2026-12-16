#!/bin/bash

R=$'\033[1;31m'
G=$'\033[1;32m'
Y=$'\033[0;33m'
B=$'\033[1;34m'
RE=$'\033[0m'

play='y'
streak=0
read_dif() {
    i=0
    lives=15
    hint1=1
    read -p "${B}Enter Difficulty (1,2,3,4): ${RE}" mode 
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
            echo "${R}Invalid Command. Defaulting to 2"
            num=$((RANDOM%200+1))
            range=200
            ;;
    esac
    echo "${G}Guess a Random Number between 1 and $range. You have $lives Lives. Each wrong guess removes one. Type 'hint' for some clues but it will cost 1 life." 
}
read_dif
INPUT=0

while [ "$play" == 'y' ]; do
    while [ $INPUT -ne $num ] && [ $lives -gt 0 ]; do
        read -p "${B}Guess a number: ${RE}" INPUT
        if [ $lives -lt 9 ]; then
            C=$'\033[1;31m'
        else
            C=$'\033[0;33m'
        fi
        case $INPUT in
            "hint")
                if [ $lives -gt 1 ]; then
                    case $hint1 in
                        1)
                            lives=$((lives-1))
                            check=$((num%2))
                            if [ $check -eq 1 ]; then
                                echo "${Y}(The Number is odd.${C} $lives lives remaining.)${RE}"
                            else
                                echo "${Y}(The Number is even.${C} $lives lives remaining.)${RE}"
                            fi
                            hint1=$((hint1+1))
                            ;;
                        2)
                            lives=$((lives-1))
                            near=$((range/4))
                            prox=$((num-near))
                            if [ $prox -lt 0 ]; then
                                echo "${Y}The number is between 0 and $((num+range/4)).${C} $lives lives remaining."
                            else
                                echo "${Y}The number is between $((num-range/4)) and $((num+range/4)).${C} $lives lives remaining."
                            fi
                            hint1=$((hint1+1))
                            ;;
                        3)
                            echo "${Y}Thats enough hints..."
                            ;;
                        *)
                            echo "${R}Error."
                            ;;
                    esac
                else
                    echo "${R}Only one life left..."
                fi
                INPUT=0
                continue
                ;;
            *[!0-9]*)
                echo "${R}~Invalid Input"
                INPUT=0
                ;;
            "")
                echo "${Y}--Dont leave it empty!"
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
                        echo "${Y}-- You are close. Go higher.${C} $lives lives remaining."
                    else
                        echo "${Y}-- Too Low!.${C} $lives lives remaining."
                    fi
                elif [ $INPUT -gt $num ]; then
                    if [ $mod -lt 11 ]; then
                        echo "${Y}-- You are close. Go lower.${C} $lives lives remaining."
                    else
                        echo "${Y}-- Too High!.${C} $lives lives remaining."
                    fi
                elif [ $INPUT -eq $num ]; then
                    streak=$((streak+1))
                    echo "${G}## You found the Correct number of $num , Congratulations! You did it in  $i Tries. $streak Win Streak!"
                else
                    echo "${R}~Invalid Input"
                fi
                ;;
        esac
    done
    if [ $INPUT -ne $num ]; then
        echo "${R}You ran out of Lives! Streak reset to 0."
        streak=0
    fi
    read -p "${B}Play again? (y/n): " play
    if [ "$play" == 'y' ]; then
        read_dif
    else
        break
    fi
done
