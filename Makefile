# =========================================
# Main Dispatcher Makefile
# =========================================

.PHONY: help pg-% mysql-%

help:
	@echo "=== Database Management Commands ==="
	@echo
	@echo "PostgreSQL Commands:"
	@echo "  make pg-list"
	@echo "  make pg-export"
	@echo "  make pg-import FILE=..."
	@echo "  make pg-createdb"
	@echo "  make pg-dropdb"
	@echo "  make pg-psql"
	@echo "  make pg-psql-db"
	@echo
	@echo "MySQL/MariaDB Commands:"
	@echo "  make mysql-list"
	@echo "  make mysql-export"
	@echo "  make mysql-import FILE=..."
	@echo "  make mysql-createdb"
	@echo "  make mysql-dropdb"
	@echo "  make mysql-mysql"
	@echo "  make mysql-mysql-db"
	@echo
	@echo "Dispatcher Pattern:"
	@echo "  make pg-<target>    → delegasi ke Makefile.pg"
	@echo "  make mysql-<target> → delegasi ke Makefile.mysql"
	@echo

# Delegasi ke Makefile.pg
pg-%:
	@$(MAKE) -f Makefile.pg $*

# Delegasi ke Makefile.mysql
mysql-%:
	@$(MAKE) -f Makefile.mysql $*
