#!/usr/bin/env bash

set -eu

export LANG="en_US.UTF-8"
export HOMEBREW_NO_AUTO_UPDATE=1
export HOMEBREW_NO_INSTALL_CLEANUP=1

# Allow sudo without password

# shellcheck disable=SC2154
echo "${account.password}" | sudo -S sh -c "mkdir -p /etc/sudoers.d/"
# shellcheck disable=SC2154
echo "${account.password}" | sudo -S sh -c "echo '${account.username} ALL=(ALL) NOPASSWD: ALL' | EDITOR=tee visudo /etc/sudoers.d/${account.username}"

# Install command line tools

touch /tmp/.com.apple.dt.CommandLineTools.installondemand.in-progress
softwareupdate --list | sed -n 's/.*Label: \(Command Line Tools for Xcode-.*\)/\1/p' | xargs -I {} softwareupdate --install '{}'
rm /tmp/.com.apple.dt.CommandLineTools.installondemand.in-progress

# Enable autologin

# shellcheck disable=SC2086
sudo defaults write /Library/Preferences/com.apple.loginwindow autoLoginUser ${account.username}
sudo defaults write /Library/Preferences/com.apple.screensaver loginWindowIdleTime 0

sudo python3 ~/kc-passwd.py "${account.password}"
rm -rf ~/kc-passwd.py

# Disable screensaver

defaults -currentHost write com.apple.screensaver idleTime 0

# Disable sleep

sudo systemsetup -setsleep Off 2> /dev/null

# Disable screen lock

# shellcheck disable=SC2086
sysadminctl -screenLock off -password ${account.password}

spctl --status | grep -q 'assessments disabled'

# Disabling spotlight"

sudo mdutil -a -i off

# Swipe scroll direction

defaults write -g com.apple.swipescrolldirection -bool true

# Install Homebrew

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
/opt/homebrew/bin/brew shellenv > ~/.zprofile
# shellcheck source=None
source ~/.zprofile

/opt/homebrew/bin/brew update
/opt/homebrew/bin/brew install git git-lfs zsh
/opt/homebrew/bin/brew install xcodesorg/made/xcodes
# shellcheck disable=SC2154,SC2086
/opt/homebrew/bin/brew tap ${join(" ", install.brew.taps)}
# shellcheck disable=SC2154,SC2086
/opt/homebrew/bin/brew install --formula ${join(" ", install.brew.packages)}
# shellcheck disable=SC2154,SC2086
/opt/homebrew/bin/brew install --cask ${join(" ", install.brew.casks)}

# Enable Git LFS
git lfs install

# Install Xcode

# shellcheck disable=SC1083,SC2288
%{ for x in install.xcode ~}
# shellcheck disable=SC2154,SC1083
sudo xcodes install "${x.version}" --experimental-unxip --path "/Users/${account.username}/Xcode-${x.version}.xip" --empty-trash %{if x.select} --select %{endif}
# shellcheck disable=SC1083,SC2288
%{ endfor ~}

sudo xcodebuild -license accept
xcodebuild -runFirstLaunch

# Install Xcode Runtimes

# shellcheck disable=SC1083,SC2288
%{ for p in install.xcode-platforms ~}
# shellcheck disable=SC2154
sudo xcodes runtimes install "${p.platform} ${p.version}"
sleep 90
# shellcheck disable=SC1083,SC2288
%{ endfor ~}

# Install Swift

swiftly init -y
# shellcheck disable=SC2154
swiftly install --use "${install.swift}"

# Install Vulkan SDK

unzip "vulkansdk-macos-${install.vulkan-sdk}.zip"

sudo "/Users/${account.username}/vulkansdk-macOS-${install.vulkan-sdk}.app/Contents/MacOS/vulkansdk-macOS-${install.vulkan-sdk}" \
  --root /opt/vulkan-sdk \
  --accept-licenses \
  --default-answer \
  --confirm-command install

rm -rf "/Users/${account.username}/vulkansdk-macos-${install.vulkan-sdk}.zip"
rm -rf "/Users/${account.username}/vulkansdk-macOS-${install.vulkan-sdk}.app"

# Install gems
# shellcheck disable=SC2086
sudo gem install ${join(" ", install.gems)}

# Fix env
echo '' >> ~/.zprofile
# shellcheck disable=SC2016
echo 'export PATH="/opt/vulkan-sdk/macOS/bin:/usr/local/bin:$PATH"' >> ~/.zprofile

# Install Guest Agent
/opt/homebrew/bin/brew install cirruslabs/cli/tart-guest-agent

cat << EOF | sudo tee -a /Library/LaunchAgents/org.cirruslabs.tart-guest-agent.plist
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
    <dict>
        <key>Label</key>
        <string>org.cirruslabs.tart-guest-agent</string>
        <key>ProgramArguments</key>
        <array>
            <string>/opt/homebrew/bin/tart-guest-agent</string>
            <string>--run-agent</string>
        </array>
        <key>EnvironmentVariables</key>
        <dict>
            <key>PATH</key>
            <string>/bin:/usr/bin:/usr/sbin:/usr/local/bin:/opt/homebrew/bin</string>
            <key>TERM</key>
            <string>xterm-256color</string>
        </dict>
        <key>WorkingDirectory</key>
        <string>/Users/admin</string>
        <key>RunAtLoad</key>
        <true/>
        <key>KeepAlive</key>
        <true/>
        <key>StandardOutPath</key>
        <string>/tmp/tart-guest-agent.log</string>
        <key>StandardErrorPath</key>
        <string>/tmp/tart-guest-agent.log</string>
    </dict>
</plist>
EOF

cat << EOF | sudo tee -a /Library/LaunchDaemons/org.cirruslabs.tart-guest-daemon.plist
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
    <dict>
        <key>Label</key>
        <string>org.cirruslabs.tart-guest-daemon</string>
        <key>ProgramArguments</key>
        <array>
            <string>/opt/homebrew/bin/tart-guest-agent</string>
            <string>--run-daemon</string>
        </array>
        <key>EnvironmentVariables</key>
        <dict>
            <key>PATH</key>
            <string>/bin:/usr/bin:/usr/sbin:/usr/local/bin:/opt/homebrew/bin</string>
        </dict>
        <key>WorkingDirectory</key>
        <string>/var/empty</string>
        <key>RunAtLoad</key>
        <true/>
        <key>KeepAlive</key>
        <true/>
        <key>StandardOutPath</key>
        <string>/tmp/tart-guest-daemon.log</string>
        <key>StandardErrorPath</key>
        <string>/tmp/tart-guest-daemon.log</string>
    </dict>
</plist>
EOF

cat << EOF | sudo tee -a /Library/LaunchDaemons/limit.maxfiles.plist
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
  <dict>
    <key>Label</key>
    <string>limit.maxfiles</string>
    <key>ProgramArguments</key>
    <array>
      <string>launchctl</string>
      <string>limit</string>
      <string>maxfiles</string>
      <string>65536</string>
      <string>524288</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>ServiceIPC</key>
    <false/>
  </dict>
</plist>
EOF

sudo chown root:wheel /Library/LaunchAgents/org.cirruslabs.tart-guest-agent.plist
sudo chown root:wheel /Library/LaunchDaemons/org.cirruslabs.tart-guest-daemon.plist
sudo chown root:wheel /Library/LaunchDaemons/limit.maxfiles.plist

sudo chmod 0644 /Library/LaunchAgents/org.cirruslabs.tart-guest-agent.plist
sudo chmod 0644 /Library/LaunchDaemons/org.cirruslabs.tart-guest-daemon.plist
sudo chmod 0644 /Library/LaunchDaemons/limit.maxfiles.plist
