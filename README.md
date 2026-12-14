# Trans-RoutE-Townish (transroutownish) :small_blue_diamond: Urban bus routing microservice prototype :small_blue_diamond: <img src="https://vlang.io/img/v-logo.png" style="border:0;width:32px" alt="V" />

**A daemon written in V, designed and intended to be run as a microservice,
<br />implementing a simple urban bus routing prototype**

**Rationale:** This project is a *direct* **[V](https://vlang.io "The V Programming Language")** port of the earlier developed **Urban bus routing microservice prototype**, written in C99 using **[libsoup-3.0](https://libsoup.gnome.org/libsoup-3.0/ "Soup &ndash; 3.0: HTTP client/server library for GNOME")** web client/server library, and tailored to be run as a microservice in a Docker container. The following description of the underlying architecture and logics has been taken **[from here](https://github.com/rgolubtsov/transroutownish-proto-bus-libsoup/blob/main/README.md)** almost as is, without any principal modifications or with little adjustment.

Consider an IoT system that aimed at planning and forming a specific bus route for a hypothetical passenger. One crucial part of such system is a **module**, that is responsible for filtering bus routes between two arbitrary bus stops where a direct route is actually present and can be found easily. Imagine there is a fictional urban public transportation agency that provides a wide series of bus routes, which covered large city areas, such that they are consisting of many bus stop points in each route. Let's name this agency **Trans-RoutE-Townish Co., Ltd.** or in the Net representation&mdash;**transroutownish.com**, hence the name of the project.

A **module** that is developed in this repo is dedicated to find out quickly, whether there is a direct route in a list of given bus routes between two specified bus stops. By design, it should report back to the IoT system immediately with the result `true` if such a route is found, i.e. it exists in the bus routes list, or `false` otherwise, by producing a simple JSON object like the following:

```json
{
    "from"   : <starting_bus_stop_point>,
    "to"     : <ending_bus_stop_point>,
    "direct" : true
}
```

Values of placeholders `<starting_bus_stop_point>` and `<ending_bus_stop_point>` above are bus stop IDs: unique decimal positive integer numbers, taken right from the inputs passed to this module.

A bus routes list is a plain text file where each route has its own unique ID (decimal positive integer number) and a sequence of its bus stop IDs. Each route occupies only one line in this file, so that they are all representing something similar to a list&mdash;the list of routes. The first number in a route is always its own ID. Other consequent numbers after it are simply IDs of bus stops in this route, up to the end of line. All IDs in each route are separated by whitespace (spaces or tabs) but not a newline character.

There are some constraints:
1. Routes are considered not to be a round trip journey, that is they are operated in the forward direction only.
2. All IDs (of routes and bus stops) must be represented by decimal positive integer numbers, in the range `1 .. 2,147,483,647`.
3. Any bus stop ID may occure in the current route only once, but it might be presented in any other route too.

The list of routes is usually mentioned throughout the source code of this module as a **routes data store** and a sample routes data store can be found in the `data/` directory of this repo.

Since the microservice architecture for building independent backend modules of a composite system is very prevalent and widely adopted nowadays, this seems quite natural to create a microservice that might be containerized and run as a daemon serving a continuous flow of HTTP requests.

Generally speaking, this project might be explored as a PoC (Proof of Concept) on how to develop V REST API service, running standalone as a conventional daemon in host or VM environment or in a containerized form managed by Docker.

Surely, one may consider this project to be suitable for a wide variety of applied areas and may use this prototype as: (1) a template for building similar microservices, (2) for evolving it to make something more universal, or (3) to simply explore it and take out some snippets and techniques from it for *educational purposes*, etc.

---

## Table of Contents

* **[Building](#building)**
* **[Running](#running)**
* **[Consuming](#consuming)**

## Building

The microservice might be built and run successfully under **Arch Linux** (proven).&mdash;First install the necessary dependencies (`base-devel`, `tcc`, `docker`, `docker-buildx`):

```
$ sudo pacman -Syu base-devel tcc docker docker-buildx
...
```

The V package can be installed from the [AUR](https://aur.archlinux.org "Arch User Repository") (Arch User Repository) since it is not yet added to the official Arch Linux repositories&mdash;simply download a [tarball snapshot](https://aur.archlinux.org/cgit/aur.git/snapshot/vlang.tar.gz) of the [V AUR package](https://aur.archlinux.org/packages/vlang), extract it to a temporary directory and do build/install it system-wide:

```
$ mkdir -p aur/build && cd aur/build/
$ tar -xvf ~/vlang.tar.gz
...
$ cd vlang/ && makepkg -sirc
...
```

Then V can be invoked from anywhere just like system default C compiler:

```
$ v --version
V 0.5.2
```

> **Note:** Since V is still in beta state and changing continuously, this project is currently being developed using the version of V given above, from 13th of July, 2026. Recently, on 5th of December, 2026 **V 0.5.3** has been released, but the V AUR package isn't updated yet.

---

Then pull and install all the necessary third-party modules:

```
$ v install
Detected v.mod file inside the project directory. Using it...
Scanning `vseryakov.syslog`...
Installing `vseryakov.syslog`...
Installed `vseryakov.syslog` in ~/.vmodules/vseryakov/syslog .
```

---

**Build** the microservice using the **V frontend**:

```
$ BIN_DIR="bin"; \
  SRC_DIR="."; \
  v -o ${BIN_DIR}/busd ${SRC_DIR}
```

One can also **build** the microservice using **GNU Make** (optional, but for convenience&mdash;it covers the same **V frontend** build workflow under the hood):

```
$ make clean
...
$ make all  # <== Building the daemon.
...
```

## Running

**Run** the microservice using its executable directly, built previously by the V frontend or GNU Make's `all` target:

```
$ ./bin/busd; echo $?
...
0
```

**TBD** :cd:

## Consuming

**TBD** :cd:

---

**WIP** :dvd:
