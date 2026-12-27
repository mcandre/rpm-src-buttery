SPEC      := buttery.spec
NAME      := buttery
REPO_URL  := https://github.com/mcandre/buttery.git
TOPDIR    := $(CURDIR)/build
SRC_DIR   := $(TOPDIR)/$(NAME)
TARBALL   := $(NAME).tar.gz

.PHONY: all dirs clone source srpm rpm clean

all: rpm

dirs:
	mkdir -p $(TOPDIR)/BUILD $(TOPDIR)/RPMS $(TOPDIR)/SOURCES $(TOPDIR)/SPECS $(TOPDIR)/SRPMS

clone: dirs
	@if [ ! -d "$(SRC_DIR)/.git" ]; then \
		git clone "$(REPO_URL)" "$(SRC_DIR)"; \
	else \
		git -C "$(SRC_DIR)" pull --ff-only; \
	fi

source: clone
	git -C "$(SRC_DIR)" archive --format=tar.gz --prefix=$(NAME)/ -o "$(TOPDIR)/SOURCES/$(TARBALL)" HEAD

# Computes RPM-valid Version (YYYYMMDD) and Release (1.<count>git<shortsha>) at build time
srpm: source
	@VER=$$(git -C "$(SRC_DIR)" log -1 --format=%cd --date=format:%Y%m%d); \
	COUNT=$$(git -C "$(SRC_DIR)" rev-list --count HEAD); \
	SHA=$$(git -C "$(SRC_DIR)" rev-parse --short HEAD); \
	REL="1.$${COUNT}git$${SHA}"; \
	rpmbuild \
		--define "_topdir $(TOPDIR)" \
		--define "pkg_version $${VER}" \
		--define "pkg_release $${REL}" \
		--define "src_tarball $(TARBALL)" \
		-bs $(SPEC)

rpm: source
	@VER=$$(git -C "$(SRC_DIR)" log -1 --format=%cd --date=format:%Y%m%d); \
	COUNT=$$(git -C "$(SRC_DIR)" rev-list --count HEAD); \
	SHA=$$(git -C "$(SRC_DIR)" rev-parse --short HEAD); \
	REL="1.$${COUNT}git$${SHA}"; \
	rpmbuild \
		--define "_topdir $(TOPDIR)" \
		--define "pkg_version $${VER}" \
		--define "pkg_release $${REL}" \
		--define "src_tarball $(TARBALL)" \
		-ba $(SPEC)

clean:
	rm -rf $(TOPDIR)
