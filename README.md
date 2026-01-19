# Setting Up Nix on Bazzite using Podman

## Setting up the shared volumes and daemon

Effectively we want a "multi-user" setup, where the `nix daemon` runs in a systemd container (Podman quadlet), and is triggered by Nix invocations in other containers

To build the image for the daemon quadlet:

``` bash
pushd nix-daemon-image
podman build -t ubuntu-determinate-nix:latest .
popd
```

To set up the quadlets, copy the files in `./quadlets` to `~/.config/containers/systemd/` and then run

``` bash
systemctl --user daemon-reload
systemctl --user start nix-daemon.service
```

To bring up a distrobox that can use this Nix, run

``` bash
pushd distroboxes
distrobox assemble create
popd
```
Copy `nix.sh` to `.bashrc.d/nix.sh`

## Notes

If this ever gets really slow, we should look into build users and possibly trusted users for cache downloads, see https://nix.dev/manual/nix/2.25/installation/multi-user