# https://just.systems

main_typ := "main.typ"
main_pdf := "main.pdf"
dbname := "m_sem2_ds"
std_sql := "standard.sql"
vault_sql := "vault.sql"

default:
    just --list --list-submodules

watch:
    typst watch {{ main_typ }} {{ main_pdf }}

sql:
    psql -d {{ dbname }} --file {{ std_sql }}

vault:
    psql -d {{ dbname }} --file {{ vault_sql }}
