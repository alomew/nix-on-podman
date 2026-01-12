# if we are in a container with nix activated
if [ -n "${NIX_REMOTE}" ]; then
    export PATH="${PATH}:/nix/var/nix/profiles/default/bin"
fi