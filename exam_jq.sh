#!/bin/bash

echo "1. Display the number of attributes per document as well as the name attribute. How many attribute do they have ? Display only the first 12 lines with the head command"
jq '.[] | {name, attribute_count:(keys | length)}' people.json | head -12
echo "Command: jq '.[] | {name, attribute_count:(keys | length)}' people.json | head -12"
echo "Answer: Each character document has 17 attributes."
echo -e "\n--------------------------------------\n"


echo "2. How many \"unknown\" values are there for the \"birth_year\" attribute ? Use the tail command to isolate the response."
jq -r '.[] | .birth_year' people.json | grep -c "unknown" | tail -1
echo "Command: jq -r '.[] | .birth_year' people.json | grep -c \"unknown\" | tail -1"
echo "Answer: There are 42 characters with an unknown birth_year."
echo -e "\n--------------------------------------\n"



echo "3. Display each character's creation date and name. The creation date must be of this form: the year, the month and the day. Display only the first 10 lines"
jq -r '.[] | {name, created: (.created | split("T")[0])}' people.json | head -10
echo "Command: jq -r '.[] | {name, created: (.created | split(\"T\")[0])}' people.json | head -10"
echo -e "\n--------------------------------------\n"



echo "4. Some characters are born at the same time. Find all the pairs of ids (2 ids) of the characters born at the same time."
jq '[.[] | {id, birth_year}] | map(select(.birth_year != "unknown")) | group_by(.birth_year)[] | select(length > 1) | [.[].id]' people.json
echo "Command: jq '[.[] | {id, birth_year}] | map(select(.birth_year != \"unknown\")) | group_by(.birth_year)[] | select(length > 1) | [.[].id]' people.json"
echo "Answer: ids [1, 5], [4, 11], [6, 36], [43, 51], [21, 62], [32, 52] share the same birth_year."
echo -e "\n--------------------------------------\n"



echo "5. Return the number of the first movie (of the list) each character was seen in followed by the character's name. Display only the first 10 lines"
jq -r '.[] | {first_movie: (.films[0] | capture("(?<num>[0-9]+)").num), name}' people.json | head -10
echo "Command: jq -r '.[] | {first_movie: (.films[0] | capture(\"(?<num>[0-9]+)\").num), name}' people.json | head -10"
echo -e "\n--------------------------------------\n"




echo -e "\n----------------BONUS----------------\n"
mkdir -p bonus

# ========== 6 ==========
jq '[.[] | select(.height | test("^[0-9]+$"))]' people.json > bonus/people_6.json

# ========== 7 ==========
jq '[.[] | .height |= (if .|test("^[0-9]+$") then tonumber else . end)]' bonus/people_6.json > bonus/people_7.json

# ========== 8 ==========
jq '[.[] | select(.height >= 156 and .height <= 171)]' bonus/people_7.json > bonus/people_8.json

# ========== 9 ==========
jq -r 'min_by(.height) | "\(.name) is \(.height) tall"' bonus/people_8.json > bonus/people_9.txt




