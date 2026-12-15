#!/bin/bash

#Indico que el archivo de entrada es el fichero
fichero="$1"
#Cuento las lineas que tiene el fichero
lineas=$(wc -l < "$fichero")
#Divido el numero de lineas entre 16
mitad_16=$((lineas / 16))

#Provoco que se obtengan las lineas que resultan al dividir entre 16 y que los ficheros se actualicen.
head -n "$mitad_16" "$fichero" > "${fichero}.tmp"
mv "${fichero}.tmp" "$fichero"
