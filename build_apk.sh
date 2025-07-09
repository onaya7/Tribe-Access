#!/bin/bash

# Function to build APK for a specific flavor and mode
build_apk() {
  local flavor=$1
  local target=$2
  local mode=$3

  echo "Building $mode APK for flavor: $flavor"
  flutter build apk --flavor $flavor -t lib/$target --$mode
}

# Check if a flavor is provided
if [ -z "$1" ]; then
  echo "No flavor specified. Usage: ./build_apk.sh <flavor> [mode]"
  exit 1
fi

# Set the target Dart file based on the flavor
case $1 in
  production)
    target="main_production.dart"
    ;;
  staging)
    target="main_staging.dart"
    ;;
  development)
    target="main_development.dart"
    ;;
  *)
    echo "Invalid flavor specified. Valid flavors are: production, staging, development"
    exit 1
    ;;
esac

# Set the mode (default to release if not specified)
mode=${2:-"release"}
if [[ "$mode" != "debug" && "$mode" != "release" ]]; then
  echo "Invalid mode specified. Valid modes are: debug, release"
  exit 1
fi

# Build the APK for the specified flavor in the specified mode
build_apk $1 $target $mode

echo "Build process completed."