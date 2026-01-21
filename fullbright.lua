-- ประกาศ Service ที่จำเป็นต้องใช้ก่อน (สำคัญมาก ไม่งั้นโค้ดหาไม่เจอ)
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

-- สร้างฟังก์ชันสำหรับปรับแสง
local function brightFunc()
    Lighting.Brightness = 2
    Lighting.ClockTime = 14
    Lighting.FogEnd = 100000
    Lighting.GlobalShadows = false
    Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
end

-- สั่งให้ฟังก์ชันทำงานวนซ้ำทุกเฟรม (Loop)
-- ใช้ตัวแปร brightLoop เก็บไว้ เผื่อต้องการสั่งหยุดทีหลังด้วย :Disconnect()
local brightLoop = RunService.RenderStepped:Connect(brightFunc)
