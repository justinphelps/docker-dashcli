# About

[DASH](https://www.dmtf.org/standards/dash) is a remote management protocol similar to [IPMI](https://en.wikipedia.org/wiki/Intelligent_Platform_Management_Interface) or [Intel Active Management](https://www.intel.com/content/www/us/en/architecture-and-technology/vpro/overview.html) and is used for lights-out management of computer systems.

Jumps through some hoops to make thie X86_64 binary work on Mac M/arm64

# Purpose

This repository containerises the Ubuntu packaged DASH client from AMD, so you use DASH without running Ubuntu or cluttering your system with the DASH dependencies.

Updates the Dockerfile and Makefile to work correctly on ARM64 Macs by explicitly building for linux/amd64 platform. 

The dashcli .deb package's preinst and postinst scripts containinteractive prompts and Mono runtime compilation that fail under QEMU emulation, so I removed during installation. Also adds BuildKit cache mounts to speed up rebuilds by caching apt packages.

- Upgrade to dashcli version 7.0.0.2497 from 4.5.0.1621
- Add explicit platform targeting (linux/amd64) for cross-platform builds
- Extract and repackage .deb without problematic preinst/postinst scripts
- Enable Docker BuildKit with apt package caching for faster rebuilds (after many failures)s

# Building
requiers docker-buildx.

Running `make` will download the `dashcli` deb package from AMD, and install it in an Ubuntu 24.04 container.

```
$ git clone https://github.com/justinphelps/docker-dashcli.git
$ cd docker-dashcli/
$ make
$ docker run -it --rm dashcli:latest
```


# Usage

```
$ git clone https://github.com/justinphelps/docker-dashcli.git
$ cd docker-dashcli/

$ docker run -it --rm dashcli:latest
```

Refer to the output from `dashcli` (above) for DASH usage.

## Example

```
$ docker run -it --rm dashcli:latest -h 192.168.10.11 -S http -p 623 discover info


DASH system(s) discovered:
192.168.10.11:623
DASH Version       : 1.0.0
Product Vendor     : Dash Project
Product Version    : 1.0.0
Protocol Version   : http://schemas.dmtf.org/wbem/wsman/1/wsman.xsd
Security Profile(s): http://schemas.dmtf.org/wbem/wsman/1/wsman/secprofile/http/digest
http://schemas.dmtf.org/wbem/wsman/1/wsman/secprofile/https/digest
http://schemas.dmtf.org/wbem/wsman/1/wsman/secprofile/https/basic
```
