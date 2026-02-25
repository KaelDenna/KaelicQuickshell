pragma Singleton
import QtQuick

QtObject {

    // ==================================================
    // 1. ICON GRID PHYSICS
    // ==================================================

    property int icon_size: 28
    property int icon_margin: 8

    property int left_bar_columns: 4
    property int right_bar_columns: 1

    function barWidth(columns) {
        return (icon_size * columns) + ((columns + 1) * icon_margin)
    }

    property int left_bar_width: barWidth(left_bar_columns)
    property int right_bar_width: barWidth(right_bar_columns)

    property int bar_vertical_padding: 12
    property int bar_spacing_between_modules: 12

    // ==================================================
    // 2. DOUBLE FRAME STANDARD
    // ==================================================

    property int frame_border_thickness: 2

    property int widget_outer_height: 60
    property int widget_outer_width: left_bar_width - (icon_margin * 2)

    property int outer_radius: 12
    property real outer_opacity: 0.65
    property color outer_color: "#1e1e2e"

    property int widget_inner_width:
        widget_outer_width - (frame_border_thickness * 2)

    property int widget_inner_height:
        widget_outer_height - (frame_border_thickness * 2)

    property int inner_radius: 10
    property real inner_opacity: 0.95
    property color inner_color: "#313244"

    // ==================================================
    // 3. GLOBAL TYPOGRAPHY
    // ==================================================

    property string global_font: "JetBrains Mono"
    property color global_text_color: "#cdd6f4"

    // ==================================================
    // 4. CLOCK
    // ==================================================

    property string clock_font: "BigBlueTerm437 Nerd Font"
    property int clock_font_size: 32
    property color clock_color: "#cba6f7"

    // ==================================================
    // 5. WORKSPACES
    // ==================================================

    property string ws_font: "GohuFont 14 Nerd Font Mono"
    property int ws_active_size: 24
    property int ws_inactive_size: 20
    property color ws_active_color: "#89b4fa"
    property color ws_inactive_color: "#585b70"

    // ==================================================
    // 6. VPN
    // ==================================================

    property int vpn_font_size: 14
    property color vpn_active_color: "#a6e3a1"
    property color vpn_inactive_color: "#f38ba8"
    property real vpn_inactive_opacity: 0.5

    // ==================================================
    // 7. AUDIO
    // ==================================================

    property int audio_slider_height: 8
    property color audio_slider_fill: "#89b4fa"
    property color audio_slider_bg: "#585b70"

    // ==================================================
    // 8. SYSTEM RESOURCES
    // ==================================================

    property int resource_font_size: 14
    property color cpu_color: "#fab387"
    property color memory_color: "#94e2d5"
    property color vram_color: "#f9e2af"

    // ==================================================
    // 9. POPUP PLATFORM
    // ==================================================

    property int popup_width: 600
    property int popup_height: 500
    property int popup_radius: 16

    property color popup_bg: "#11111b"
    property real popup_opacity: 0.97

    property int popup_padding: 20
    property int popup_column_spacing: 20

    // ==================================================
    // 10. WALLPAPER THEMES
    // ==================================================

    property string active_theme: "dark_abyss"

    property var themes: ({
        "dark_abyss": {
            wallpaper: "wallpapers/dark_abyss.png",
            outer_color: "#1e1e2e",
            inner_color: "#313244",
            accent: "#cba6f7"
        },
        "light_marble": {
            wallpaper: "wallpapers/light_marble.png",
            outer_color: "#dce0e8",
            inner_color: "#eff1f5",
            accent: "#8839ef"
        }
    })

    property int border_cutout_margin: 40
    property int border_cutout_radius: 22
    property int border_cutout_thickness: 3

    // ==============================
    // BLUR + BORDER SYSTEM
    // ==============================

    property int border_cutout_margin: 40
    property int border_cutout_radius: 28

    property real border_outer_tint_opacity: 0.35
    property color border_outer_tint_color: outer_color

    property int blur_radius: 32

    // BAR BLUR
    property real bar_tint_opacity: 0.45
    property color bar_tint_color: outer_color
  }
