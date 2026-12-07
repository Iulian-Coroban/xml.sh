#!/bin/bash

#directorul in care se afla scriptul, ca sa putem apela scripturile asociate indiferent din ce folder este rulat xml.sh
dir="$(dirname "$0")"

#afiseaza mesajul de utilizare
utilizare() {
    echo "Utilizare: $(basename "$0") <fisier.xml> [-validate] [-list] [-get <tag>] [-set <cale> <valoare>] [-insert <cale> <element>] [-prettify]"
}

#verificare daca exista fisierul trimis ca parametru la linia de comanda
if [ $# -lt 1 ]; then
    utilizare
    exit 1
fi

file="$1"
shift

if [ ! -f "$file" ]; then
    echo "Fisierul nu exista: $file"
    utilizare
    exit 1
fi

if [ $# -lt 1 ]; then
    utilizare
    exit 1
fi

tag=""
item=""
valoare=""

out="$("$dir/validate.sh" "$file" | tr -d '\r\n')"

if [[ "$out" == "XML Invalid" ]]; then
    echo "XML Invalid"
    exit 1
fi

status=0

while [ $# -gt 0 ]; do
    case "$1" in
        -validate)
            "$dir/validate.sh" "$file"
            shift
            ;;
        -list)
            "$dir/list.sh" "$file"
            shift
            ;;
        -set)
            if [ $# -lt 3 ]; then
                echo "Parametrii invalizi"
                exit 1
            fi

            item="$2"
            valoare="$3"
            "$dir/set.sh" "$file" "$item" "$valoare"
            shift 3
            ;;
        -get)
            if [ $# -lt 2 ]; then
                echo "Parametrii invalizi"
                exit 1
            fi
            tag="$2"
            "$dir/prettify.sh" "$file" | "$dir/get.sh" "$tag"
            shift 2
            ;;
       -insert)
            if [ $# -lt 3 ]; then
                echo "Parametrii invalizi"
                exit 1
            fi
            tag="$2"
            item="$3"
            "$dir/insert.sh" "$file" "$tag" "$item"
            shift 3
           ;;
        -prettify)
            "$dir/prettify.sh" "$file"
            shift
            ;;
        *)
            echo "Optiune necunoscuta: $1"
            utilizare
            status=1
            shift
            ;;
    esac
done

exit $status
