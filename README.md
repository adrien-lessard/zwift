# Zwift on Linux with a Bluetooth trainer

Zwift runs in the [netbrain/zwift](https://github.com/netbrain/zwift) container, where Wine cannot
pair Bluetooth trainers. [qdomyos-zwift](https://github.com/cagnulein/qdomyos-zwift) (QZ) runs on
the host, connects to the trainer over Bluetooth, and exposes it to Zwift as a Wahoo Direct Connect
trainer over the network.

```
trainer --BLE--> QZ (host) --Direct Connect (TCP + mDNS)--> Zwift (container, host networking)
```

## Setup

```sh
git clone --recurse-submodules git@github.com:adrien-lessard/zwift.git
cd zwift
scripts/install-deps.sh     # apt packages from deps.txt (sudo)
scripts/build-qz.sh         # applies patches/, builds qdomyos-zwift/src/qdomyos-zwift
netbrain-zwift/bin/install.sh
mkdir -p ~/.config/zwift && cat config.example >> ~/.config/zwift/config
```

## Run

```sh
./start-all.sh
```

## Patches

`patches/qdomyos-zwift-no-root.patch` lets QZ run as a normal user when
`-no-virtual-device-bluetooth` is passed. Root is only needed to advertise the virtual Bluetooth
device, which Direct Connect does not use.

## Updating

```sh
scripts/update-submodules.sh   # re-pins both submodules to upstream, stages the new pins
scripts/build-qz.sh
```

`update-submodules.sh` warns when a patch no longer applies.
