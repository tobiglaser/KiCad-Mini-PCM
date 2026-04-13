# Simple Plugin and Content Manager (PCM)-Repo for KiCad

This is a small utility to give you a head start in addon development for KiCad.
It may be especially helpful in the deployment stage.
If you own a webserver, it is pretty simple to host your own repository files.
This script enables you to easily ship your nightly builds to yourself
(for testing) as well as to your users.
All without annoying the hard working KiCad devs.
How you can publish your addon on the official repository is described
[here](https://dev-docs.kicad.org/en/addons/#_submitting_your_package).

Note that this repo currently does not support displaying each addons `icon.png`.
Thus the default cardboard box icon will be shown.

## How it works

`update-repo.sh` will compile and upload a `repository.json` as well as a `packages.json` and any `.zip` archives to your webserver.
The `repository.json` contains general information about the PCM repo.
Most importantly the link to the `packages.json` and it's SHA256 hash.
The `packages.json` itself contains data about the individual packages.
This data are gathered from each packages individual `metadata.json` and listed in a JSON array.
The `metadata.json`s contain the `.zip`s SHA256 hash as well as a download link.


## Getting started

  - Get a webserver that is capable of hosting files and enables you to upload them via `sftp`.
  - Enter address and username into a `server_info.sh`.
    ```
    USER="my_user"
    SERVER="my-web-server.de"
    ```
  - Ensure that that user points directly to the correct folder on the webserver or adjust the destination addresses in the script.
  - Edit the `repository.json` to your hold your data rather than mine.
  - Create a folder structure where your Addons are next to this repo.
  For a corresponding python plugin template, see [KiPNG](https://github.com/tobiglaser/KiPNG).
    ```
    KiCad-Addons/
    ├── KiCad-Mini-PCM/
    │   ├── build/
    │   ├── update-repo.sh
    │   └── repository.json
    ├── PluginA/
    │   ├── build/
    │   │   ├── metadata.json
    │   │   └── PluginA.zip
    │   └── build.sh
    └── PluginB/
        ├── build/
        │   ├── metadata.json
        │   └── PluginB.zip
        └── build.sh
    ```

  - Run the script with each of the plugin names as arguments.
  It is assumed this name is used consistently for the `.zip`-files.
  The script `cd`'s itself into the `KiCad-Mini-PCM`-directory,
  so it can be run from anywhere.
    ```
    ./KiCad-Mini-PCM/update-repo.sh PluginA PluginB
    ```
  - You can test your Repo in the online PCM-Browser at [kicad.org/PCM](https://www.kicad.org/pcm/), where you can also get valuable error messages.
  In the case of the default settings here, the address would be `"https://tobiglaser.de/kicad-tests/repository.json"` (Which I might deactivate.)
  - If everything works out, add that address to your KiCad-PCM.

