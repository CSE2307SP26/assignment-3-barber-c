##!/bin/bash

expectedOutput=$(cat $1)
output=$2
while read studentName; do
	score="0"
	studentName=$(echo $studentName | tr -d '\r') 
	git clone -q https://github.com/CSE2307SP26/$studentName.git
	cd $studentName
	git checkout cipher
	commitHash=$(git log -1 --until "2026-02-12 10:00:00" --pretty=format:"%H")
	echo $commitHash
	git checkout $commitHash
	javac Cipher.java
	java Cipher
	if [[ -f "output.txt" ]]
	then
		studentOutput=$(cat output.txt)
		if [[ $studentOutput == $expectedOutput ]]
		then
			score="1"
		fi
	fi


	cd ..
	echo "$studentName $score" >> $output

done
