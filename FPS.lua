surface.CreateFont("FPSCounterFont", {
    font = "Arial",
    size = 24,
    weight = 800,
    antialias = true,
})


local FrameTime = FrameTime
local math_Round = math.Round
local draw_SimpleText = draw.SimpleText
local Color = Color

hook.Add("HUDPaint", "ShowRealTimeFPS", function()

    local fps = math_Round(1 / FrameTime())
    local col = Color(0, 255, 0)
    if fps < 30 then
        col = Color(255, 0, 0)
    elseif fps < 60 then
        col = Color(255, 255, 0)
    end
    draw_SimpleText("FPS: " .. fps, "FPSCounterFont", ScrW() - 20, 20, col, TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
end)