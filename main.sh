#!/usr/bin/env bash

set -u

mostrar_menu() {
  echo "QUIZ MATEMÁTICO"
  echo "1) Problemas de suma"
  echo "2) Problemas de resta"
  echo "3) Problemas de multiplicación"
  echo "4) Problemas de división"
  echo "5) Salir"
  echo -n "Elige una opción: "
}

es_entero() {
  local valor="$1"
  [[ "$valor" =~ ^-?[0-9]+$ ]]
}

hacer_pregunta() {
  local enunciado="$1"
  local respuesta_correcta="$2"
  local intentos_maximos=3
  local intento=1
  local respuesta

  while (( intento <= intentos_maximos )); do
    echo "$enunciado"
    echo -n "Intento $intento de $intentos_maximos: "
    if ! read -r respuesta; then
      echo
      return 1
    fi

    if ! es_entero "$respuesta"; then
      echo "Entrada inválida. Ingresa solo números enteros."
      continue
    fi

    if (( respuesta == respuesta_correcta )); then
      echo "Correcto. ¡Felicitaciones!"
      return 0
    fi

    if (( intento < intentos_maximos )); then
      echo "No es correcto, ¡ánimo! Inténtalo de nuevo."
    fi

    (( intento++ ))
  done

  echo "Se acabaron los intentos. La respuesta correcta era: $respuesta_correcta"
  return 1
}

problema_suma() {
  local a=$(( RANDOM % 101 ))
  local b=$(( RANDOM % 101 ))
  local respuesta=$(( a + b ))
  hacer_pregunta "¿Cuánto es $a + $b?" "$respuesta"
}

problema_resta() {
  local a=$(( RANDOM % 101 ))
  local b=$(( RANDOM % 101 ))
  local tmp

  if (( a < b )); then
    tmp=$a
    a=$b
    b=$tmp
  fi

  local respuesta=$(( a - b ))
  hacer_pregunta "¿Cuánto es $a - $b?" "$respuesta"
}

problema_multiplicacion() {
  local a=$(( RANDOM % 100 + 1 ))
  local b=$(( RANDOM % 10 + 1 ))
  local respuesta=$(( a * b ))
  hacer_pregunta "¿Cuánto es $a * $b?" "$respuesta"
}

problema_division() {
  local a_base=$(( RANDOM % 20 + 1 ))
  local b=$(( RANDOM % 10 + 1 ))
  local a=$(( a_base * b ))
  local respuesta=$(( a / b ))
  hacer_pregunta "¿Cuánto es $a / $b?" "$respuesta"
}

main() {
  local opcion

  while true; do
    mostrar_menu
    if ! read -r opcion; then
      echo
      echo "Gracias por jugar. Hasta luego."
      break
    fi

    case "$opcion" in
      1)
        problema_suma
        ;;
      2)
        problema_resta
        ;;
      3)
        problema_multiplicacion
        ;;
      4)
        problema_division
        ;;
      5)
        echo "Gracias por jugar. Hasta luego."
        break
        ;;
      *)
        echo "Opción inválida. Elige 1, 2, 3, 4 o 5."
        ;;
    esac

    echo
  done
}

main
