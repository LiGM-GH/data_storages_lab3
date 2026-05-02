# https://just.systems

main_typ := "main.typ"
main_pdf := "main.pdf"
dbname := "m_sem2_ds"
std_sql := "standard.sql"
std_down := "standard.down.sql"
vault_sql := "vault.sql"
vault_down := "vault.down.sql"

default:
    just --list --list-submodules

watch:
    typst watch {{ main_typ }} {{ main_pdf }}

sql:
    psql --dbname={{ dbname }} --file {{ std_sql }}

sql-down:
    psql --dbname={{ dbname }} --file {{ std_down }}

vault:
    psql --dbname={{ dbname }} --file {{ vault_sql }}

vault-down:
    psql --dbname={{ dbname }} --file {{ vault_down }}
