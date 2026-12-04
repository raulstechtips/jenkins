# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Add the `builder-large` agent pod template. It is the same as `builder`, but its Kaniko container requests 10Gi of memory with a 12Gi limit, for image builds that need more memory, such as the Infisical fork ([DEVSECOPS-208](https://raulstechtips.atlassian.net/browse/DEVSECOPS-208)).
- Add the `builder-medium` agent pod template. It is the same as `builder`, but its Kaniko container requests 5Gi of memory with a 7Gi limit, for image builds that need more than 4Gi, such as the SereneWealth backend ([SWEALTH-380](https://raulstechtips.atlassian.net/browse/SWEALTH-380)).

### Changed

- Publish the chart and the `jenkins-controller` image to GHCR instead of Harbor, so the PROD cluster pulls Jenkins without a dependency on the dev cluster. Turn off `argo-deploy`, because Jenkins no longer runs on the dev cluster; change the PROD Argo file in `cluster-config` by hand ([DEVSECOPS-230](https://raulstechtips.atlassian.net/browse/DEVSECOPS-230)).
- Move the Kaniko container resources of `builder-medium` and `builder-large` into the new `jenkins.kanikoResources.medium` and `jenkins.kanikoResources.large` values. The pod `yamlTemplate` reads them, so an environment values file can override one key, such as `jenkins.kanikoResources.large.requests.cpu`, without a copy of the Kaniko container. The defaults are the same as before: no CPU limit, a 10m CPU request, and 5Gi/7Gi (medium) and 10Gi/12Gi (large) memory ([DEVSECOPS-23](https://raulstechtips.atlassian.net/browse/DEVSECOPS-23)).

### Fixed

## [0.1.0] - 2026-11-08

### Added

- Move Jenkins out of [cluster-config](https://github.com/raulstechtips/cluster-config) into this standalone repo, which manages the Jenkins chart ([DEVSECOPS-32](https://raulstechtips.atlassian.net/browse/DEVSECOPS-32)).

### Changed

- Set the chart version to `0.0.0` and remove `appVersion`, because the build version comes from the release tags and the controller image tag comes from the chart version ([DEVSECOPS-191](https://raulstechtips.atlassian.net/browse/DEVSECOPS-191)).
- Add the `ignore-committer-strategy` plugin and use it in the organization folder build strategies, so a push with only `raulstechtips-jenkins[bot]` commits starts no branch build ([DEVSECOPS-191](https://raulstechtips.atlassian.net/browse/DEVSECOPS-191)).
- Raise the `checks-api` pin to `434.va_a_3dd79d7723`, which the plugin's `junit` dependency needs ([DEVSECOPS-191](https://raulstechtips.atlassian.net/browse/DEVSECOPS-191)).

[Unreleased]: https://github.com/raulstechtips/jenkins/compare/0.1.0...HEAD
[0.1.0]: https://github.com/raulstechtips/jenkins/releases/tag/0.1.0
