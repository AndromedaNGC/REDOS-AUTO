#!/bin/bash

echo -ne "CAUTION::\\nThis script dnf removes all but the currently operational kernel\n"

read -p "Continue? (y/n)? " answer
case ${answer:0:1} in
    y|Y )
        sudo -v
        current=`uname -r`
        available=`rpm -qa | grep "kernel-lt"`
        remove=()
        for name in $available; do
            if [[ ${name/$current/} == ${name} ]]; then
                remove+=("$name")
            fi
        done
        sudo dnf remove ${remove[@]}
        echo FINISHED
    ;;
    * )
        echo ABORTING;
    ;;
esac