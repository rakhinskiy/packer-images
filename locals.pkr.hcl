locals {
  boot = {
    tahoe = [
      # hello, hola, bonjour, etc.
      "<wait60s><spacebar>",
      # Language: most of the times we have a list of "English"[1], "English (UK)", etc. with
      # "English" language already selected. If we type "english", it'll cause us to switch
      # to the "English (UK)", which is not what we want. To solve this, we switch to some other
      # language first, e.g. "Italiano" and then switch back to "English". We'll then jump to the
      # first entry in a list of "english"-prefixed items, which will be "English".
      #
      # [1]: should be named "English (US)", but oh well 🤷
      "<wait30s>italiano<esc>english<enter>",
      # Select Your Country or Region
      "<wait30s><click 'Select Your Country or Region'><wait5s>united states<leftShiftOn><tab><leftShiftOff><spacebar>",
      # Transfer Your Data to This Mac
      "<wait20s><tab><tab><tab><spacebar><tab><tab><spacebar>",
      # Written and Spoken Languages
      "<wait20s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Accessibility
      "<wait20s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Data & Privacy
      "<wait20s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Create a Mac Account
      "<wait20s><tab><tab><tab><tab><tab><tab>${var.account.description}<tab>${var.account.username}<tab>${var.account.password}<tab>${var.account.password}<tab><tab><spacebar><tab><tab><spacebar>",
      # Enable Voice Over
      "<wait30s><leftAltOn><f5><leftAltOff>",
      # Sign In with Your Apple ID
      "<wait20s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Are you sure you want to skip signing in with an Apple ID?
      "<wait20s><tab><spacebar>",
      # Terms and Conditions
      "<wait20s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # I have read and agree to the macOS Software License Agreement
      "<wait20s><tab><spacebar>",
      # Enable Location Services
      "<wait20s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Are you sure you don't want to use Location Services?
      "<wait20s><tab><spacebar>",
      # Select Your Time Zone
      "<wait20s><tab><tab><tab>UTC<enter><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Analytics
      "<wait20s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Screen Time
      "<wait30s><tab><tab><spacebar>",
      # Siri
      "<wait20s><tab><spacebar><leftShiftOn><tab><leftShiftOff><spacebar>",
      # You Mac is Ready for FileVault
      "<wait20s><leftShiftOn><tab><tab><leftShiftOff><spacebar>",
      # Mac Data Will Not Be Securely Encrypted
      "<wait20s><tab><spacebar>",
      # Choose Your Look
      "<wait20s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Update Mac Automatically
      "<wait20s><tab><tab><spacebar>",
      # Welcome to Mac
      "<wait30s><spacebar>",
      # Disable Voice Over
      "<wait20s><leftAltOn><f5><leftAltOff>",
      # Enable Keyboard navigation
      # This is so that we can navigate the System Settings app using the keyboard
      "<wait20s><leftAltOn><spacebar><leftAltOff>Terminal<wait10s><enter>",
      "<wait10s><wait10s>defaults write NSGlobalDomain AppleKeyboardUIMode -int 3<enter>",
      # Now that the installation is done, open "System Settings"
      # On Tahoe opening System Settings through Spotlight is not very reliable, sometimes opens System information
      "<wait20s>open '/System/Applications/System Settings.app'<enter>",
      # Navigate to "Sharing"
      "<wait20s><leftCtrlOn><f2><leftCtrlOff><right><right><right><down>Sharing<enter>",
      # Navigate to "Screen Sharing" and enable it
      "<wait20s><tab><tab><tab><tab><tab><spacebar>",
      # Navigate to "Remote Login" and enable it
      "<wait20s><tab><tab><tab><tab><tab><tab><tab><tab><tab><tab><tab><tab><spacebar>",
      # Quit System Settings
      "<wait20s><leftAltOn>q<leftAltOff>",
      # Disable Gatekeeper (1/2)
      "<wait20s>sudo spctl --global-disable<enter>",
      "<wait20s>${var.account.password}<enter>",
      "<wait20s><leftAltOn>q<leftAltOff>",
      # Disable Gatekeeper (2/2)
      # On Tahoe opening System Settings through Spotlight is not very reliable, sometimes opens System information
      "<wait20s>open '/System/Applications/System Settings.app'<enter>",
      "<wait20s><leftCtrlOn><f2><leftCtrlOff><right><right><right><down>Privacy & Security<enter>",
      "<wait20s><leftShiftOn><tab><tab><tab><tab><tab><tab><leftShiftOff>",
      "<wait20s><down><wait1s><down><wait1s><enter>",
      "<wait20s>${var.account.password}<enter>",
      "<wait20s><leftShiftOn><tab><leftShiftOff><wait1s><spacebar>",
      # Quit System Settings
      "<wait20s><leftAltOn>q<leftAltOff>",
    ]

    sequoia = [
      # Hello, Hola, Bonjour, etc.
      "<wait60s><spacebar>",
      # Switch language
      "<wait15s>italiano<esc>english<enter>",
      # Select Your Country and Region
      "<wait15s>united states<leftShiftOn><tab><leftShiftOff><spacebar>",
      # Transfer Your Data to This Mac
      "<wait10s><tab><tab><tab><spacebar><tab><tab><spacebar>",
      # Written and Spoken Languages
      "<wait10s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Accessibility
      "<wait10s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Data & Privacy
      "<wait10s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Create Account
      "<wait15s>${var.account.description}<tab>${var.account.username}<tab>${var.account.password}<tab>${var.account.password}<tab><tab><spacebar><tab><tab><spacebar><wait30s>",
      # Enable Voice Over
      "<wait30s><leftAltOn><f5><leftAltOff>",
      # Sign In with Your Apple ID
      "<wait10s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Are you sure you want to skip signing in with an Apple ID?
      "<wait10s><tab><spacebar>",
      # Terms and Conditions
      "<wait10s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # I have read and agree to the macOS Software License Agreement
      "<wait10s><tab><spacebar>",
      # Enable Location Services
      "<wait10s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Are you sure you don't want to use Location Services?
      "<wait10s><tab><spacebar>",
      # Select Your Time Zone
      "<wait10s><tab><tab>UTC<enter><leftShiftOn><tab><tab><leftShiftOff><spacebar>",
      # Analytics
      "<wait10s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Screen Time
      "<wait10s><tab><spacebar>",
      # Siri
      "<wait10s><tab><spacebar><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Choose Your Look
      "<wait10s><leftShiftOn><tab><leftShiftOff><spacebar>",
      # Update Mac Automatically
      "<wait10s><tab><spacebar>",
      # Welcome to Mac
      "<wait10s><spacebar>",
      # Disable Voice Over
      "<wait15s><leftAltOn><f5><leftAltOff>",
      # Enable Keyboard navigation
      "<wait15s><leftAltOn><spacebar><leftAltOff>Terminal<enter>",
      "<wait10s>defaults write NSGlobalDomain AppleKeyboardUIMode -int 3<enter>",
      "<wait10s><leftAltOn>q<leftAltOff>",
      # Now that the installation is done, open "System Settings"
      "<wait10s><leftAltOn><spacebar><leftAltOff>System Settings<enter>",
      # Navigate to "Sharing"
      "<wait10s><leftCtrlOn><f2><leftCtrlOff><right><right><right><down>Sharing<enter>",
      # Navigate to "Screen Sharing" and enable it
      "<wait10s><tab><tab><tab><tab><tab><tab><tab><spacebar>",
      # Navigate to "Remote Login" and enable it
      "<wait10s><tab><tab><tab><tab><tab><tab><tab><tab><tab><tab><tab><tab><spacebar>",
      # Quit System Settings
      "<wait10s><leftAltOn>q<leftAltOff>",
      # Disable Gatekeeper (1/2)
      "<wait10s><leftAltOn><spacebar><leftAltOff>Terminal<enter>",
      "<wait10s>sudo spctl --global-disable<enter>",
      "<wait10s>${var.account.password}<enter>",
      "<wait10s><leftAltOn>q<leftAltOff>",
      # Disable Gatekeeper (2/2)
      "<wait10s><leftAltOn><spacebar><leftAltOff>System Settings<enter>",
      "<wait10s><leftCtrlOn><f2><leftCtrlOff><right><right><right><down>Privacy & Security<enter>",
      "<wait10s><leftShiftOn><tab><leftShiftOff><leftShiftOn><tab><leftShiftOff><leftShiftOn><tab><leftShiftOff><leftShiftOn><tab><leftShiftOff><leftShiftOn><tab><leftShiftOff><leftShiftOn><tab><leftShiftOff><leftShiftOn><tab><leftShiftOff>",
      "<wait10s><down><wait1s><down><wait1s><enter>",
      "<wait10s>${var.account.password}<enter>",
      "<wait10s><leftShiftOn><tab><leftShiftOff><wait1s><spacebar>",
      "<wait10s><leftAltOn>q<leftAltOff>",
      # Allow Automation
      "<wait10s><leftAltOn><spacebar><leftAltOff>Terminal<enter>",
      "<wait10s>automationmodetool enable-automationmode-without-authentication<enter>",
      "<wait10s>${var.account.password}<enter>",
      "<wait10s><leftAltOn>q<leftAltOff>",
    ]
  }
  sources = {
    tahoe   = "https://updates.cdn-apple.com/2025FallFCS/fullrestores/093-37399/E144C918-CF99-4BBC-B1D0-3E739B9A3F2D/UniversalMac_26.2_25C56_Restore.ipsw",
    # sequoia = "https://updates.cdn-apple.com/2025SpringFCS/fullrestores/082-44534/CE6C1054-99A3-4F67-A823-3EE9E6510CDE/UniversalMac_15.5_24F74_Restore.ipsw",
    sequoia = "https://updates.cdn-apple.com/2025SummerFCS/fullrestores/093-10809/CFD6DD38-DAF0-40DA-854F-31AAD1294C6F/UniversalMac_15.6.1_24G90_Restore.ipsw"
  }
}
