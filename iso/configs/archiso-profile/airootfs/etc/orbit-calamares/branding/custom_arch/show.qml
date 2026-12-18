import QtQuick 2.0
import calamares.slideshow 1.0

Presentation {
    id: presentation

    function nextSlide() {
        presentation.goToNextSlide();
    }

    Timer {
        id: advanceTimer
        interval: 7500
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: nextSlide()
    }

    Slide {
        Rectangle {
            anchors.fill: parent
            color: "#282a36"

            Column {
                anchors.centerIn: parent
                width: parent.width * 0.82
                spacing: 16

                Image {
                    source: "logo.png"
                    width: 84
                    height: 84
                    fillMode: Image.PreserveAspectFit
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Text {
                    text: "Welcome to Orbit OS"
                    color: "#bd93f9"
                    font.pixelSize: 26
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Text {
                    text: "A fast, modern Arch Linux desktop built for gaming, creators, and power users — available in COSMIC and Hyprland + Qtile editions."
                    color: "#f8f8f2"
                    font.pixelSize: 14
                    wrapMode: Text.WordWrap
                    horizontalAlignment: Text.AlignHCenter
                    width: parent.width
                }
            }
        }
    }

    Slide {
        Rectangle {
            anchors.fill: parent
            color: "#282a36"

            Column {
                anchors.centerIn: parent
                width: parent.width * 0.82
                spacing: 14

                Text {
                    text: "CachyOS EACv2 Kernel & Auto-NVIDIA"
                    color: "#50fa7b"
                    font.pixelSize: 24
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Text {
                    text: "Ships with the performance-tuned linux-cachyos-eac kernel, Easy Anti-Cheat Linux v2 signing support (sbctl), and automatic NVIDIA open driver setup when an NVIDIA GPU is detected."
                    color: "#f8f8f2"
                    font.pixelSize: 14
                    wrapMode: Text.WordWrap
                    horizontalAlignment: Text.AlignHCenter
                    width: parent.width
                }
            }
        }
    }

    Slide {
        Rectangle {
            anchors.fill: parent
            color: "#282a36"

            Column {
                anchors.centerIn: parent
                width: parent.width * 0.82
                spacing: 14

                Text {
                    text: "Instant Btrfs Snapshot Rollbacks"
                    color: "#ff79c6"
                    font.pixelSize: 24
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Text {
                    text: "When installed on Btrfs, Orbit OS pre-configures Timeshift, timeshift-autosnap, and grub-btrfs — automatically capturing a bootable snapshot before every pacman update."
                    color: "#f8f8f2"
                    font.pixelSize: 14
                    wrapMode: Text.WordWrap
                    horizontalAlignment: Text.AlignHCenter
                    width: parent.width
                }
            }
        }
    }

    Slide {
        Rectangle {
            anchors.fill: parent
            color: "#282a36"

            Column {
                anchors.centerIn: parent
                width: parent.width * 0.82
                spacing: 14

                Text {
                    text: "Ready Out of the Box"
                    color: "#8be9fd"
                    font.pixelSize: 24
                    font.bold: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }

                Text {
                    text: "PipeWire audio, Fish + Starship shell, Neovim, Paru AUR helper, and SDDM Wayland are preconfigured so you can jump straight into your desktop after reboot."
                    color: "#f8f8f2"
                    font.pixelSize: 14
                    wrapMode: Text.WordWrap
                    horizontalAlignment: Text.AlignHCenter
                    width: parent.width
                }
            }
        }
    }
}
