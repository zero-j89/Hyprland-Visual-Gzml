self.run_detached(["hyprctl", "reload"])

            if notify_user:
                if level == 0:
                    self.notify("GZML Blur", "Blur disabled")
                else:
                    self.notify("GZML Blur", f"Blur level {level}")

        except Exception as e:
            print(f"GZML Blur failed: {e}", file=sys.stderr)

    def apply_border_size(self, size: int):
        try:
            self.write_border_config(size)
            self.run_detached(
                [
                    "hyprctl",
                    "eval",
                    f"hl.config({{ general = {{ border_size = {size} }} }})",
                ]
            )
            self.write_int_state(ACTIVE_BORDER_FILE, size)
            self.notify("GZML Borders", f"Border size {size}px")

        except Exception as e:
            self.notify("GZML Borders", f"Failed: {e}")

    def on_refresh_clicked(self, *_):
        self.refresh_all_submenus()
        self.notify("GZML Visual Tools", "Preset menus refreshed")

    def inject_preset(self, item: Gtk.MenuItem, category_folder: Path):
        category_folder.mkdir(parents=True, exist_ok=True)

        dialog = Gtk.FileChooserDialog(
            title="Choose preset file",
            action=Gtk.FileChooserAction.OPEN,
        )

        dialog.add_buttons(
            Gtk.STOCK_CANCEL,
            Gtk.ResponseType.CANCEL,
            Gtk.STOCK_OPEN,
            Gtk.ResponseType.OK,
        )

        file_filter = Gtk.FileFilter()
        file_filter.set_name("Preset files")
        file_filter.add_pattern("*.sh")
        file_filter.add_pattern("*.lua")
        dialog.add_filter(file_filter)

        response = dialog.run()

        if response == Gtk.ResponseType.OK:
            src = Path(dialog.get_filename())
            dst = category_folder / src.name

            try:
                copy2(src, dst)

                if dst.suffix == ".sh":
                    dst.chmod(dst.stat().st_mode | 0o111)

                self.notify("GZML Preset Injector", f"Added {dst.name}")
                self.refresh_all_submenus()

            except Exception as e:
                self.notify("GZML Preset Injector", f"Failed: {e}")

        dialog.destroy()


def main():
    app = GZMLTray()

    try:
        Gtk.main()
    finally:
        app.cleanup_lock()


if __name__ == "__main__":
    main()