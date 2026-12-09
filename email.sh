#!/bin/bash

curl -sL "$1" \
	| tr -d '\r\n' \
	| tr '<' '\n' \
	| grep '^a .*href="mailto:' \
	| sed -n 's/.*href="mailto:\([^"]*\)".*/\1/p'
