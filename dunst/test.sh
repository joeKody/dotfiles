#!/bin/bash

dunstctl close-all
killall dunst
dunst & 
dunstify 'test' 'hello'
