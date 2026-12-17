::mods_hookExactClass("items/item", function (cls) {
    local onDeserialize = cls.onDeserialize;
    cls.onDeserialize = function (_in) {
        onDeserialize(_in);
        if (m.Flags.has("XBE_Description")) ::XBE.describe(this, m.Flags.get("XBE_Description"));
    }
})
