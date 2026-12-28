-- Every word of the lists has a vowel (Y counts): no vowel-less token such
-- as PFFT, BRRR, HTTP or RSVP is ever drawn, shown or accepted (2026-12-28).
local DIR = debug.getinfo(1, "S").source:sub(2):match("(.*[/\\])") or "./"

describe("word lists", function()
    for _, name in ipairs({ "words_en.lua", "words_fr.lua", "accepted_fr.lua" }) do
        it("have no word without a vowel in " .. name, function()
            local bad = {}
            for line in io.lines(DIR .. name) do
                if not line:match("^%s*%-%-") then
                    for w in line:gmatch("%a+") do
                        if #w >= 2 and not w:upper():find("[AEIOUY]") then bad[#bad + 1] = w end
                    end
                end
            end
            assert.are.same({}, bad)
        end)
    end
end)
