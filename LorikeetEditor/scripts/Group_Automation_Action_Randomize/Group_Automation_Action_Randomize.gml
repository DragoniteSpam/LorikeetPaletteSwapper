function automation_action_color_randomize() {
    var ew = 360;
    var eh = 32;
    var ew_short = 240;
    var c1 = 32;
    var c2 = 32 + ew + 32;
    var c3 = 32 + ew + 32 + ew + 32;
    var c4 = 32 + ew + 32 + ew + 32 + ew + 32;
    
    return [
        (new EmuInput(c1, EMU_BASE, ew_short, eh, "Red (min):", 0, "-255 to +255", 4, E_InputTypes.INT, function() {
            self.data.r_min = real(self.value);
        }))
        .SetRealNumberBounds(-255, 255)
        .SetRefresh(function(data) {
            if (variable_struct_exists(data, "data")) {
                self.data = data.data;
                self.SetValue(self.data.r_min);
            }
        }),
        (new EmuInput(c1, EMU_AUTO, ew_short, eh, "Red (max):", 0, "-255 to +255", 4, E_InputTypes.INT, function() {
            self.data.r_max = real(self.value);
        }))
        .SetRealNumberBounds(-255, 255)
        .SetRefresh(function(data) {
            if (variable_struct_exists(data, "data")) {
                self.data = data.data;
                self.SetValue(self.data.r_max);
            }
        }),
        
        (new EmuInput(c1, EMU_AUTO, ew_short, eh, "Green (min):", 0, "-255 to +255", 4, E_InputTypes.INT, function() {
            self.data.g_min = real(self.value);
        }))
        .SetRealNumberBounds(-255, 255)
        .SetRefresh(function(data) {
            if (variable_struct_exists(data, "data")) {
                self.data = data.data;
                self.SetValue(self.data.g_min);
            }
        }),
        (new EmuInput(c1, EMU_AUTO, ew_short, eh, "Green (max):", 0, "-255 to +255", 4, E_InputTypes.INT, function() {
            self.data.g_max = real(self.value);
        }))
        .SetRealNumberBounds(-255, 255)
        .SetRefresh(function(data) {
            if (variable_struct_exists(data, "data")) {
                self.data = data.data;
                self.SetValue(self.data.g_max);
            }
        }),
        
        (new EmuInput(c1, EMU_AUTO, ew_short, eh, "Blue (min):", 0, "-255 to +255", 4, E_InputTypes.INT, function() {
            self.data.b_min = real(self.value);
        }))
        .SetRealNumberBounds(-255, 255)
        .SetRefresh(function(data) {
            if (variable_struct_exists(data, "data")) {
                self.data = data.data;
                self.SetValue(self.data.b_min);
            }
        }),
        (new EmuInput(c1, EMU_AUTO, ew_short, eh, "Blue (max):", 0, "-255 to +255", 4, E_InputTypes.INT, function() {
            self.data.b_max = real(self.value);
        }))
        .SetRealNumberBounds(-255, 255)
        .SetRefresh(function(data) {
            if (variable_struct_exists(data, "data")) {
                self.data = data.data;
                self.SetValue(self.data.b_max);
            }
        })
    ];
}

function automation_action_hsv_randomize() {
    var ew = 360;
    var eh = 32;
    var ew_short = 240;
    var c1 = 32;
    var c2 = 32 + ew + 32;
    var c3 = 32 + ew + 32 + ew + 32;
    var c4 = 32 + ew + 32 + ew + 32 + ew + 32;
    
    return [
        (new EmuInput(c1, EMU_BASE, ew_short, eh, "Hue (min):", 0, "-255 to +255", 4, E_InputTypes.INT, function() {
            self.data.h_min = real(self.value);
        }))
        .SetRealNumberBounds(-255, 255)
        .SetRefresh(function(data) {
            if (variable_struct_exists(data, "data")) {
                self.data = data.data;
                self.SetValue(self.data.h_min);
            }
        }),
        (new EmuInput(c1, EMU_AUTO, ew_short, eh, "Hue (max):", 0, "-255 to +255", 4, E_InputTypes.INT, function() {
            self.data.h_max = real(self.value);
        }))
        .SetRealNumberBounds(-255, 255)
        .SetRefresh(function(data) {
            if (variable_struct_exists(data, "data")) {
                self.data = data.data;
                self.SetValue(self.data.h_max);
            }
        }),
        
        (new EmuInput(c1, EMU_AUTO, ew_short, eh, "Sat (min):", 0, "-255 to +255", 4, E_InputTypes.INT, function() {
            self.data.s_min = real(self.value);
        }))
        .SetRealNumberBounds(-255, 255)
        .SetRefresh(function(data) {
            if (variable_struct_exists(data, "data")) {
                self.data = data.data;
                self.SetValue(self.data.s_min);
            }
        }),
        (new EmuInput(c1, EMU_AUTO, ew_short, eh, "Sat (max):", 0, "-255 to +255", 4, E_InputTypes.INT, function() {
            self.data.s_max = real(self.value);
        }))
        .SetRealNumberBounds(-255, 255)
        .SetRefresh(function(data) {
            if (variable_struct_exists(data, "data")) {
                self.data = data.data;
                self.SetValue(self.data.s_max);
            }
        }),
        
        (new EmuInput(c1, EMU_AUTO, ew_short, eh, "Val (min):", 0, "-255 to +255", 4, E_InputTypes.INT, function() {
            self.data.v_min = real(self.value);
        }))
        .SetRealNumberBounds(-255, 255)
        .SetRefresh(function(data) {
            if (variable_struct_exists(data, "data")) {
                self.data = data.data;
                self.SetValue(self.data.v_min);
            }
        }),
        (new EmuInput(c1, EMU_AUTO, ew_short, eh, "Val (max):", 0, "-255 to +255", 4, E_InputTypes.INT, function() {
            self.data.v_max = real(self.value);
        }))
        .SetRealNumberBounds(-255, 255)
        .SetRefresh(function(data) {
            if (variable_struct_exists(data, "data")) {
                self.data = data.data;
                self.SetValue(self.data.v_max);
            }
        })
    ];
}