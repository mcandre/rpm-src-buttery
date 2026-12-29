# rpm-src-buttery: rpm-src package for buttery

```sh
sudo dnf install git golang make rpm-build
git clone --depth 1 https://github.com/mcandre/rpm-src-buttery.git ~/src/github.com/mcandre/rpm-src-buttery
cd ~/src/github.com/mcandre/rpm-src-buttery
make
find "build/RPMS/$(uname -m)" -name "buttery-*.rpm" -exec dnf install "{}" +
```
