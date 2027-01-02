# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

### Changed

- Dependency updates
  - Upgrade `pipeline-graph-view` from `1053.v9df19e6ceed2` to `1191.vd6a_0c5730016`.

### Fixed

## [2.1.1] - 2026-12-30

### Changed

- Dependency updates
  - Upgrade `configuration-as-code` from `2165.vcf993974c8eb_` to `2166.v72b_0b_61a_8482`.
  - Upgrade `job-dsl` from `3768.vd62296a_0e79e` to `3775.vcb_e6f48888f3`.

## [2.1.0] - 2026-12-30

### Changed

- Dependency updates
  - Upgrade the `jenkins` chart from `5.15.26` to `5.16.1`.
  - Upgrade `jenkins-shared-library` from `2.0.0` to `2.1.1`.

## [2.0.2] - 2026-12-30

### Fixed

- Hotfix: Turn on `jenkins.agent.garbageCollection` for the `jenkins` and `jenkins-builds` namespaces, so Jenkins deletes agent pods that stay after a cancelled build.

## [2.0.1] - 2026-12-29

### Fixed

- Hotfix: Set `jenkins.agent.activeContainers` to `false`, so registry logins with a `$` in the username work again.

## [2.0.0] - 2026-12-28

### Changed

- Dependency updates
  - Upgrade `jenkins-shared-library` from `1.3.0` to `2.0.0`.

- Dependency updates
  - Upgrade the `jenkins` chart from `5.15.25` to `5.15.26`.

- Dependency updates
  - Upgrade `job-dsl` from `3767.v1445a_5595941` to `3768.vd62296a_0e79e`.

- Dependency updates
  - Upgrade `checks-api` from `434.va_a_3dd79d7723` to `441.v54e82638ca_71`.
  - Upgrade `configuration-as-code` from `2136.veb_3a_554550b_f` to `2165.vcf993974c8eb_`.
  - Upgrade `git` from `5.11.0` to `5.11.1`.
  - Upgrade `github` from `1.47.0` to `1.48.0`.
  - Upgrade `github-branch-source` from `1986.v801e40614d00` to `1989.v8b_98b_d4859b_7`.
  - Upgrade `github-checks` from `710.v756946918b_dd` to `722.v7a_d15b_1d0db_f`.
  - Upgrade `job-dsl` from `3732.v9a_c49a_61a_313` to `3767.v1445a_5595941`.
  - Upgrade `kubernetes` from `4560.vc25b_83890c34` to `4568.v451eb_61b_83ea_`.
  - Upgrade `kubernetes-credentials-provider` from `1.315.v92008589c044` to `1.324.v5271cd145cb_1`.
  - Upgrade `matrix-auth` from `3.3` to `3.3.1`.
  - Upgrade `oic-auth` from `4.731.v4932b_506e767` to `4.741.ve990de97ea_5b_`.
  - Upgrade `pipeline-utility-steps` from `3.810.va_7672d206740` to `3.816.va_79220a_c9111`.
  - Upgrade `uno-choice` from `2.8.11` to `2.8.12`.

- Dependency updates
  - Upgrade `actions/checkout` from `v4.3.1` to `v4.4.0`.
  - Upgrade the `alpine/k8s` image from `1.30.14` to `1.37.4`.
  - Upgrade the `debian` image from `a717a33` to `09afc60`.
  - Upgrade the `docker.io/martizih/kaniko` image from `v1.28.6-debug` to `v1.29.4-debug`.
  - Upgrade the `jenkins` chart from `5.9.73` to `5.15.25`.
  - Upgrade `jenkins-shared-library` from `1.2.0` to `1.3.0`.
  - Upgrade the `jenkins/jenkins` image from `2.580.1-jdk25` to `2.580.3-jdk25`.
  - Upgrade `jenkinsci/plugin-installation-manager-tool` from `2.15.0` to `2.17.0`.

- [DEVSECOPS-31](https://raulstechtips.atlassian.net/browse/DEVSECOPS-31)
  - Regenerate `plugins/plugins.lock.txt` in the Renovate PRs that update plugins.
  - Let Renovate update the version and checksum of the plugin tool in `plugins/lock.sh`.
  - Update all plugins in one Renovate PR, because they depend on each other. `pipeline-graph-view` has its own PR, because its new version needs a newer Jenkins.
  - Let `plugins/lock.sh` run with Java when Docker is not available, so that Renovate can regenerate the plugin lock.

### Fixed

- [DEVSECOPS-31](https://raulstechtips.atlassian.net/browse/DEVSECOPS-31)
  - Check the image name in the chart tests, but not its exact version. A version update no longer fails the tests.
  - Accept quotation marks around the Helm folder settings in the chart tests, which version 5.15 of the upstream chart adds.

### Removed

- [DEVSECOPS-31](https://raulstechtips.atlassian.net/browse/DEVSECOPS-31)
  - Removed github actions

## [1.1.0] - 2026-12-26

### Added

- [DEVSECOPS-250](https://raulstechtips.atlassian.net/browse/DEVSECOPS-250)
  - Add the SonarQube Scanner for Jenkins plugin to the controller image.

### Changed

- [DEVSECOPS-250](https://raulstechtips.atlassian.net/browse/DEVSECOPS-250)
  - Upgrade `jenkins-shared-library` from `1.0.0` to `1.2.0`.

### Fixed

- [DEVSECOPS-220](https://raulstechtips.atlassian.net/browse/DEVSECOPS-220)
  - Raise the generic agent jnlp container memory limit from 512Mi to 2Gi, so the git checkout of a large repository is not OOM-killed. The builder and deployer jnlp limits stay at 512Mi.

- [DEVSECOPS-247](https://raulstechtips.atlassian.net/browse/DEVSECOPS-247)
  - Raise the generic agent shell container memory limit from 512Mi to 2Gi.

## [1.0.0] - 2026-12-12

### Added

- [DEVSECOPS-238](https://raulstechtips.atlassian.net/browse/DEVSECOPS-238)
  - Add the `uno-choice` (Active Choices) plugin, pinned to `2.8.11`. The platform-operations `Jobs/Release` job uses it for a repository drop-down list that a Groovy script fills each time the parameter page opens, and for the Major, Minor and Patch radio buttons. `plugins/lock.sh` also updated the dependencies in `plugins.lock.txt` to their newest compatible versions ().

- [DEVSECOPS-208](https://raulstechtips.atlassian.net/browse/DEVSECOPS-208)
  - Add the `builder-large` agent pod template. It is the same as `builder`, but its Kaniko container requests 10Gi of memory with a 12Gi limit, for image builds that need more memory, such as the Infisical fork.

- [SWEALTH-380](https://raulstechtips.atlassian.net/browse/SWEALTH-380)
  - Add the `builder-medium` agent pod template. It is the same as `builder`, but its Kaniko container requests 5Gi of memory with a 7Gi limit, for image builds that need more than 4Gi, such as the SereneWealth backend.

- [DEVSECOPS-235](https://raulstechtips.atlassian.net/browse/DEVSECOPS-235)
  - Add `activeProfile` (default `prod`, `global.activeProfile` wins). With `prod`, NetworkPolicies deny all traffic in the `jenkins` namespace except DNS egress, then allow: Traefik and the agents to the controller, the controller to the API server, Traefik and the public internet, the agents to the controller, Traefik, the public internet and `networkPolicy.agentExtraEgress`, and the `deployer` agents to the API server.
  - Add the `jenkins-builds` namespace (Pod Security `baseline`) with the controller agent permissions and a NetworkPolicy for the Kaniko builder pods.

### Changed

- [DEVSECOPS-239](https://raulstechtips.atlassian.net/browse/DEVSECOPS-239)
  - Set `argo-release-targets` in `project-pipeline-config.yaml`. When `argo-deploy` is on, a release opens a `cluster-config` pull request for `argo/prod/jenkins.yaml`. The library no longer uses `project-name` as a default target.

- [DEVSECOPS-235](https://raulstechtips.atlassian.net/browse/DEVSECOPS-235)
  - Run the `builder`, `builder-medium` and `builder-large` templates in the `jenkins-builds` namespace, because Kaniko runs as root. Pipelines must set `namespace 'jenkins-builds'` next to `inheritFrom`.
  - Meet the Pod Security `restricted` level in the `jenkins` namespace: the controller pod uses the `RuntimeDefault` seccomp profile, every controller container drops all capabilities, and `jenkins.agent.restrictedPssSecurityContext` sets the restricted fields on agent containers. The Kaniko containers set their own fields (root, default capabilities).
  - Turn off the upstream NetworkPolicies. They allowed ingress to the controller from any source and all egress.

- [DEVSECOPS-230](https://raulstechtips.atlassian.net/browse/DEVSECOPS-230)
  - Publish the chart and the `jenkins-controller` image to GHCR instead of Harbor, so the PROD cluster pulls Jenkins without a dependency on the dev cluster. Turn off `argo-deploy`, because Jenkins no longer runs on the dev cluster; change the PROD Argo file in `cluster-config` by hand.

- [DEVSECOPS-23](https://raulstechtips.atlassian.net/browse/DEVSECOPS-23)
  - Move the Kaniko container resources of `builder-medium` and `builder-large` into the new `jenkins.kanikoResources.medium` and `jenkins.kanikoResources.large` values. The pod `yamlTemplate` reads them, so an environment values file can override one key, such as `jenkins.kanikoResources.large.requests.cpu`, without a copy of the Kaniko container. The defaults are the same as before: no CPU limit, a 10m CPU request, and 5Gi/7Gi (medium) and 10Gi/12Gi (large) memory.

### Fixed

- [DEVSECOPS-239](https://raulstechtips.atlassian.net/browse/DEVSECOPS-239)
  - Rewrite the patch-number arithmetic in the GitHub Actions backup scripts so the strict Opengrep bash parser can read them. The Jenkins Opengrep scan failed with exit code 3 on these files.

- [DEVSECOPS-218](https://raulstechtips.atlassian.net/browse/DEVSECOPS-218)
  - Give the non-root deployer writable Helm configuration, cache, and data directories under the agent workspace. This fixes `helm repo add` failing with `mkdir /.config: permission denied`.

## [0.1.0] - 2026-11-08

### Added

- [DEVSECOPS-32](https://raulstechtips.atlassian.net/browse/DEVSECOPS-32)
  - Move Jenkins out of [cluster-config](https://github.com/raulstechtips/cluster-config) into this standalone repo, which manages the Jenkins chart.

### Changed

- [DEVSECOPS-191](https://raulstechtips.atlassian.net/browse/DEVSECOPS-191)
  - Set the chart version to `0.0.0` and remove `appVersion`, because the build version comes from the release tags and the controller image tag comes from the chart version.
  - Add the `ignore-committer-strategy` plugin and use it in the organization folder build strategies, so a push with only `raulstechtips-jenkins[bot]` commits starts no branch build.
  - Raise the `checks-api` pin to `434.va_a_3dd79d7723`, which the plugin's `junit` dependency needs.

[Unreleased]: https://github.com/raulstechtips/jenkins/compare/2.1.1...HEAD
[2.1.1]: https://github.com/raulstechtips/jenkins/compare/2.1.0...2.1.1
[2.1.0]: https://github.com/raulstechtips/jenkins/compare/2.0.2...2.1.0
[2.0.2]: https://github.com/raulstechtips/jenkins/compare/2.0.1...2.0.2
[2.0.1]: https://github.com/raulstechtips/jenkins/compare/2.0.0...2.0.1
[2.0.0]: https://github.com/raulstechtips/jenkins/compare/1.1.0...2.0.0
[1.1.0]: https://github.com/raulstechtips/jenkins/compare/1.0.0...1.1.0
[1.0.0]: https://github.com/raulstechtips/jenkins/compare/0.1.0...1.0.0
[0.1.0]: https://github.com/raulstechtips/jenkins/releases/tag/0.1.0
