#!/bin/bash
echo "Total : $(wc -l < "$1")"
echo "Erreurs : $(grep -ciwE 'err|error' "$1")"
echo "Avertissements : $(grep -ci 'warn' "$1")"
echo "Top 5 IP :"
grep -oE '([0-9]+\.){3}[0-9]+' "$1" | sort | uniq -c | sort -nr | head -5
