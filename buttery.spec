%{?!pkg_version:%define pkg_version 0}
%{?!pkg_release:%define pkg_release 1}
%{?!src_tarball:%define src_tarball buttery.tar.gz}

Name:           buttery
Version:        %{pkg_version}
Release:        %{pkg_release}%{?dist}
Summary:        gif video editor
License:        0BSD
URL:            https://github.com/mcandre/buttery
Source0:        %{src_tarball}

BuildRequires:  golang >= 1.27.3
BuildRequires:  make

# Go binaries frequently trigger issues with rpmbuild's default debuginfo/dwz scripts
%global debug_package %{nil}

%description
motion smoothing video editor

%prep
%autosetup -n %{name}

%build
export CGO_ENABLED=0
go build -trimpath -mod=vendor -modcacherw -o %{name} ./cmd/%{name}

%install
install -Dpm 0755 %{name} %{buildroot}%{_bindir}/%{name}
install -Dpm 0644 man/man1/%{name}.1 %{buildroot}%{_mandir}/man1/%{name}.1

%files
%license LICENSE.md
%doc README.md
%{_bindir}/%{name}
%{_mandir}/man1/%{name}.1*

%changelog
* Sun Dec 27 2026 Andrew Pennebaker <n4jm4@pm.me>
- Rolling release build from upstream git HEAD
