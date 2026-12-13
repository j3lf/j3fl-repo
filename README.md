# j3fl's Repo

Sileo source URL after deployment: https://j3fl.github.io/j3fl-repo/

1. Publish this repository as `j3fl/j3fl-repo`.
2. Set Settings → Pages → Source to **GitHub Actions**.
3. Create a GitHub Release tagged `v1.2.19-2` and attach `JurassicParkBuilderServer_1.2.19-2_iphoneos-arm64.deb` from this repository's `release-assets` folder.
4. Publish the release. If it was already published, run **Deploy Sileo repo to GitHub Pages** from Actions.

The workflow checks the release asset against the Sileo index and serves both from the same Pages site. The app IPA is supplied separately.
