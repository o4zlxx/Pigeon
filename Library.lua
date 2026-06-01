-- 1. Kütüphanemizin ana tablosunu (kasasını) oluşturuyoruz
local PigeonLib = {}

-- 2. ANA PENCERE OLUŞTURMA FONKSİYONU
function PigeonLib:CreateWindow(baslikMetni)
    -- Ekran Kartı (Menünün mobilde/PC'de görünebilmesi için şart)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "PigeonHubUI"
    ScreenGui.Parent = game:GetService("CoreGui") -- Resetlendiğinde gitmesin diye CoreGui'ye koyuyoruz
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    -- Arka Plan Penceresi (Menü Kutusu)
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = UDim2.new(0, 350, 0, 250) -- Genişlik 350, Yükseklik 250 piksel
    MainFrame.Position = UDim2.new(0.3, 0, 0.3, 0) -- Ekranın ortalarında başlasın
    MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25) -- Koyu gri havalı bir tema
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true -- Menüyü ekranda sürüklenebilir yapar!
    MainFrame.Parent = ScreenGui

    -- Başlık Çubuğu
    local Title = Instance.new("TextLabel")
    Title.Name = "Title"
    Title.Size = UDim2.new(1, 0, 0, 30)
    Title.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Title.Text = baslikMetni
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextSize = 16
    Title.Font = Enum.Font.SourceSansBold
    Title.Parent = MainFrame

    -- Butonların alt alta düzgün dizilmesi için otomatik listeleyici
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Parent = MainFrame
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Padding = UDim.new(0, 5) -- Butonlar arasında 5 piksel boşluk

    -- Pencerenin içindeki butonları yöneteceğimiz iç tablo
    local WindowFunctions = {}

    -- 3. BUTON EKLEME FONKSİYONU (Pencerenin içine yazılıyor)
    function WindowFunctions:CreateButton(butonMetni, tiklandigindaNeOlacak)
        local Button = Instance.new("TextButton")
        Button.Name = butonMetni .. "Btn"
        Button.Size = UDim2.new(0, 330, 0, 35) -- Genişlik ve yükseklik
        Button.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
        Button.Text = butonMetni
        Button.TextColor3 = Color3.fromRGB(255, 255, 255)
        Button.TextSize = 14
        Button.Font = Enum.Font.SourceSans
        Button.Parent = MainFrame

        -- Kullanıcı butona tıkladığında senin belirlediğin kod çalışır
        Button.MouseButton1Click:Connect(function()
            tiklandigindaNeOlacak()
        end)
    end

    -- Pencere fonksiyonlarını dışarıya aktarıyoruz
    return WindowFunctions
end

-- 4. KÜTÜPHANEYİ DIŞARIYA DÖNDÜRÜYORUZ
return PigeonLib

