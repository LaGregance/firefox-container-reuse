# Container Reuse

This extension add an additional feature to Firefox Multi-Account Containers: when you open a new empty tab,
it will reuse the container of the previous active tab.

It help to keep environment separated will maintaining navigation easy, mainly for separate work & personal stuff.

## Setup

Tools and tasks are managed with [mise](https://mise.jdx.dev): run `mise install` once to get `web-ext`.

`manifest.json` is the manifest of the public AMO listing (https://addons.mozilla.org/firefox/addon/container-reuse/).
The prerelease build is self-distributed through GitHub: `scripts/assemble.sh` patches the manifest with
the prerelease add-on id and the `update_url` pointing to `update_manifest.json`.

## Development

Run `mise run dev` to start Firefox on a temporary profile with the extension loaded.

Alternatively, go to `about:debugging` -> This Firefox -> Load Temporary Add-on (select `manifest.json`).  
To see log: Tools -> Browser Tools -> Browser Console (CMD+MAJ+J) -> Select Multiprocess

## Release (Production - AMO)

1. Update version in `manifest.json`
2. Execute `mise run build:production`
3. Go to firefox addon developer Hub (https://addons.mozilla.org/en-US/developers/addon/container-reuse/versions)
4. Click "Upload New Version" -> Select `web-ext-artifacts/container_reuse-production-<version>.zip`, distributed "On this site"
5. Wait for the review, the update is then delivered by AMO

## Release (Beta - GitHub)

1. Update version in `manifest.json`
2. Execute `mise run build:prerelease`
3. Go to firefox addon developer Hub (https://addons.mozilla.org/en-US/developers/addon/002debba3c3946a98008/edit)
4. Click "Upload New Version" -> Select `web-ext-artifacts/container_reuse-prerelease-<version>.zip`
5. Wait the signature to be done and download the xpi file (https://addons.mozilla.org/en-US/developers/addon/002debba3c3946a98008/versions)
6. Update `update_manifest.json` with your new build

Then you can install the extension using:
 - Raw github content (click on link https://raw.githubusercontent.com/LaGregance/firefox-container-reuse/refs/heads/main/web-ext-artifacts/container_reuse-prerelease-1.4.xpi)
 - Manage extensions -> Setting (Gear icon) -> Install add-on from file -> Select the xpi file

Tips: to download the xpi instead of trying to install it:
- Go to `about:config`, set `browser.altClickSave` to true
- Go back to the page and use alt+click on the xpi link
