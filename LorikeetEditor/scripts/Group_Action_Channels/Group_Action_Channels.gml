function action_channels_color() {
    var ew = 480;
    var eh = 32;
    var dialog = (new EmuDialog(32 + 32 + 480, 360, "Color Channels")).AddContent([
        new EmuInput(32, EMU_AUTO, ew, eh, "Red:", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.root.stored_r = val;
            self.GetSibling("R BAR").value = val;
            self.root.UpdateColors();
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetNext("G").SetPrevious("B")
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("R"),
        new EmuProgressBar(32, EMU_AUTO, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("R").SetValue(self.value);
            self.root.stored_r = self.value;
            self.root.UpdateColors();
        })
            .SetID("R BAR"),
        new EmuInput(32, EMU_AUTO, ew, eh, "Green:", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.root.stored_g = val;
            self.GetSibling("G BAR").value = val;
            self.root.UpdateColors();
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetNext("B").SetPrevious("R")
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("G"),
        new EmuProgressBar(32, EMU_AUTO, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("G").SetValue(self.value);
            self.root.stored_g = self.value;
            self.root.UpdateColors();
        })
            .SetID("G BAR"),
        new EmuInput(32, EMU_AUTO, ew, eh, "Blue:", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.root.stored_b = val;
            self.GetSibling("B BAR").value = val;
            self.root.UpdateColors();
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetNext("R").SetPrevious("G")
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("B"),
        new EmuProgressBar(32, EMU_AUTO, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("B").SetValue(self.value);
            self.root.stored_b = self.value;
            self.root.UpdateColors();
        })
            .SetID("B BAR"),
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
    dialog.stored_r = 0;
    dialog.stored_g = 0;
    dialog.stored_b = 0;
    
    dialog.UpdateColors = method(dialog, function() {
        array_copy(self.palette_data, 0, self.original_data, 0, array_length(self.original_data));
        operation_update_rgb(self.palette_data, self.stored_r, self.stored_g, self.stored_b);
        obj_demo.demo_palette.Refresh();
    });
}

function action_channels_hsv() {
    var ew = 480;
    var eh = 32;
    var dialog = (new EmuDialog(32 + 32 + 480, 360, "Hue/Saturation/Value")).AddContent([
        new EmuInput(32, EMU_AUTO, ew, eh, "Hue:", "0", "-180...+180", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -180, 180);
            self.root.stored_hue = val;
            self.GetSibling("H BAR").value = val;
            self.root.UpdateColors();
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetNext("SAT").SetPrevious("VAL")
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("HUE"),
        new EmuProgressBar(32, EMU_AUTO, ew, eh, 8, -180, 180, true, 0, function() {
            self.GetSibling("HUE").SetValue(self.value);
            self.root.stored_hue = self.value;
            self.root.UpdateColors();
        })
            .SetID("H BAR"),
        new EmuInput(32, EMU_AUTO, ew, eh, "Saturation:", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.root.stored_sat = val;
            self.GetSibling("S BAR").value = val;
            self.root.UpdateColors();
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetNext("VAL").SetPrevious("HUE")
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("SAT"),
        new EmuProgressBar(32, EMU_AUTO, ew, eh, 8, -255, 255, true, 0, function() {
            var val = clamp(real(self.value), -255, 255);
            self.GetSibling("SAT").SetValue(self.value);
            self.root.stored_sat = self.value;
            self.root.UpdateColors();
            if (string(val) != self.value) self.SetValue(val);
        })
            .SetID("S BAR"),
        new EmuInput(32, EMU_AUTO, ew, eh, "Value:", "0", "-255...+255", 7, E_InputTypes.REAL, function() {
            var val = clamp(real(self.value), -255, 255);
            self.root.stored_val = val;
            self.GetSibling("V BAR").value = val;
            self.root.UpdateColors();
        })
            .SetNext("HUE").SetPrevious("SAT")
            .SetRealNumberBounds(-999999, 9999999)
            .SetID("VAL"),
        new EmuProgressBar(32, EMU_AUTO, ew, eh, 8, -255, 255, true, 0, function() {
            self.GetSibling("VAL").SetValue(self.value);
            self.root.stored_val = self.value;
            self.root.UpdateColors();
        })
            .SetID("V BAR"),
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
    dialog.stored_hue = 0;
    dialog.stored_sat = 0;
    dialog.stored_val = 0;
    
    dialog.UpdateColors = method(dialog, function() {
        array_copy(self.palette_data, 0, self.original_data, 0, array_length(self.original_data));
        operation_update_hsv(self.palette_data, self.stored_hue, self.stored_sat, self.stored_val);
        obj_demo.demo_palette.Refresh();
    });
}