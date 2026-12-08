function action_randomize_rgb() {
    var ew = 256;
    var eh = 32;
    var spacing = 32;
    var c1 = spacing;
    var c2 = c1 + ew + spacing;
    
    var dialog = (new EmuDialog(c1 + ew + spacing + ew + spacing, 416, "Randomize RGB")).AddContent([
        new EmuInput(c1, EMU_AUTO, ew, eh, "Red (min):", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.GetSibling("R MIN BAR").value = val;
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("R MIN"),
        new EmuProgressBar(c2, EMU_INLINE, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("R MIN").SetValue(self.value);
        })
            .SetID("R MIN BAR"),
        new EmuInput(c1, EMU_AUTO, ew, eh, "Red (max):", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.GetSibling("R MAX BAR").value = val;
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("R MAX"),
        new EmuProgressBar(c2, EMU_INLINE, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("R MAX").SetValue(self.value);
        })
            .SetID("R MAX BAR"),
        new EmuInput(c1, EMU_AUTO, ew, eh, "Green (min):", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.GetSibling("G MIN BAR").value = val;
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("G MIN"),
        new EmuProgressBar(c2, EMU_INLINE, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("G MIN").SetValue(self.value);
        })
            .SetID("G MIN BAR"),
        new EmuInput(c1, EMU_AUTO, ew, eh, "Green (max):", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.GetSibling("G MAX BAR").value = val;
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("G MAX"),
        new EmuProgressBar(c2, EMU_INLINE, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("G MAX").SetValue(self.value);
        })
            .SetID("G MAX BAR"),
        new EmuInput(c1, EMU_AUTO, ew, eh, "Blue (min):", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.GetSibling("B MIN BAR").value = val;
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("B MIN"),
        new EmuProgressBar(c2, EMU_INLINE, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("B MIN").SetValue(self.value);
        })
            .SetID("B MIN BAR"),
        new EmuInput(c1, EMU_AUTO, ew, eh, "Blue (max):", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.GetSibling("B MAX BAR").value = val;
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("B MAX"),
        new EmuProgressBar(c2, EMU_INLINE, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("B MAX").SetValue(self.value);
        })
            .SetID("B MAX BAR"),
        new EmuButton(mean(c1, c2), EMU_AUTO, ew, eh, "Apply", function() {
            self.root.UpdateColors();
        })
    ])
    .SetActiveShade(0)
    .AddDefaultConfirmCancelButtons("Done", function() {
        self.root.Close();
    }, "Cancel", function() {
        obj_demo.demo_palette.data[obj_demo.demo_palette_index] = self.root.original_data;
        obj_demo.demo_palette.Refresh();
        self.root.Close();
    });
    
    dialog.palette_data = obj_demo.demo_palette.data[obj_demo.demo_palette_index];
    dialog.original_data = json_parse(json_stringify(obj_demo.demo_palette.data[obj_demo.demo_palette_index]));
    
    dialog.UpdateColors = method(dialog, function() {
        array_copy(self.palette_data, 0, self.original_data, 0, array_length(self.original_data));
        operation_update_rgb_random(
            self.palette_data,
            real(self.GetChild("R MIN").value),
            real(self.GetChild("R MAX").value),
            real(self.GetChild("G MIN").value),
            real(self.GetChild("G MAX").value),
            real(self.GetChild("B MIN").value),
            real(self.GetChild("B MAX").value)
        );
        obj_demo.demo_palette.Refresh();
    });
}

function action_randomize_hsv() {
    var ew = 256;
    var eh = 32;
    var spacing = 32;
    var c1 = spacing;
    var c2 = c1 + ew + spacing;
    
    var dialog = (new EmuDialog(c1 + ew + spacing + ew + spacing, 416, "Randomize HSV")).AddContent([
        new EmuInput(c1, EMU_AUTO, ew, eh, "Hue (min):", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.GetSibling("H MIN BAR").value = val;
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("H MIN"),
        new EmuProgressBar(c2, EMU_INLINE, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("H MIN").SetValue(self.value);
        })
            .SetID("H MIN BAR"),
        new EmuInput(c1, EMU_AUTO, ew, eh, "Hue (max):", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.GetSibling("H MAX BAR").value = val;
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("H MAX"),
        new EmuProgressBar(c2, EMU_INLINE, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("H MAX").SetValue(self.value);
        })
            .SetID("H MAX BAR"),
        new EmuInput(c1, EMU_AUTO, ew, eh, "Saturation (min):", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.GetSibling("S MIN BAR").value = val;
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("S MIN"),
        new EmuProgressBar(c2, EMU_INLINE, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("S MIN").SetValue(self.value);
        })
            .SetID("S MIN BAR"),
        new EmuInput(c1, EMU_AUTO, ew, eh, "Saturation (max):", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.GetSibling("S MAX BAR").value = val;
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("S MAX"),
        new EmuProgressBar(c2, EMU_INLINE, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("S MAX").SetValue(self.value);
        })
            .SetID("S MAX BAR"),
        new EmuInput(c1, EMU_AUTO, ew, eh, "Value (min):", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.GetSibling("V MIN BAR").value = val;
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("V MIN"),
        new EmuProgressBar(c2, EMU_INLINE, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("V MIN").SetValue(self.value);
        })
            .SetID("V MIN BAR"),
        new EmuInput(c1, EMU_AUTO, ew, eh, "Value (max):", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.GetSibling("V MAX BAR").value = val;
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("V MAX"),
        new EmuProgressBar(c2, EMU_INLINE, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("V MAX").SetValue(self.value);
        })
            .SetID("V MAX BAR"),
        new EmuButton(mean(c1, c2), EMU_AUTO, ew, eh, "Apply", function() {
            self.root.UpdateColors();
        })
    ])
    .SetActiveShade(0)
    .AddDefaultConfirmCancelButtons("Done", function() {
        self.root.Close();
    }, "Cancel", function() {
        obj_demo.demo_palette.data[obj_demo.demo_palette_index] = self.root.original_data;
        obj_demo.demo_palette.Refresh();
        self.root.Close();
    });
    
    dialog.palette_data = obj_demo.demo_palette.data[obj_demo.demo_palette_index];
    dialog.original_data = json_parse(json_stringify(obj_demo.demo_palette.data[obj_demo.demo_palette_index]));
    
    dialog.UpdateColors = method(dialog, function() {
        array_copy(self.palette_data, 0, self.original_data, 0, array_length(self.original_data));
        operation_update_hsv_random(
            self.palette_data,
            real(self.GetChild("H MIN").value),
            real(self.GetChild("H MAX").value),
            real(self.GetChild("S MIN").value),
            real(self.GetChild("S MAX").value),
            real(self.GetChild("V MIN").value),
            real(self.GetChild("V MAX").value)
        );
        obj_demo.demo_palette.Refresh();
    });
}