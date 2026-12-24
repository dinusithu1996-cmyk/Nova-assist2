
#!/usr/bin/env sh
set -eu

APP_HOME="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
GRADLE_VERSION="8.7"
GRADLE_ZIP_URL="https://services.gradle.org/distributions/gradle-${GRADLE_VERSION}-bin.zip"
GRADLE_HOME="${GRADLE_USER_HOME:-$HOME/.gradle}/wrapper/dists/gradle-${GRADLE_VERSION}-bin/nova"

if [ ! -x "$GRADLE_HOME/gradle-${GRADLE_VERSION}/bin/gradle" ]; then
  mkdir -p "$GRADLE_HOME"
  curl -sSL "$GRADLE_ZIP_URL" -o "$GRADLE_HOME/gradle.zip"
  unzip -qo "$GRADLE_HOME/gradle.zip" -d "$GRADLE_HOME"
  rm -f "$GRADLE_HOME/gradle.zip"
  chmod +x "$GRADLE_HOME/gradle-${GRADLE_VERSION}/bin/gradle"
fi

exec "$GRADLE_HOME/gradle-${GRADLE_VERSION}/bin/gradle" "$@"
