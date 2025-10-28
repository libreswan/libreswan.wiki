# Quick howto

## Build podman image of Fedora rawhide and compile

    sudo make DISTRO=fedora DISTRO_REL=rawhide TRAVIS_ENABLED=true travis-docker-image
    sudo make PWD=$PWD DISTRO=fedora DISTRO_REL=rawhide TRAVIS_ENABLED=true travis-docker-start
    make DISTRO=fedora DISTRO_REL=rawhide  TRAVIS_ENABLED=true travis-docker-make
    #to get shell on rawhide
    sudo podman exec -ti swanbase /bin/bash

## Stop podman instance

    sudo podman stop swanbase
    sudo podman rm swanbase