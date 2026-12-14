{ pkgs, ... }:
{
  programs.sioyek = {
    enable = true;

    # Upstream bug: with smooth scrolling enabled, two-page mode snaps back to
    # the current pair when a page boundary is crossed. Advance in virtual
    # space there instead of round-tripping through absolute offsets.
    package = pkgs.sioyek.overrideAttrs (old: {
      patches = (old.patches or [ ]) ++ [ ../../pkgs/sioyek/two-page-smooth-scroll.patch ];
    });

    # Written to ~/.config/sioyek/keys_user.config (overrides/extras on top of
    # sioyek's built-in keys). Full command list: pdf_viewer/keys.config upstream.
    bindings = {
      # ── View modes ─────────────────────────────────────────────────────────
      toggle_two_page_mode = "<f4>";          # dual-page (two-up) view
      toggle_smooth_scroll_mode = "<f5>";     # smooth/animated scrolling
      toggle_horizontal_scroll_lock = "<f6>"; # lock horizontal pan (trackpads)

      # ── Vim-style half-page scroll (keeps Space/PageDown defaults) ────────
      screen_down = "d";
      screen_up = "u";
    };

    config = {
      # ── Startup ────────────────────────────────────────────────────────────
      # Smooth scrolling on by default. It reportedly misbehaves in dual-page
      # mode (next page snaps back); press <f5> to disable it there if so.
      startup_commands = [ "toggle_smooth_scroll_mode" ];

      # ── SyncTeX ────────────────────────────────────────────────────────────
      inverse_search_command = "nvim --headless -c \"VimtexInverseSearch %2 '%1'\"";
      should_open_new_pdf_in_existing_window = "1";
      should_load_tutorial_when_no_other_file = "0";

      # ── Rendering ──────────────────────────────────────────────────────────
      # Higher = sharper text at normal zoom levels
      linear_filter_ppm = "3000";

      # ── Scroll & zoom ──────────────────────────────────────────────────────
      smooth_scroll_speed = "3";
      # Scroll multipliers (default 1.0; >1 = faster). Used by move_*,
      # screen_down/up and the mouse wheel.
      vertical_move_amount = "1.5";
      horizontal_move_amount = "1.0";
      move_screen_ratio = "0.5";       # fraction of screen per Space/PageDown
      zoom_inc_factor = "1.15";        # per +/- press

      # ── Page layout ────────────────────────────────────────────────────────
      page_separator_width = "2";
      fit_to_page_width_on_load = "1";

      # ── Ruler / highlights ─────────────────────────────────────────────────
      should_use_ruler_to_highlight = "1";
      ruler_padding = "0.1";
      ruler_x_padding = "0.1";

      # ── Dark mode ──────────────────────────────────────────────────────────
      dark_mode_contrast = "0.8";
      default_dark_mode = "0";

      # ── External search engines (used by 'e' / shift_click) ────────────────
      search_url_0 = "https://scholar.google.com/scholar?q=%s";
      search_url_1 = "https://www.semanticscholar.org/search?q=%s";
      middle_click_search_engine = "0";
      shift_click_search_engine  = "1";
    };
  };
}
