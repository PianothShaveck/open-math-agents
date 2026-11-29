#!/bin/bash
set -eu
read -r _ _ _ clauses < "$1.cnf"
(
    ulimit -v 550000
    ./trim "$clauses" "$1.lrat" "$1.trim.lrat"
)
