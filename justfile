# https://just.systems

main_typ := "main.typ"
main_pdf := "main.pdf"

default:
    just --list --list-submodules

watch:
    typst watch {{ main_typ }} {{ main_pdf }}
