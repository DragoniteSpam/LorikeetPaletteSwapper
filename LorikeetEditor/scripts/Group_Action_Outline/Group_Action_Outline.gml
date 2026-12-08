function action_outline() {
    var ew = 480;
    var eh = 32;
    
    var palette_length = array_length(obj_demo.demo_palette.data[obj_demo.demo_palette_index]);
    
    if (palette_length == 256) {
        new EmuDialog(ew, 240, "Hey!")
            .AddContent([
                new EmuText(32, eh / 3, ew - 32 - 32, 160, "Automatic outlines are only available if the palette has fewer than 256 colors")
                    .SetAlign(fa_center, fa_middle)
            ])
            .AddDefaultCloseButton()
            .CenterInWindow();
    } else {
        var dialog = new EmuDialog(32 + 32 + ew, 240, "Generate Outline")
            .SetActiveShade(0)
            .CenterInWindow()
            .AddContent([
                new EmuColorPicker(32, EMU_AUTO, ew, eh, "Outline color:", 0xff000000, function() {
                    self.root.outline_color = self.value;
                    self.root.palette_data[self.root.outline_index] = self.value;
                    var palette = obj_demo.demo_palette;
                    for (var i = 0, n = array_length(palette.data); i < n; i++) {
                        palette.data[i][self.root.outline_index] = self.value;
                    }
                    palette.RegeneratePaletteFromData();
                })
                    .SetAlphaUsed(true),
                new EmuCheckbox(32, EMU_AUTO, ew, eh, "Corner outlines?", true, function() {
                    obj_demo.demo_sprite_indexed = self.value ? self.root.index_with_diagonals : self.root.index_without_diagonals;
                })
            ])
            .SetCloseButton(false)
            .AddDefaultConfirmCancelButtons("Done", function() {
                if (self.root.original_indexed_sprite != obj_demo.demo_sprite_indexed) {
                    sprite_delete(self.root.original_indexed_sprite);
                }
                if (self.root.index_with_diagonals != obj_demo.demo_sprite_indexed && sprite_exists(self.root.index_with_diagonals)) {
                    sprite_delete(self.root.index_with_diagonals);
                }
                if (self.root.index_without_diagonals != obj_demo.demo_sprite_indexed && sprite_exists(self.root.index_without_diagonals)) {
                    sprite_delete(self.root.index_without_diagonals);
                }
                self.root.Close();
            }, "Cancel", function() {
                obj_demo.demo_palette.data[obj_demo.demo_palette_index] = self.root.original_data;
                obj_demo.demo_palette.palette_used_size = self.root.original_used_size;
                obj_demo.demo_palette.Refresh();
                if (self.root.original_indexed_sprite != obj_demo.demo_sprite_indexed) {
                    sprite_delete(obj_demo.demo_sprite_indexed);
                    obj_demo.demo_sprite_indexed = self.root.original_indexed_sprite;
                }
                if (self.root.index_with_diagonals != obj_demo.demo_sprite_indexed && sprite_exists(self.root.index_with_diagonals)) {
                    sprite_delete(self.root.index_with_diagonals);
                }
                if (self.root.index_without_diagonals != obj_demo.demo_sprite_indexed && sprite_exists(self.root.index_without_diagonals)) {
                    sprite_delete(self.root.index_without_diagonals);
                }
                self.root.Close();
            });
    
        dialog.outline_color = 0xff000000;
        dialog.outline_index = obj_demo.demo_palette.palette_used_size;
        dialog.palette_data = obj_demo.demo_palette.data[obj_demo.demo_palette_index];
        dialog.original_data = variable_clone(obj_demo.demo_palette.data[obj_demo.demo_palette_index]);
        dialog.original_used_size = obj_demo.demo_palette.palette_used_size;
        dialog.original_indexed_sprite = obj_demo.demo_sprite_indexed;
        
        var old_size = array_length(obj_demo.demo_palette.data[obj_demo.demo_palette_index]);
        obj_demo.demo_palette.AddPaletteColor(dialog.outline_color);
        var new_size = array_length(obj_demo.demo_palette.data[obj_demo.demo_palette_index]);
        
        if (new_size != old_size) {
            var new_demo_sprite = index_extend_colors(obj_demo.demo_sprite_indexed, 0);
            obj_demo.demo_sprite_indexed = new_demo_sprite;
        }
        
        dialog.index_without_diagonals = index_generate_outlines(obj_demo.demo_sprite_indexed, dialog.outline_index / array_length(dialog.palette_data), false);
        dialog.index_with_diagonals = index_generate_outlines(obj_demo.demo_sprite_indexed, dialog.outline_index / array_length(dialog.palette_data), true);
        
        obj_demo.demo_sprite_indexed = dialog.index_with_diagonals;
    }
}