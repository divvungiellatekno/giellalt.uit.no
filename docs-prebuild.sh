#!/usr/bin/env bash
# Repo-specific prep run by the shared docs workflow (giellalt/.github) before
# the Jekyll build, via its `prebuild_script` input. Ruby/bundler are already
# set up; Node ships on the runner image already (the shared workflow itself
# uses it for Pagefind), so no separate setup step is needed here.
set -euo pipefail

echo "docs-prebuild: building Slidev presentations"
# Always use the latest Slidev. Since 53.5.0 the MDC syntax (`mdc: true`,
# used by our slides) needs the separate @slidev/addon-comark package.
npm install -g @slidev/cli @slidev/addon-comark \
    @slidev/theme-default @slidev/theme-seriph playwright-chromium
chmod +x build-slidev.sh
CI=true NODE_ENV=production ./build-slidev.sh
