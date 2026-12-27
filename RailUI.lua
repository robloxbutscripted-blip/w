--[[
    RailUI v0.19.8 - liquid glass bar + main window for Universal Rail Hub (executor build)

    v0.19.8: custom windows (content of the host inside a normal feature window)
      - rail:AddWindow({ Id, Name, Width, Height, Build = function(body, w), Resize = function(body, width, height), Release = function(body) })
      - rail:OpenWindow(id) (again = close), rail:CloseWindow(id), rail:IsWindowOpen(id)
      - works in every tab view; attaches / detaches / locks / collapses / closes like a feature window (no Pin button)
      - FullBleed = true: the content covers the whole window (header floats on top); Header = function(slot, w) fills the
        free header space next to the title
      - list tab views: the main window shrinks far enough that an attached custom window never lands on top of it
      - Release runs before the window is destroyed (close, rebuild after a theme change, unload): move the content out there

    v0.19.6: search in the "Add shortcut" popup
      - a search box under the "ADD SHORTCUTS" heading filters the feature list (same matching as the bar search: name, category, tags)
      - the box is cleared every time the popup opens; "No results" shows when nothing matches

    v0.19.5: setup assistant + mobile keybinds
      - setup assistant pages: soft fade at the top and bottom edge of the scroll list (same as the main window), no hard cut
      - rail.HideKeyRows = true hides every keybind row (feature pages + keybind elements): the hub sets it on mobile

    v0.19.4: category headings in every tab view + fold arrows
      - all three tab views (icons only, icons + names, features only) show the category headings: small text, thin line, arrow on the right
      - tapping a heading (or its arrow) folds / unfolds the category, in every view; the state is shared between the views and saved
      - the gap above a heading is kept; while the search box has text every category is shown open
      - features-only view: the tiles now sit in one grid per category (under their heading)

    v0.19.3: monitor full screen without borders
      - full screen: the image fills the box edge to edge (crop instead of fit: no bars even when the image size is not
        known), the dark band around the content is gone (body background + outline off, 5 px to the glass frame instead of 8)
      - leaving full screen gives back fit mode, background and outline

    v0.19.2: monitor full screen adapts to what is shown
      - with an image the box takes the aspect ratio of the image (no empty bars left / right or top / bottom): the bigger
        side of the box stays, the other one shrinks (top left stays, docking uses the new size). new image / reload
        adapts again. leaving full screen gives the old size back; the saved size is always the normal one
      - the image size comes from the PNG / JPG header of the downloaded file (links); rbxassetid / numbers: tries an
        EditableImage, and when that is not possible the box keeps its size. custom Build content: size stays

    v0.19.1: fix monitor full screen: the monitor keeps its size and spot, only its content fills it (header with title / 6 dots / X
      and the resize grip are hidden, the button stays top right). it is a normal monitor otherwise (docking, hiding near main)

    v0.19.0: monitor full screen, monitors follow their toggle while main is open
      - monitors: below the X there is a full screen button (the YouTube corner brackets). tap it: the content fills the
        monitor, title / 6 dots / X / resize grip disappear, only the button stays (top right). tap it again or press Escape
        to bring the header back. not saved: a monitor always starts normal
      - while the main window is open a monitor whose toggle is on screen in main (list view: that feature's page is open;
        features-only: its tile / feature window) ALWAYS goes beside that toggle, also a monitor that was dragged / placed
        free. when main closes it goes back to where it was (its dock at the bar / its free spot)
      - changed from v0.18.0: a monitor whose tab is NOT open is no longer hidden just because of that. it stays where it
        is, and is only hidden while it is within 60 px of main (or its attached feature window) or overlaps it. it comes
        back when main closes or when main / the monitor are far enough apart again
      - "no room next to main even when it is narrow" still hides the monitor

    v0.18.0: monitors and the main window
      - while the main window is open, a docked monitor only shows when its toggle is really on screen in the main window:
        list views (icons / icons + names): only while that feature's page is open (the sidebar entry does not count), it
        then sits right or left of the main window, level with the toggle. features-only view: only while the tile / the
        feature window of its toggle is on screen. otherwise it is hidden, whether it would fit next to the window or not
        (a monitor that was dragged away / free placed is not touched, "Dock to toggle" brings it back under this rule)
      - the main window adapts to a docked monitor like it does for an attached feature window: it moves sideways so the
        monitor fits next to it (the attached feature window moves with it), gets narrower when that is not enough (down to
        2 columns / 460 px) and when even that is not enough the monitor is hidden. the window gets its width back when
        the monitor goes away. the monitor docks beside main + attached feature window as one block (it used to land on the
        feature window)
      - moving or resizing the main window by hand pauses the adapting until you let go

    v0.17.0: grip menus only show what fits the window, menus stay on the screen, overlapped UI is hidden
      - the 6-dot menu of the BAR now holds only the settings of the bar: window mode (drag), lock feature windows, bar size,
        glass buttons, hover animation. theme / blur / Roblox UI / toggle key stay in the Settings tab
      - the 6-dot menu of a MONITOR holds: window mode (drag), dock to toggle, lock feature windows and, when the monitor
        shows an image, image fit + reload image
      - every popup (bar menu, search, "+", tab popup, monitor menu) picks the direction it opens in by measuring: below,
        above, right or left of its window, whichever keeps the whole menu inside the screen. a menu never crosses a screen edge
      - the menu also checks what it would cover: Rail UI windows (bar, main window, feature windows, other monitors) and
        other UI (Roblox core gui, top bar, the game's own ScreenGuis). a direction that covers nothing wins; if every
        direction covers something, the least covering one is used and the covered elements are hidden while the menu is
        open. they come back when the menu closes / moves away

    v0.16.0: slide to corner + monitor windows
      - new window mode "Slide to corner" (rail:SetDragMode("corner")): like "Slide to side", but the bar glides to the nearest
        screen CORNER when you let go (ghost preview shows the corner). order in every mode list: side / corner / free / locked
      - new window type: MONITOR (rail:AddMonitor). a glass window that shows something instead of controls: an image that is
        fetched from GitHub (PNG / JPG link, cached in RailHub/cache), a map, live values (Build callback)
      - a monitor is bound to a toggle (Feature = id, or Toggle = a toggle element): on = open, off = closed. it docks right next
        to the toggle that controls it (left if there is no room): next to the shortcut on the bar, next to the panel a
        row / tile sits in. when it would cover the bar it moves up or down, whichever side has room
      - header: 6-dot grip (drag it; tap it for the menu), title, X. the menu has the same options as the bar's grip menu, plus
        this monitor's own window mode (side / corner / free / locked), "Dock to toggle", image fit and reload
      - resize with the grip at the bottom right. size, position, mode and fit are saved per monitor
      - once a monitor was dragged it stays where it was dropped (until "Dock to toggle"). "Lock feature windows" locks monitors too

    v0.15.8: main window while a feature window is open, grid columns, scroll fade, search
      - the main window can be resized while a feature window is attached (features-only view). only the main window changes:
        the feature window keeps its width and its height. the narrow width is saved separately (mainNarrowW)
      - a feature window attaches with the main window one column narrower (3 columns instead of 2); it only drops to 2
        columns when the feature window would not fit on the screen otherwise
      - the tile grid is proportional: a tile keeps its size (text and icon do not grow), a wider window shows MORE columns
        (columns = what fits, at least 2). before it was fixed at 4 columns (2 narrow) with tiles that just got bigger
      - scroll frames (main list / page / grid, feature windows, popups) fade out softly at the top and bottom edge instead
        of a hard cut. the fade only shows on an edge that has more content behind it
      - the expanded search (main window narrow) no longer shows the title, footer and view button through it: they fade out
        while it covers them, and the search field is nearly opaque then

    v0.15.7: exact blur fit (parts + DepthOfField)
      - back to the glass parts + DepthOfField blur (PC): Roblox's native UIBlur is still a Studio beta, the client does not
        render it yet. the 0.15.5 / 0.15.6 UIBlur plates are gone
      - the gui -> viewport offset is now measured to the pixel from the mouse (GetMouseLocation minus InputObject.Position
        of the same event, two equal samples in a row); engine measure / GuiService inset stay as fallback until the mouse moved
      - the blur step runs at the very end of the frame (RenderPriority.Last) and once more behind _syncBar: parts see the final
        camera CFrame and the final bar / window geometry. unchanged rectangles are skipped (cached per camera + rect)
      - blurred now: bar, main window, feature windows AND popups (search / plus / tab / position), confirm dialogs, toasts and
        the setup card. every big glass panel registers itself via glassLayer(..., { blur = true })
      - corners: 5 slices per rounded corner (was 3); popup / toast radii follow every UIScale above them
      - Settings -> "Blur diagnose" (or rail:BlurDiag()) prints the whole alignment chain to the console

    v0.15.4: blur alignment
      - the blur parts sat exactly one GUI inset (topbar, ~58) too high: the 3D side (ViewportPointToRay) and the gui
        disagree on the Y origin. the inset is now measured from the engine (WorldToViewportPoint - WorldToScreenPoint,
        fallback GuiService:GetGuiInset) and added every frame. Settings -> "Blur auto-align" switches it off,
        "Blur debug" shows the parts as red plates so you can check the alignment by eye.
      - old Blur offset X/Y values were tuned to hide that error: they are reset once (blurAlignVer 2)
      - iOS defaults to the region blur (DepthOfField is rendered there), other touch devices to full screen

    v0.15.3: blur fix
      - region blur (PC) is ON by default; touch-only devices default to the full screen blur
        (or when the saved graphics level is below 8). a saved choice (Settings -> blur) always wins.
      - blur follows only what is really open: the main window drops out of the blur the moment it starts to close
      - "Blur inset" (Settings): shrinks the blur parts on every side, DepthOfField bleeds past the edge of the parts
      - blur parts + DepthOfField are rebuilt when the camera gets replaced

    local RailUI = loadstring(readfile("RailUI.lua"))()
    local rail = RailUI.new()               -- or RailUI.new({ Title = "Universal Rail Hub", Footer = "V10.1.0" })
    -- setup welcome page: RailUI.new({ WelcomeTitle = "Rail Hub", WelcomeSub = "Rail UI" }) (big text instead of a logo)
    -- Title = script name (main window header), Footer = small text under it (version number); rail:SetTitle() / rail:SetFooter()

    rail:OnHome(function() end)             -- optional; Home always toggles the main window, then runs these
    rail:OnUnload(function() stopAllLoops() end)

    -- EVERY FEATURE IS ITS OWN TAB (page). Category only groups the sidebar of the main window.
    local fly = rail:AddFeature({
        Id = "fly", Name = "Fly", Category = "Movement", Tags = { "flight" }, Description = "Fly around.",
        Type = "toggle",                    -- "toggle" | "button" (default) | "page" (no master control)
        Default = false, Key = Enum.KeyCode.F, Icon = nil,   -- Key: bound keybind, Icon: rbxassetid / function(parent, color)
        Callback = function(state) end,
    })
    fly:AddSlider({ Name = "Speed", Min = 10, Max = 200, Step = 1, Default = 50, Suffix = " st/s", Callback = function(v) end })
    fly:AddDropdown({ Name = "Mode", Options = { "Normal", "Semi" }, Default = "Normal", Multi = false, Callback = function(v) end })
    fly:AddToggle({ Name = "Animations", Default = true, Callback = function(on) end })
    fly:AddKeybind({ Name = "Boost key", Default = Enum.KeyCode.LeftShift, Callback = function() end })
    fly:AddTextbox({ Name = "Label", Default = "", Placeholder = "...", Numeric = false, Callback = function(text) end })
    fly:AddColorPicker({ Name = "Trail", Default = Color3.new(1, 0, 0), Callback = function(c) end })
    fly:AddButton({ Name = "Reset", ButtonText = "RUN", Callback = function() end })
    fly:AddSection("Info"); fly:AddLabel("text"); fly:AddParagraph("Title", "long wrapped text"); fly:AddDivider()

    -- elements return handles: el:Get(), el:Set(v), dropdown:SetOptions({...}), label:SetText("..."), el:SetVisible(bool)
    -- features: f:SetState(bool) f:GetState() f:Trigger() f:Open() f:OpenMain() f:Pin(bool) f:SetKey(key) f:SetIcon(icon)

    -- waypoint example (page-only feature)
    local wp = rail:AddFeature({ Id = "waypoints", Name = "Waypoint TP", Category = "Teleport", Type = "page" })
    local name = wp:AddTextbox({ Name = "Name", Placeholder = "Spawn" })
    local list = wp:AddDropdown({ Name = "Waypoint", Options = {} })
    wp:AddButton({ Name = "Save current position", Callback = function() end })
    wp:AddButton({ Name = "Teleport", Callback = function() end })

    rail:SetFeature("fly", true)            -- programmatic toggle (fires callback, refreshes UI)
    rail:Trigger("fly")                     -- toggle/run, or open the tab for pages
    rail:OpenTab("fly")                     -- compact tab popup under/over the bar
    rail:OpenMain("fly")                    -- main window, optionally on a feature (features-only view: opens its window)
    rail:OpenFeatureWindow("fly")           -- features-only view: feature window next to the main window (click again = close)
    rail:SetWindowsLocked(true)             -- turns dragging off for ALL feature windows (also: lock button in the window header)
    rail:Notify({ Title = "Hi", Content = "text", Type = "info" | "success" | "warn" | "error", Duration = 4 })
    rail:SetVisible(true)                   -- show/hide the whole UI (Settings has a "Toggle UI" keybind, default RightShift)
    rail:SetDragMode("snap")                -- "snap" (side) | "corner" | "free" | "lock"
    rail:SetAnimTime(0.45)                  -- hover grow/shrink of search + shortcuts, 0-1 s
    rail:SetBarScale(1)                     -- size of the bar, 0.7-1.4x (also: Settings tab / grip menu)
    rail:SetTabView(2)                      -- main window tabs: 1 = icons only, 2 = icons + names, 3 = features only (grid, 4 per row)
    rail:SetTheme({ accent = Color3.fromRGB(96, 152, 255), glass = Color3.fromRGB(22, 26, 40), glassTransparency = 0.45 })
    rail:ResetTheme()                       -- (SetTheme rebuilds the UI, colors are baked into the frames)
    rail:SetBlur(0)                         -- world blur behind the main window, 0-24 (a real BlurEffect in the camera)
    rail:OpenSetup()                        -- setup assistant (also: Settings tab -> "Run setup")
    rail:AddMonitor({ Id = "map", Name = "Map", Feature = "esp", Image = "https://raw.githubusercontent.com/.../map.png" })
                                            -- monitor window docked next to the toggle (details: see AddMonitor)

    setup assistant (like the iOS setup): runs on the first start (no save file / setupDone = false), steps:
      Welcome -> Look (accent, glass tint, transparency) -> Effects (glass buttons, blur, hover animation)
      -> Layout (bar size, window mode, main window tabs, toggle key) -> Done. Everything applies live, Skip ends it.
      RailUI.new({ Setup = false }) never shows it, RailUI.new({ Setup = "always" }) shows it on every start

    flags + configs:
      - every element has a flag (Flag = "name", default "<featureId>/<Name>"); rail.Flags[flag] holds the current value
      - rail:SaveConfig(name) / LoadConfig(name) / DeleteConfig(name) / ListConfigs() / SetAutoload(name|nil)
      - call rail:LoadAutoConfig() once your hub registered all features
      - configs hold flags, feature on/off states and feature keybinds (files in RailHub/configs/<name>.json)
      - the built-in "Settings" tab (page) has the config manager, window mode, hover animation, toggle key, unload

    bar:
      - grab the grip (far left) and drag; tap it for the window menu (snap / free / locked + hover animation)
      - snap: ghost preview shows the edge the bar glides to; corner: same, but to the nearest corner;
        free: stays where dropped; lock: not movable
      - compact: search = magnifier (grows on hover/focus/text), shortcuts = icons (name on hover / while open),
        + grows to "Add shortcut"; blue dot = feature is on, blue outline = its tab is open
      - the + is not part of the main window: it fades (more see-through, not darker) while the main window is open
      - while the main window is open the bar slides away and the Roblox UI incl. the top bar is hidden
        (Settings -> "Hide Roblox UI"; Settings -> "Save Roblox GUI list" writes RailHub/guis.txt if something stays visible).
      - background blur (Settings -> "Blur mode", strength = "Background blur"):
        "Full screen (main UI open)" = BlurEffect over everything, only while the main window is open;
        "Behind the UI" = only the area behind the bar / main window / feature windows (glass parts + DepthOfField,
        PC only: the mobile client does not render DepthOfField, touch-only devices start with "Full screen");
        "Off" = no blur at all. rail:SetBlurMode("screen" | "region" | "off")
        feature windows do not count: when only detached feature windows are left the Roblox UI is back
      - shortcuts are pinned features; "+" or the "Pin to bar" row of a page pins/unpins; first run pins the first 3
      - bar size: slider "Bar size" in the Settings tab and in the grip menu (popups keep their size)
      - main window: opens/closes animated (fade + scale, grows out of the bar side); drag the header,
        resize with the grip at the bottom right (size is saved)
      - sliders: only one can be dragged at a time, the list behind it does not scroll while dragging
      - lists keep their scroll position when you change something; the bar shrinks to fit the screen when it gets too wide
      - "Glass buttons" (Settings tab / grip menu): search + "+" use the same glass look as the shortcuts (default on)
      - main window: script name + footer (version) top left, a button that cycles the tab view (icons / icons + names /
        features only), search right next to the close button as wide as the page below
      - features-only view: a tile opens the feature in its own window; the main window gets narrower (2 per row) and the
        window opens next to it (header: name | Pin | lock | collapse | X). The text of an open feature is bold.
        Only one window can be attached to the main window. Once you drag a window it is free: it stays until you close
        it with X, the main window gets wide again and the next click opens a new attached window.
        Windows collapse to their header; the lock button (or Settings -> "Lock feature windows") turns dragging off for all.
        Width = main window width / FW_RATIO (3 = 3:1, 4 = 4:1, min 250 px), height = main window height (or what you set).
        The two bars at the bottom center change the HEIGHT only (the main window keeps its corner grip for width + height).
      - grip menu + Settings tab: interface options and theme (accent color, glass tint, glass transparency, blur)
      - dropdowns / color pickers scroll into view when opened and scroll back when closed
      - position, mode, animation time, bar size, main window size, pins, toggle key, window lock and autoload config are saved

    executor notes:
      - parent: gethui() -> CoreGui -> PlayerGui, protect_gui/syn.protect_gui if present; services via cloneref
      - re-execute safe: previous instance is destroyed (unload callbacks fire) before the new one builds
      - save/config files only if the fs functions exist, all fs calls pcall'd
      - never AutomaticSize on a parent that holds a scale-sized child (glass layer): it blows up to max width
      - UI text is English; more languages go into the STRINGS table (missing keys fall back to English)
      - glass = layered frames (fill, sheen, specular line, rim light, inner border), no asset ids,
        no Lighting effects (real backdrop blur isn't possible with plain frames)
      - main window + feature windows are CanvasGroups (GroupTransparency drives the open/close fade)
]]

local cloneref = cloneref or function(o) return o end

local Players = cloneref(game:GetService("Players"))
local TweenService = cloneref(game:GetService("TweenService"))
local UserInputService = cloneref(game:GetService("UserInputService"))
local HttpService = cloneref(game:GetService("HttpService"))
local TextService = cloneref(game:GetService("TextService"))
local RunService = cloneref(game:GetService("RunService"))
local StarterGui = cloneref(game:GetService("StarterGui"))
local GuiService = cloneref(game:GetService("GuiService"))

local RailUI = {}
RailUI.__index = RailUI
RailUI.Version = "0.19.9"
RailUI.CustomHeader = true -- custom windows support FullBleed / Header
RailUI.CustomMinHeight = true -- custom windows support MinHeight
RailUI.AntiFlicker = 2 -- hub checks this: in-place label updates, no page rebuild per SetText

local MARGIN = 12 -- distance to the screen edge when snapped
local FW_HEAD = 44 -- feature window: header height
local FW_RATIO = 3 -- main window : feature window width (3 = 3:1, 4 = 4:1)
local FW_MIN_W, FW_MAX_W = 250, 320 -- the feature window never gets narrower / wider than this

-- features-only grid, proportional: a tile keeps (about) its size, a wider window shows MORE columns instead of bigger tiles
local GRID_TILE_W, GRID_GAP, GRID_PAD = 124, 8, 42 -- ideal tile width, gap, window width the tiles do not use (12 + 12 + 10 + 8)
local function gridCols(w) -- window width -> columns (at least 2)
	return math.max(math.floor((w - GRID_PAD + GRID_GAP) / (GRID_TILE_W + GRID_GAP) + 0.5), 2)
end
local function gridWidth(cols) -- columns -> window width that fits them exactly
	return cols * GRID_TILE_W + (cols - 1) * GRID_GAP + GRID_PAD
end
local FW_MIN_H = 140
-- blur modes (Settings -> "Blur mode"); the strength is the "Background blur" slider
local BLUR_ORDER = { "screen", "region", "off" }
local BLUR_LABELS = {
	screen = "Full screen (main UI open)",
	region = "Behind the UI",
	off = "Off",
}
local BLUR_DEFAULT_SIZE = 16 -- blur strength on a fresh install (0-24)
local BLUR_DEFAULT_INSET = 4 -- px, see RailUI.BlurInset

local function getEnv()
	local ok, env = pcall(function() return getgenv and getgenv() end)
	return (ok and env) or _G
end

-- the blur that is on by default for this device:
-- iOS + PC -> region blur (DepthOfField is rendered there, PC needs graphics >= 8),
-- other touch-only devices -> full screen BlurEffect (an Android client was reported to skip DepthOfField)
local function autoBlurMode()
	if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
		local okP, plat = pcall(function() return UserInputService:GetPlatform() end)
		if okP and plat == Enum.Platform.IOS then return "region" end
		return "screen"
	end
	local ok, lvl = pcall(function()
		return UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
	end)
	if ok and type(lvl) == "number" and lvl > 0 and lvl < 8 then return "screen" end -- 0 = Automatic
	return "region"
end

--// theme ------------------------------------------------------------------
local Theme = {
	Glass = Color3.fromRGB(1, 1, 1),
	GlassTransparency = 0.25,
	Item = Color3.new(17, 17, 17), -- white tint on glass
	ItemTransparency = 0.93,
	ItemHover = 0.86,
	Inset = Color3.new(0, 0, 0),
	InsetTransparency = 0.55,
	Text = Color3.fromRGB(244, 245, 249),
	SubText = Color3.fromRGB(165, 169, 184),
	Accent = Color3.fromRGB(96, 152, 255),
	Danger = Color3.fromRGB(226, 80, 80),
	Font = Enum.Font.GothamMedium,
	FontBold = Enum.Font.GothamBold,
}
RailUI.Theme = Theme
local DEFAULT_THEME = { Accent = Theme.Accent, Glass = Theme.Glass, GlassTransparency = Theme.GlassTransparency }

--// strings ----------------------------------------------------------------
local STRINGS = {
	en = {
		search = "Search…", noResults = "No results", pinHeader = "ADD SHORTCUTS",
		addShortcut = "Add shortcut", pinned = "Pinned", pin = "Pin", general = "General", run = "RUN",
		posHeader = "WINDOW", animLabel = "Hover animation", modeSnap = "Slide to side", modeCorner = "Slide to corner", modeFree = "Free move",
		modeLock = "Locked", active = "ACTIVE",
		enabled = "Enabled", runFeature = "Run", keybind = "Keybind", pinToBar = "Pin to bar",
		pressKey = "Press a key…", options = "OPTIONS", mainTitle = "Universal Rail Hub",
		searchFeatures = "Search features…", none = "None", barSize = "Bar size", glassButtons = "Glass buttons",
		lockWindows = "Lock feature windows", hideRoblox = "Hide Roblox UI",
		unloadTitle = "Unload Universal Rail Hub?",
		unloadText = "The UI and the script will be unloaded. Active features get switched off.",
		cancel = "Cancel", unload = "Unload", on = "ON", off = "OFF",
		language = "Language", langApply = "Language saved. Hub texts change on the next run.",
		setupLang = "Language", setupLangSub = "Choose your language.",
		setupWelcome = "Welcome", setupWelcomeSub = "Let's make it yours.",
		setupWelcomeText = "Customize colors, layout and behavior in a few quick steps. You can change everything later in Settings.",
		setupLook = "Look", setupLookSub = "Pick your colors.", accent = "Accent color", customAccent = "Custom accent",
		glassTint = "Glass tint", glassTransp = "Glass transparency",
		setupFx = "Effects", setupFxSub = "Glass, blur and motion.", blur = "Background blur",
		setupLayout = "Layout", setupLayoutSub = "Where things go and how they behave.",
		windowMode = "Window mode", mainTabs = "Main window tabs", viewIcons = "Icons only", viewIconsNames = "Icons + names",
		viewFeatures = "Features only", toggleUI = "Toggle UI",
		setupDone = "You're all set", setupDoneSub = "Everything can be changed later in Settings.",
		setupDoneText = "Home opens the main window.\nPress %s to hide or show the UI.\nSettings holds everything you just picked.",
		skip = "Skip", back = "Back", continue_ = "Continue", getStarted = "Get started",
		settings = "Settings", secInterface = "Interface", secTheme = "Theme", secHub = "Hub",
		runSetup = "Run setup", start = "START", resetTheme = "Reset theme", reset = "RESET",
	},
}
-- other languages: add STRINGS.xx = { ... }, missing keys fall back to English
STRINGS.de = {
	search = "Suchen…", noResults = "Keine Ergebnisse", pinHeader = "SHORTCUTS HINZUFÜGEN",
	addShortcut = "Shortcut hinzufügen", pinned = "Angeheftet", pin = "Anheften", general = "Allgemein", run = "START",
	posHeader = "FENSTER", animLabel = "Hover-Animation", modeSnap = "An den Rand gleiten", modeCorner = "In die Ecke gleiten",
	modeFree = "Frei bewegen", modeLock = "Fixiert", active = "AKTIV",
	enabled = "Aktiviert", runFeature = "Ausführen", keybind = "Taste", pinToBar = "An Leiste anheften",
	pressKey = "Taste drücken…", options = "OPTIONEN",
	searchFeatures = "Funktionen suchen…", none = "Keine", barSize = "Leistengröße", glassButtons = "Glas-Buttons",
	lockWindows = "Funktionsfenster sperren", hideRoblox = "Roblox-UI ausblenden",
	unloadTitle = "Universal Rail Hub entladen?",
	unloadText = "Die UI und das Script werden entladen. Aktive Funktionen werden ausgeschaltet.",
	cancel = "Abbrechen", unload = "Entladen", on = "AN", off = "AUS",
	language = "Sprache", langApply = "Sprache gespeichert. Die Hub-Texte ändern sich beim nächsten Start.",
	setupLang = "Sprache", setupLangSub = "Wähle deine Sprache.",
	setupWelcome = "Willkommen", setupWelcomeSub = "Mach es zu deinem.",
	setupWelcomeText = "Passe Farben, Layout und Verhalten in wenigen Schritten an. Alles kannst du später in den Einstellungen ändern.",
	setupLook = "Aussehen", setupLookSub = "Wähle deine Farben.", accent = "Akzentfarbe", customAccent = "Eigener Akzent",
	glassTint = "Glasfarbe", glassTransp = "Glas-Transparenz",
	setupFx = "Effekte", setupFxSub = "Glas, Unschärfe und Bewegung.", blur = "Hintergrund-Unschärfe",
	setupLayout = "Layout", setupLayoutSub = "Wo alles sitzt und wie es sich verhält.",
	windowMode = "Fenstermodus", mainTabs = "Tabs im Hauptfenster", viewIcons = "Nur Symbole", viewIconsNames = "Symbole + Namen",
	viewFeatures = "Nur Funktionen", toggleUI = "UI ein-/ausblenden",
	setupDone = "Alles bereit", setupDoneSub = "Alles lässt sich später in den Einstellungen ändern.",
	setupDoneText = "Home öffnet das Hauptfenster.\nMit %s blendest du die UI aus oder ein.\nDie Einstellungen enthalten alles, was du gerade gewählt hast.",
	skip = "Überspringen", back = "Zurück", continue_ = "Weiter", getStarted = "Los geht's",
	settings = "Einstellungen", secInterface = "Oberfläche", secTheme = "Design", secHub = "Hub",
	runSetup = "Einrichtung starten", start = "START", resetTheme = "Design zurücksetzen", reset = "ZURÜCK",
}
STRINGS.ru = {
	search = "Поиск…", noResults = "Ничего не найдено", pinHeader = "ДОБАВИТЬ ЯРЛЫКИ",
	addShortcut = "Добавить ярлык", pinned = "Закреплено", pin = "Закрепить", general = "Общее", run = "ПУСК",
	posHeader = "ОКНО", animLabel = "Анимация наведения", modeSnap = "К краю экрана", modeCorner = "В угол экрана",
	modeFree = "Свободно", modeLock = "Закреплено", active = "АКТИВНО",
	enabled = "Включено", runFeature = "Запустить", keybind = "Клавиша", pinToBar = "Закрепить на панели",
	pressKey = "Нажмите клавишу…", options = "ПАРАМЕТРЫ",
	searchFeatures = "Поиск функций…", none = "Нет", barSize = "Размер панели", glassButtons = "Стеклянные кнопки",
	lockWindows = "Закрепить окна функций", hideRoblox = "Скрывать интерфейс Roblox",
	unloadTitle = "Выгрузить Universal Rail Hub?",
	unloadText = "Интерфейс и скрипт будут выгружены. Активные функции выключатся.",
	cancel = "Отмена", unload = "Выгрузить", on = "ВКЛ", off = "ВЫКЛ",
	language = "Язык", langApply = "Язык сохранён. Тексты хаба изменятся при следующем запуске.",
	setupLang = "Язык", setupLangSub = "Выберите язык.",
	setupWelcome = "Добро пожаловать", setupWelcomeSub = "Настройте всё под себя.",
	setupWelcomeText = "Настройте цвета, расположение и поведение за пару шагов. Всё можно изменить позже в настройках.",
	setupLook = "Внешний вид", setupLookSub = "Выберите цвета.", accent = "Цвет акцента", customAccent = "Свой акцент",
	glassTint = "Оттенок стекла", glassTransp = "Прозрачность стекла",
	setupFx = "Эффекты", setupFxSub = "Стекло, размытие и движение.", blur = "Размытие фона",
	setupLayout = "Расположение", setupLayoutSub = "Где что находится и как работает.",
	windowMode = "Режим окна", mainTabs = "Вкладки главного окна", viewIcons = "Только значки", viewIconsNames = "Значки + названия",
	viewFeatures = "Только функции", toggleUI = "Показать/скрыть UI",
	setupDone = "Всё готово", setupDoneSub = "Всё можно изменить позже в настройках.",
	setupDoneText = "Home открывает главное окно.\nНажмите %s, чтобы скрыть или показать UI.\nВ настройках есть всё, что вы выбрали.",
	skip = "Пропустить", back = "Назад", continue_ = "Далее", getStarted = "Начать",
	settings = "Настройки", secInterface = "Интерфейс", secTheme = "Тема", secHub = "Хаб",
	runSetup = "Запустить настройку", start = "СТАРТ", resetTheme = "Сбросить тему", reset = "СБРОС",
}
for lang, t in pairs(STRINGS) do
	if lang ~= "en" then setmetatable(t, { __index = STRINGS.en }) end
end

local MODE_KEYS = { snap = "modeSnap", corner = "modeCorner", free = "modeFree", lock = "modeLock" }
local MODE_ORDER = { "snap", "corner", "free", "lock" }
local function isSnap(mode) -- modes that glide to an edge / corner when you let go
	return mode == "snap" or mode == "corner"
end
local function modeLabels(T)
	local out = {}
	for i, k in ipairs(MODE_ORDER) do out[i] = T[MODE_KEYS[k]] end
	return out
end
-- snap: nearest screen edge (that axis goes flush, the other keeps its value); corner: nearest screen corner
local function snapPoint(mode, p, x0, x1, y0, y1)
	local x, y = math.clamp(p.X, x0, x1), math.clamp(p.Y, y0, y1)
	if mode == "corner" then
		return Vector2.new((x - x0 <= x1 - x) and x0 or x1, (y - y0 <= y1 - y) and y0 or y1)
	end
	local dl, dr, dt, db = x - x0, x1 - x, y - y0, y1 - y
	local m = math.min(dl, dr, dt, db)
	if m == dt then
		y = y0
	elseif m == db then
		y = y1
	elseif m == dl then
		x = x0
	else
		x = x1
	end
	return Vector2.new(x, y)
end

--// helpers ----------------------------------------------------------------
local function create(class, props, children)
	local o = Instance.new(class)
	local parent
	for k, v in pairs(props or {}) do
		if k == "Parent" then parent = v else o[k] = v end
	end
	for _, c in ipairs(children or {}) do c.Parent = o end
	if parent then o.Parent = parent end
	return o
end

local function radiusOf(r)
	return typeof(r) == "UDim" and r or UDim.new(0, r or 12)
end

local function corner(r)
	return create("UICorner", { CornerRadius = radiusOf(r) })
end

local function stroke(transparency, thickness, color)
	return create("UIStroke", {
		Color = color or Color3.new(1, 1, 1),
		Transparency = transparency or 0.85,
		Thickness = thickness or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
	})
end

local function tween(obj, props, t)
	TweenService:Create(obj, TweenInfo.new(t or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
end

-- tween with a choosable style / direction; returns the tween so it can be cancelled
local function tweenEx(obj, props, t, style, dir)
	local tw = TweenService:Create(obj,
		TweenInfo.new(t or 0.2, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end

local function textWidth(text, size, font)
	local ok, v = pcall(function()
		return TextService:GetTextSize(text, size, font, Vector2.new(1000, 100)).X
	end)
	if ok and type(v) == "number" then return math.ceil(v) end
	return math.ceil(#text * size * 0.58)
end

local function textHeight(text, size, font, width)
	local ok, v = pcall(function()
		return TextService:GetTextSize(text, size, font, Vector2.new(width, 10000)).Y
	end)
	if ok and type(v) == "number" then return math.ceil(v) end
	return size + 4
end

local function fireCallback(cb, ...)
	if not cb then return end
	local args = table.pack(...)
	task.spawn(function()
		local ok, err = pcall(cb, table.unpack(args, 1, args.n))
		if not ok then warn("[RailUI] callback error: " .. tostring(err)) end
	end)
end

local function matchScore(f, q)
	if q == "" then return 2 end
	local name = f.Name:lower()
	if name:sub(1, #q) == q then return 1 end
	if name:find(q, 1, true) then return 2 end
	local hay = (f.Category or ""):lower()
	for _, tag in ipairs(f.Tags) do hay = hay .. " " .. tostring(tag):lower() end
	if hay:find(q, 1, true) then return 3 end
	return nil
end

-- scroll frames use a manual canvas that follows the list layout: with AutomaticCanvasSize the canvas could be
-- measured while the children were being rebuilt and the scroll position got lost
local function bindCanvas(scroll)
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.None
	local layout = scroll:FindFirstChildOfClass("UIListLayout") or scroll:FindFirstChildOfClass("UIGridLayout")
	local pad = scroll:FindFirstChildOfClass("UIPadding")
	local function fit()
		local extra = pad and (pad.PaddingTop.Offset + pad.PaddingBottom.Offset) or 0
		scroll.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + extra)
	end
	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(fit)
	fit()
end

-- soft fade at the top / bottom edge of a scroll frame instead of a hard cut. a UIGradient on a CanvasGroup masks everything
-- inside it, so the scroll frame moves into a CanvasGroup that is as big as its old parent and sits at its origin: the
-- scroll frame keeps its Position / Size / Visible and nothing else has to change. the fade only shows on an edge that has
-- more content behind it (nothing at rest). returns the CanvasGroup
local FADE_PX = 18
local function fadeScroll(scroll, px)
	px = px or FADE_PX
	local parent = scroll.Parent
	if not parent then return scroll end
	local holder = create("CanvasGroup", {
		Name = "Fade", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Active = false,
		ZIndex = scroll.ZIndex, Visible = scroll.Visible, Parent = parent,
	})
	local grad = create("UIGradient", { Rotation = 90, Parent = holder })
	scroll.Parent = holder
	local function update()
		local H = holder.AbsoluteSize.Y
		if H < 4 or not scroll.Visible then return end
		local top = (scroll.AbsolutePosition.Y - holder.AbsolutePosition.Y) / H
		local bot = top + scroll.AbsoluteSize.Y / H
		local f = px / H
		local pos = scroll.CanvasPosition.Y
		local maxPos = math.max(scroll.CanvasSize.Y.Offset - scroll.AbsoluteWindowSize.Y, 0)
		local tTop = math.clamp(pos / px, 0, 1) -- transparency at the very edge: 0 = no fade, 1 = faded out
		local tBot = math.clamp((maxPos - pos) / px, 0, 1)
		local e = 0.0002 -- keypoints must be strictly ascending
		local y1 = math.clamp(top, e, 1 - 4 * e)
		local y2 = math.clamp(top + f, y1 + e, 1 - 3 * e)
		local y4 = math.clamp(bot, y2 + 2 * e, 1 - e)
		local y3 = math.clamp(bot - f, y2 + e, y4 - e)
		pcall(function()
			grad.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, tTop),
				NumberSequenceKeypoint.new(y1, tTop),
				NumberSequenceKeypoint.new(y2, 0),
				NumberSequenceKeypoint.new(y3, 0),
				NumberSequenceKeypoint.new(y4, tBot),
				NumberSequenceKeypoint.new(1, tBot),
			})
		end)
	end
	for _, prop in ipairs({ "CanvasPosition", "CanvasSize", "AbsoluteSize", "Position", "Size" }) do
		scroll:GetPropertyChangedSignal(prop):Connect(update)
	end
	holder:GetPropertyChangedSignal("AbsoluteSize"):Connect(update)
	scroll:GetPropertyChangedSignal("Visible"):Connect(function()
		holder.Visible = scroll.Visible -- an empty CanvasGroup is not worth rendering
		update()
	end)
	task.defer(update)
	return holder
end

local function holdScroll(scroll)
	return scroll.CanvasPosition
end

local function releaseScroll(scroll, pos)
	scroll.CanvasPosition = pos
end

local function isPress(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch
end

-- hover (background transparency) + press (scale) feedback
local function interactive(btn, base, over, press)
	local scale = create("UIScale", { Scale = 1, Parent = btn })
	btn.MouseEnter:Connect(function()
		if over then tween(btn, { BackgroundTransparency = over }) end
	end)
	btn.MouseLeave:Connect(function()
		if over then tween(btn, { BackgroundTransparency = base }) end
		tween(scale, { Scale = 1 }, 0.12)
	end)
	btn.InputBegan:Connect(function(input)
		if isPress(input) then tween(scale, { Scale = press or 0.96 }, 0.08) end
	end)
	btn.InputEnded:Connect(function(input)
		if isPress(input) then tween(scale, { Scale = 1 }, 0.14) end
	end)
	return scale
end

local function getGuiParent()
	if typeof(gethui) == "function" then
		local ok, r = pcall(gethui)
		if ok and r then return r end
	end
	local ok = pcall(function()
		local f = Instance.new("Folder")
		f.Parent = cloneref(game:GetService("CoreGui"))
		f:Destroy()
	end)
	if ok then return cloneref(game:GetService("CoreGui")) end
	return Players.LocalPlayer:WaitForChild("PlayerGui")
end

local function protect(gui)
	pcall(function()
		if typeof(syn) == "table" and typeof(syn.protect_gui) == "function" then
			syn.protect_gui(gui)
		elseif typeof(protect_gui) == "function" then
			protect_gui(gui)
		end
	end)
end

--// glass ------------------------------------------------------------------
-- rim light: bright top-left, dim middle, medium bottom-right
local function rim(frame, strength)
	local s = strength or 0
	return create("UIStroke", {
		Color = Color3.new(1, 1, 1), Thickness = 1, Transparency = 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = frame,
	}, {
		create("UIGradient", {
			Rotation = 60,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, math.clamp(0.25 + s, 0, 1)),
				NumberSequenceKeypoint.new(0.35, math.clamp(0.85 + s, 0, 1)),
				NumberSequenceKeypoint.new(0.65, math.clamp(0.85 + s, 0, 1)),
				NumberSequenceKeypoint.new(1, math.clamp(0.4 + s, 0, 1)),
			}),
		}),
	})
end

-- full glass stack as the first child of `parent` (parent must NOT own a layout object
-- and must NOT be AutomaticSize).
-- layers: fill (+ bottom shade) / sheen / specular line / inner border / rim light.
-- opts: color, transparency, rim (offset added to the rim transparencies)
-- big glass panels that get a blur behind them (popups, dialogs, toasts, setup card): frame -> corner radius (UDim).
-- weak keys: a destroyed panel drops out on its own
local BLUR_PANELS = setmetatable({}, { __mode = "k" })

local function glassLayer(parent, radius, opts)
	opts = opts or {}
	local r = radiusOf(radius)
	if opts.blur then BLUR_PANELS[parent] = r end
	local inset = r.Scale > 0 and 14 or math.max(r.Offset, 10)
	local noSpec = opts.noSpec or r.Scale >= 0.5 -- circles / full pills: the straight line would stick out of the curve

	local g = create("Frame", {
		Name = "Glass", Size = UDim2.fromScale(1, 1), BackgroundColor3 = opts.color or Theme.Glass,
		BackgroundTransparency = math.clamp(opts.transparency or Theme.GlassTransparency, 0, 1), BorderSizePixel = 0,
		Active = false, ZIndex = 1, Parent = parent,
	}, {
		create("UICorner", { CornerRadius = r }),
		create("UIGradient", {
			Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(150, 158, 185)), Rotation = 90,
		}),
	})

	-- diagonal sheen
	create("Frame", {
		Name = "Sheen", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0, Active = false, ZIndex = 1, Parent = g,
	}, {
		create("UICorner", { CornerRadius = r }),
		create("UIGradient", {
			Rotation = 35,
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.78),
				NumberSequenceKeypoint.new(0.4, 0.95),
				NumberSequenceKeypoint.new(0.6, 0.97),
				NumberSequenceKeypoint.new(1, 0.86),
			}),
		}),
	})

	-- specular line along the top edge
	if not noSpec then
	create("Frame", {
		Name = "Spec", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 1),
		Size = UDim2.new(1, -2 * inset, 0, 1), BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0, BorderSizePixel = 0, Active = false, ZIndex = 2, Parent = g,
	}, {
		create("UIGradient", {
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.5, 0.3),
				NumberSequenceKeypoint.new(1, 1),
			}),
		}),
	})
	end

	-- inner border (gives the edge thickness)
	create("Frame", {
		Name = "Inner", Position = UDim2.fromOffset(1, 1), Size = UDim2.new(1, -2, 1, -2),
		BackgroundTransparency = 1, Active = false, ZIndex = 3, Parent = g,
	}, {
		create("UICorner", { CornerRadius = UDim.new(r.Scale, math.max(r.Offset - 1, 0)) }),
		create("UIStroke", {
			Color = Color3.new(1, 1, 1), Transparency = 0.93, Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}),
	})

	rim(g, opts.rim)
	return g
end

--// icons (pure frames, no asset ids) ----------------------------------------
local function stick(p, w, h, x, y, rot, col)
	return create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x, y),
		Size = UDim2.fromOffset(w, h), Rotation = rot, BackgroundColor3 = col,
		BorderSizePixel = 0, Parent = p,
	}, { corner(1) })
end

local function dot(p, x, y, d, col)
	return create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x, y),
		Size = UDim2.fromOffset(d, d), BackgroundColor3 = col, BorderSizePixel = 0, Parent = p,
	}, { corner(UDim.new(1, 0)) })
end

local Icons = {}
function Icons.Home(p, c)
	stick(p, 10, 2, 6.2, 6.8, -38, c)
	stick(p, 10, 2, 13.8, 6.8, 38, c)
	create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(10, 14.5),
		Size = UDim2.fromOffset(10, 7), BackgroundTransparency = 1, Parent = p,
	}, { stroke(0, 2, c) })
end
function Icons.Search(p, c)
	create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(8.5, 8.5),
		Size = UDim2.fromOffset(11, 11), BackgroundTransparency = 1, Parent = p,
	}, { corner(UDim.new(1, 0)), stroke(0, 2, c) })
	stick(p, 7, 2, 16.4, 16.4, 45, c)
end
function Icons.Plus(p, c)
	stick(p, 14, 2, 10, 10, 0, c)
	stick(p, 2, 14, 10, 10, 0, c)
end
function Icons.Close(p, c)
	stick(p, 18, 2, 10, 10, 45, c)
	stick(p, 18, 2, 10, 10, -45, c)
end
function Icons.Grip(p, c)
	for _, x in ipairs({ 6.5, 13.5 }) do
		for _, y in ipairs({ 4, 10, 16 }) do dot(p, x, y, 3, c) end
	end
end
function Icons.Lock(p, c)
	-- shackle (outline, lower half hidden behind the body) + body
	create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(10, 7.5),
		Size = UDim2.fromOffset(8, 10), BackgroundTransparency = 1, Parent = p,
	}, { corner(4), stroke(0, 2, c) })
	create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(10, 14),
		Size = UDim2.fromOffset(12, 9), BackgroundColor3 = c, BorderSizePixel = 0, Parent = p,
	}, { corner(2) })
end

function Icons.ChevronRight(p, c)
	stick(p, 7, 2, 9.5, 7.5, 45, c)
	stick(p, 7, 2, 9.5, 12.5, -45, c)
end
function Icons.ChevronDown(p, c)
	stick(p, 7, 2, 7, 9, 45, c)
	stick(p, 7, 2, 13, 9, -45, c)
end
function Icons.ChevronUp(p, c)
	stick(p, 7, 2, 7, 11, -45, c)
	stick(p, 7, 2, 13, 11, 45, c)
end

function Icons.ChevronLeft(p, c)
	stick(p, 7, 2, 10.5, 7.5, -45, c)
	stick(p, 7, 2, 10.5, 12.5, 45, c)
end
function Icons.ViewIcons(p, c)
	for _, y in ipairs({ 4.5, 10, 15.5 }) do dot(p, 10, y, 5, c) end
end
function Icons.ViewList(p, c)
	for _, y in ipairs({ 4.5, 10, 15.5 }) do
		dot(p, 4.5, y, 4, c)
		stick(p, 9, 2, 13, y, 0, c)
	end
end
function Icons.ResizeGrip(p, c)
	stick(p, 14, 2, 11, 11, -45, c)
	stick(p, 7, 2, 15, 15, -45, c)
end
-- full screen button of a monitor: corner brackets pointing out (enter) / in (leave), like the video players
function Icons.Fullscreen(p, c)
	for _, sx in ipairs({ 3, 17 }) do
		for _, sy in ipairs({ 3, 17 }) do
			local dx, dy = sx == 3 and 1 or -1, sy == 3 and 1 or -1
			stick(p, 7, 2, sx + 2.5 * dx, sy, 0, c)
			stick(p, 2, 7, sx, sy + 2.5 * dy, 0, c)
		end
	end
end
function Icons.FullscreenExit(p, c)
	for _, sx in ipairs({ 7, 13 }) do
		for _, sy in ipairs({ 7, 13 }) do
			local dx, dy = sx == 7 and -1 or 1, sy == 7 and -1 or 1
			stick(p, 7, 2, sx + 2.5 * dx, sy, 0, c)
			stick(p, 2, 7, sx, sy + 2.5 * dy, 0, c)
		end
	end
end
-- two short bars: height-only grip (bottom center of a feature window)
function Icons.ResizeBar(p, c)
	stick(p, 16, 2, 10, 7.5, 0, c)
	stick(p, 16, 2, 10, 12.5, 0, c)
end

local function iconHolder(parent)
	return create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, Parent = parent,
	})
end

--// tab icons (frames only; custom icons via SetTabIcon) ------------------------
local TabIcons = {}
function TabIcons.Move(p, c)
	for _, x in ipairs({ 6.5, 12.5 }) do
		stick(p, 7, 2, x, 7.5, 45, c)
		stick(p, 7, 2, x, 12.5, -45, c)
	end
end
function TabIcons.Eye(p, c)
	create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(10, 10),
		Size = UDim2.fromOffset(18, 11), BackgroundTransparency = 1, Parent = p,
	}, { corner(UDim.new(1, 0)), stroke(0, 2, c) })
	dot(p, 10, 10, 5, c)
end
function TabIcons.Crosshair(p, c)
	create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(10, 10),
		Size = UDim2.fromOffset(11, 11), BackgroundTransparency = 1, Parent = p,
	}, { corner(UDim.new(1, 0)), stroke(0, 2, c) })
	stick(p, 2, 5, 10, 2.5, 0, c)
	stick(p, 2, 5, 10, 17.5, 0, c)
	stick(p, 5, 2, 2.5, 10, 0, c)
	stick(p, 5, 2, 17.5, 10, 0, c)
end
function TabIcons.Dots(p, c)
	for _, x in ipairs({ 4.5, 10, 15.5 }) do dot(p, x, 10, 3.5, c) end
end
function TabIcons.Grid(p, c)
	for _, x in ipairs({ 5.5, 14.5 }) do
		for _, y in ipairs({ 5.5, 14.5 }) do
			create("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(x, y),
				Size = UDim2.fromOffset(7, 7), BackgroundColor3 = c, BorderSizePixel = 0, Parent = p,
			}, { corner(2) })
		end
	end
end
function TabIcons.Person(p, c)
	dot(p, 10, 6, 7, c)
	create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(10, 15.5),
		Size = UDim2.fromOffset(13, 8), BackgroundColor3 = c, BorderSizePixel = 0, Parent = p,
	}, { corner(4) })
end
function TabIcons.Sliders(p, c)
	for i, y in ipairs({ 5, 10, 15 }) do
		stick(p, 16, 2, 10, y, 0, c)
		dot(p, ({ 6.5, 13.5, 8.5 })[i], y, 5, c)
	end
end

local TAB_ICON_RULES = {
	{ TabIcons.Move, { "move", "speed", "fly", "walk", "run", "teleport", "waypoint", "tp" } },
	{ TabIcons.Eye, { "visual", "esp", "render" } },
	{ TabIcons.Crosshair, { "combat", "aim", "fight", "pvp", "attack", "weapon" } },
	{ TabIcons.Person, { "player", "char", "avatar" } },
	{ TabIcons.Sliders, { "setting", "config", "option", "setup" } },
	{ TabIcons.Dots, { "misc", "other", "extra" } },
	{ TabIcons.Grid, { "general", "main", "home" } },
}

local function letterIcon(name)
	return function(p, c)
		local ch = name:sub(1, 1)
		pcall(function() ch = utf8.char(utf8.codepoint(name, 1)) end)
		create("TextLabel", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = ch:upper(), TextColor3 = c,
			Font = Theme.FontBold, TextSize = 15, Parent = p,
		})
	end
end

local function pickTabIcon(key, name, custom)
	if type(custom) == "function" then return custom end
	if type(custom) == "string" or type(custom) == "number" then
		local id = tostring(custom)
		if id:match("^%d+$") then id = "rbxassetid://" .. id end
		return function(p, c)
			create("ImageLabel", {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(18, 18), BackgroundTransparency = 1, Image = id, ImageColor3 = c, Parent = p,
			})
		end
	end
	local k = tostring(key):lower()
	for _, rule in ipairs(TAB_ICON_RULES) do
		for _, word in ipairs(rule[2]) do
			if k:find(word, 1, true) then return rule[1] end
		end
	end
	return letterIcon(name)
end

--// constructor ------------------------------------------------------------
function RailUI.new(opts)
	opts = opts or {}

	-- re-execute: kill the previous instance first (fires its unload callbacks)
	local env = getEnv()
	local prev = env.__RailUI
	if prev and not prev._destroyed then pcall(function() prev:Destroy() end) end

	local self = setmetatable({}, RailUI)
	self.Language = "en"
	self.Features = {}
	self.FeatureOrder = {}
	self.Pinned = {} -- pinned tab names (Category)
	self.SaveFile = opts.SaveFile or "RailHub/rail_ui.json"
	self.Mode = "snap" -- "snap" | "free" | "lock"
	self.Frac = { x = 1, y = 0 } -- bar position as fraction of the free travel range (default: top right)
	self._conns = {}
	self._homeCbs = {}
	self._unloadCbs = {}
	self._popup = nil
	self._tab = nil
	self._dialog = nil
	self._destroyed = false
	self._sw = {} -- last rendered switch state per feature (for knob animation)
	self._autoPin = true -- first run: auto-pin the first tabs
	self._autoSeen = {}
	self._hasTabs = false
	self._searchFocus = false
	self._barW = 360 -- target width of the bar (driven by the layout)
	self._pos = Vector2.new(0, 0) -- target top-left of the bar, pixels inside the ScreenGui
	self._drag = nil
	self._dragging = false
	self._moveTween = nil
	self._chips = {} -- tab shortcut chips by tab name (persistent, updated in place)
	self._tabIcons = {} -- custom tab icons by tab name
	self._searchHover = false
	self._searchOpenState = nil
	self._plusHover = false
	self._plusOpenState = nil
	self.Flags = {} -- element flag -> current value
	self._flagEls = {} -- flag -> element (config save/load)
	self.FeatureKeys = {} -- feature id -> KeyCode that triggers it
	self._uid = 0
	self._listening = nil
	self._mainOpen = false
	self._mainFeature = nil
	self._mainToken = 0 -- bumps on every open/close of the main window (cancels stale close callbacks)
	self._fws = {} -- feature windows (features-only view), back to front
	self.CustomWindows = {} -- id -> definition (AddWindow)
	self._mons = {} -- monitor windows (AddMonitor); the objects survive a rebuild
	self._monMenu = nil -- monitor whose menu is open
	self._anchors = {} -- toggle surfaces by key ("feat:<id>" or a toggle element): where a monitor docks
	self._lastSurface = {} -- key -> panel (bar / main window / feature window / popup) the toggle was last used in
	self.MonState = {} -- saved monitor state by id (position, size, mode, fit)
	self.WindowsLocked = false -- dragging of all feature windows is off
	self.FWHeight = nil -- chosen feature window height (nil = same as the main window)
	self.HideRobloxUI = false -- hide the Roblox UI (incl. top bar) while the main window is open
	self._rbx = nil -- what we hid (restored when the main window closes)
	self._keepScroll = nil -- scroll positions that survive a rebuild
	self._barHidden = false -- the bar slid away (main window is open)
	-- "screen" (full screen, only while the main UI is open) | "region" (only behind the UI, needs DepthOfField) | "off"
	-- on by default: touch-only devices start with "screen" (DepthOfField is not rendered there), PC with "region".
	-- a choice the user made (saved as blurTouched) overrides this in _load
	self.BlurMode = autoBlurMode()
	self._blurTouched = false
	self._dof = nil -- DepthOfField of the region blur
	self._blurCam = nil -- camera the blur parts / DepthOfField hang in
	self._blurRecs = {} -- frame -> glass parts that blur the area behind it
	self.BlurOffX, self.BlurOffY = 0, 0 -- fine adjustment of the region blur (px)
	self.BlurInset = BLUR_DEFAULT_INSET -- px the blur parts are smaller than the UI on every side (DepthOfField bleeds)
	self.BlurAlign = true -- add the measured GUI inset to the 3D side (see _viewportShift)
	self.BlurDebug = false -- show the blur parts as red plates
	self._toasts = {}
	self.Autoload = nil -- config name for LoadAutoConfig()
	self.ToggleKey = Enum.KeyCode.RightShift -- shows/hides the whole UI
	self._saveQueued = false
	self.BarScale = 1 -- size of the bar (0.7-1.4)
	self.MainSize = nil -- main window size (Vector2), saved
	self.MainNarrowW = nil -- width of the main window while a feature window is attached (the user resized it), saved
	self._sliderActive = false -- only one slider can be dragged at a time
	self._focusEl = nil -- dropdown / color picker that should be scrolled into view after the next render
	self._pagesQueued = false
	self._effScale = nil
	self.GlassButtons = true -- search + "+" use the glass look of the shortcuts
	self.Title = opts.Title ~= nil and tostring(opts.Title) or nil -- script name in the main window header
	self.Footer = opts.Footer ~= nil and tostring(opts.Footer) or ("RailUI v" .. RailUI.Version) -- small text under it
	self.TabView = 2 -- main window tabs: 1 icons only, 2 icons + names, 3 features only (grid)
	self.CatCollapsed = {} -- folded categories in the main window (category name -> true), same in all tab views, saved
	self.WelcomeTitle = opts.WelcomeTitle ~= nil and tostring(opts.WelcomeTitle) or "Rail Hub" -- big text of the setup welcome page
	self.WelcomeSub = opts.WelcomeSub ~= nil and tostring(opts.WelcomeSub) or "Rail UI" -- smaller line under it
	self.BlurSize = BLUR_DEFAULT_SIZE -- blur strength (0-24); 0 = no blur
	self._blur = nil
	self._blurPreviewUntil = 0
	self._noIntro = false
	self._rebuilding = false
	self.SetupDone = false -- the setup assistant ran (or was skipped)
	self._setup = nil
	self.AnimTime = 0.45 -- seconds for the hover grow/shrink (0-1)
	self._introUntil = 0
	self.Languages = opts.Languages -- { { Id = "en", Name = "English" }, ... } -> language page in the setup + Settings dropdown
	self.NoConfigs = opts.NoConfigs == true -- the host (Universal Rail Hub) brings its own config manager
	self.OnLanguage = opts.OnLanguage
	self._setupPending = false

	self:_load()
	if opts.Language and STRINGS[opts.Language] and (opts.ForceLanguage or not self.SetupDone) then self.Language = opts.Language end
	if opts.Mode and MODE_KEYS[opts.Mode] then self.Mode = opts.Mode end
	self:_build()
	env.__RailUI = self
	if opts.Setup == "always" or (opts.Setup ~= false and not self.SetupDone) then
		self._setupPending = true
		task.defer(function()
			if not self._destroyed then self:OpenSetup(1) end
		end)
	end
	return self
end

function RailUI:_t()
	return STRINGS[self.Language] or STRINGS.en
end

-- language names for a dropdown: names, name -> id, name of the current language
function RailUI:_langList()
	local names, byName, cur = {}, {}, nil
	for _, l in ipairs(self.Languages or {}) do
		table.insert(names, l.Name)
		byName[l.Name] = l.Id
		if l.Id == self.Language then cur = l.Name end
	end
	return names, byName, cur
end

-- blocks until the setup assistant was finished or skipped (returns at once when it is not running)
function RailUI:WaitSetup()
	task.wait()
	while self._setupPending and not self._destroyed do task.wait(0.1) end
end

function RailUI:_tabName(key)
	local f = self.Features[key]
	return f and f.Name or tostring(key)
end

--// persistence --------------------------------------------------------------
function RailUI:_load()
	local ok, data = pcall(function()
		if typeof(isfile) == "function" and typeof(readfile) == "function" and isfile(self.SaveFile) then
			return HttpService:JSONDecode(readfile(self.SaveFile))
		end
	end)
	if ok and type(data) == "table" then
		if type(data.pinnedFeatures) == "table" then
			self.Pinned = data.pinnedFeatures
			self._autoPin = false
		end
		if type(data.autoload) == "string" and data.autoload ~= "" then self.Autoload = data.autoload end
		if type(data.toggleKey) == "string" then
			if data.toggleKey == "none" then
				self.ToggleKey = nil
			else
				local okKey, key = pcall(function() return Enum.KeyCode[data.toggleKey] end)
				if okKey and key then self.ToggleKey = key end
			end
		end
		if type(data.language) == "string" and STRINGS[data.language] then self.Language = data.language end
		if type(data.mode) == "string" and MODE_KEYS[data.mode] then self.Mode = data.mode end
		if type(data.anim) == "number" then self.AnimTime = math.clamp(data.anim, 0, 1) end
		if type(data.barScale) == "number" then self.BarScale = math.clamp(data.barScale, 0.7, 1.4) end
		if type(data.glassButtons) == "boolean" then self.GlassButtons = data.glassButtons end
		if type(data.windowsLocked) == "boolean" then self.WindowsLocked = data.windowsLocked end
		if type(data.hideRobloxUI) == "boolean" then self.HideRobloxUI = data.hideRobloxUI end
		if type(data.fwHeight) == "number" and data.fwHeight >= FW_MIN_H then self.FWHeight = data.fwHeight end
		if data.setupDone == true then self.SetupDone = true end
		if type(data.tabView) == "number" and data.tabView >= 1 and data.tabView <= 3 then
			self.TabView = math.floor(data.tabView)
		end
		if type(data.collapsedCats) == "table" then
			for k, v in pairs(data.collapsedCats) do
				if type(k) == "string" and v == true then self.CatCollapsed[k] = true end
			end
		end
		-- blur strength + mode only count when the user chose them (older saves hold a 0 that nobody picked)
		if data.blurTouched == true then
			self._blurTouched = true
			if type(data.blur) == "number" then self.BlurSize = math.clamp(data.blur, 0, 24) end
			if data.blurMode == "screen" or data.blurMode == "region" or data.blurMode == "off" then self.BlurMode = data.blurMode end
		end
		-- offsets from before v0.15.4 were tuned to hide the inset error: only trust ones saved after the fix
		if data.blurAlignVer == 2 then
			if type(data.blurOffX) == "number" then self.BlurOffX = math.clamp(data.blurOffX, -200, 200) end
			if type(data.blurOffY) == "number" then self.BlurOffY = math.clamp(data.blurOffY, -200, 200) end
		end
		if type(data.blurAlign) == "boolean" then self.BlurAlign = data.blurAlign end
		if type(data.blurInset) == "number" then self.BlurInset = math.clamp(data.blurInset, 0, 24) end
		if type(data.theme) == "table" then
			local function col(t)
				if type(t) == "table" and type(t.r) == "number" and type(t.g) == "number" and type(t.b) == "number" then
					return Color3.new(t.r, t.g, t.b)
				end
			end
			Theme.Accent = col(data.theme.accent) or Theme.Accent
			Theme.Glass = col(data.theme.glass) or Theme.Glass
			if type(data.theme.glassT) == "number" then Theme.GlassTransparency = math.clamp(data.theme.glassT, 0, 0.9) end
		end
		if type(data.mainW) == "number" and type(data.mainH) == "number" and data.mainW > 0 and data.mainH > 0 then
			self.MainSize = Vector2.new(data.mainW, data.mainH)
		end
		if type(data.mainNarrowW) == "number" and data.mainNarrowW > 0 then self.MainNarrowW = data.mainNarrowW end
		if type(data.monitors) == "table" then self.MonState = data.monitors end
		if type(data.fx) == "number" and type(data.fy) == "number" then
			self.Frac = { x = math.clamp(data.fx, 0, 1), y = math.clamp(data.fy, 0, 1) }
		end
	end
end

function RailUI:_save()
	pcall(function()
		if typeof(writefile) ~= "function" then return end
		local dir = self.SaveFile:match("^(.*)/[^/]+$")
		if dir and typeof(isfolder) == "function" and not isfolder(dir) then makefolder(dir) end
		writefile(self.SaveFile, HttpService:JSONEncode({
			pinnedFeatures = self.Pinned, language = self.Language, autoload = self.Autoload or "",
			toggleKey = self.ToggleKey and self.ToggleKey.Name or "none",
			barScale = self.BarScale, glassButtons = self.GlassButtons, mainW = self.MainSize and self.MainSize.X or 0,
			mainH = self.MainSize and self.MainSize.Y or 0, mainNarrowW = self.MainNarrowW or 0, windowsLocked = self.WindowsLocked,
			hideRobloxUI = self.HideRobloxUI, fwHeight = self.FWHeight or 0,
			tabView = self.TabView, collapsedCats = self.CatCollapsed, blur = self.BlurSize, blurMode = self.BlurMode, blurTouched = self._blurTouched,
			blurOffX = self.BlurOffX, blurOffY = self.BlurOffY, blurInset = self.BlurInset, blurAlign = self.BlurAlign,
			blurAlignVer = 2, setupDone = self.SetupDone, monitors = self.MonState,
			theme = {
				accent = { r = Theme.Accent.R, g = Theme.Accent.G, b = Theme.Accent.B },
				glass = { r = Theme.Glass.R, g = Theme.Glass.G, b = Theme.Glass.B },
				glassT = Theme.GlassTransparency,
			},
			mode = self.Mode, fx = self.Frac.x, fy = self.Frac.y, anim = self.AnimTime,
		}))
	end)
end

-- debounced save for values that change a lot (sliders)
function RailUI:_saveSoon()
	if self._saveQueued then return end
	self._saveQueued = true
	task.delay(0.6, function()
		self._saveQueued = false
		if not self._destroyed then self:_save() end
	end)
end

--// position / drag ----------------------------------------------------------
function RailUI:_screen()
	local s = self.Gui.AbsoluteSize
	if s.X < 50 or s.Y < 50 then
		local cam = workspace.CurrentCamera
		if cam then s = cam.ViewportSize end
	end
	return s
end

-- allowed top-left range of the bar (x0, x1, y0, y1)
function RailUI:_range()
	local s = self:_screen()
	local k = self:_k()
	local w, h = self._barW * k, 44 * k
	return MARGIN, math.max(s.X - w - MARGIN, MARGIN), MARGIN, math.max(s.Y - h - MARGIN, MARGIN)
end

function RailUI:_posFromFrac()
	local x0, x1, y0, y1 = self:_range()
	return Vector2.new(x0 + (x1 - x0) * self.Frac.x, y0 + (y1 - y0) * self.Frac.y)
end

function RailUI:_fracFromPos(p)
	local x0, x1, y0, y1 = self:_range()
	local fx = x1 > x0 and (p.X - x0) / (x1 - x0) or 1
	local fy = y1 > y0 and (p.Y - y0) / (y1 - y0) or 0
	return math.clamp(fx, 0, 1), math.clamp(fy, 0, 1)
end

-- nearest screen edge (mode "snap") or corner (mode "corner")
function RailUI:_snapTarget(p)
	local x0, x1, y0, y1 = self:_range()
	return snapPoint(self.Mode, p, x0, x1, y0, y1)
end

--// menu placement ----------------------------------------------------------------------------------------------------
-- every popup (bar menus, monitor menu) is placed by measuring: the four directions around its window (below, above,
-- right, left) are tried in order of preference; a direction counts when the whole menu fits on the screen. the first
-- direction that covers no other UI wins. when every direction covers something, the least covering one wins and the
-- covered elements are hidden while the menu is open (restored when it closes or moves to a free spot)
local MENU_EDGE, MENU_GAP = 6, 8

local function rectHit(a, b)
	local w = math.min(a.x + a.w, b.x + b.w) - math.max(a.x, b.x)
	local h = math.min(a.y + a.h, b.y + b.h) - math.max(a.y, b.y)
	if w <= 2 or h <= 2 then return 0 end
	return w * h
end

-- does the element show anything (text, image, background)? fully transparent containers do not count
local function ovVisual(o)
	if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then
		if o.Text ~= "" and o.TextTransparency < 0.95 then return true end
	elseif o:IsA("ImageLabel") or o:IsA("ImageButton") then
		if o.Image ~= "" and o.ImageTransparency < 0.95 then return true end
	elseif o:IsA("ViewportFrame") or o:IsA("VideoFrame") then
		return true
	end
	return o.BackgroundTransparency < 0.95
end

-- visible UI of the game / Roblox (core gui, top bar, PlayerGui) in screen space: the OUTERMOST element that shows
-- something and is not screen sized; its children are not listed separately (hiding the element hides them)
function RailUI:_ovExternal()
	local out = {}
	local sc = self:_screen()
	local limit = sc.X * sc.Y * 0.35
	local inset = Vector2.new(0, 0)
	pcall(function() inset = GuiService:GetGuiInset() end)
	local budget = 9000
	local function walk(parent, off)
		for _, o in ipairs(parent:GetChildren()) do
			budget = budget - 1
			if budget <= 0 then return end
			if o:IsA("GuiObject") then
				if o.Visible and not (o:IsA("CanvasGroup") and o.GroupTransparency > 0.95) then
					local p, s = o.AbsolutePosition, o.AbsoluteSize
					local r = { x = p.X + off.X, y = p.Y + off.Y, w = s.X, h = s.Y }
					local ok = r.w > 0 and r.h > 0 and r.w * r.h <= limit
						and r.x < sc.X and r.y < sc.Y and r.x + r.w > 0 and r.y + r.h > 0 and ovVisual(o)
					if ok then
						r.obj = o
						table.insert(out, r)
					else
						walk(o, off)
					end
				end
			elseif o:IsA("Folder") then
				walk(o, off)
			end
		end
	end
	local function root(g)
		if g == self.Gui or not g:IsA("ScreenGui") or not g.Enabled then return end
		if g.Name == "TouchGui" or tostring(g.Name):find("^RailUI_") then return end
		pcall(walk, g, g.IgnoreGuiInset and Vector2.new(0, 0) or inset)
	end
	pcall(function()
		local coreGui = cloneref(game:GetService("CoreGui"))
		for _, g in ipairs(coreGui:GetChildren()) do root(g) end
	end)
	pcall(function()
		local pg = Players.LocalPlayer and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
		if not pg then return end
		for _, g in ipairs(pg:GetChildren()) do root(g) end
	end)
	for _, r in ipairs(out) do r.ext = true end
	return out
end

-- everything a menu can cover: Rail UI windows, what the menu hid before (still counts), the game's / Roblox's UI
-- exclude: "bar" or a monitor, the window the menu belongs to (never hidden, the menu sits next to it)
function RailUI:_ovElements(exclude)
	local out = {}
	local function addRail(f, owner)
		if f and f.Parent and f.Visible and not (f:IsA("CanvasGroup") and f.GroupTransparency > 0.9) then
			local p, s = f.AbsolutePosition, f.AbsoluteSize
			table.insert(out, { x = p.X, y = p.Y, w = s.X, h = s.Y, obj = f, owner = owner })
		end
	end
	if exclude ~= "bar" then addRail(self.Bar, "bar") end
	if self.Main and self._mainOpen then addRail(self.Main.Frame, "main") end
	for _, w in ipairs(self._fws) do
		if not w.Closing then addRail(w.Frame, w) end
	end
	for _, m in ipairs(self._mons) do
		if m ~= exclude and m.Frame and not m.Closing then addRail(m.Frame, m) end
	end
	for obj, rec in pairs(self._ovHidden or {}) do
		if obj.Parent then
			table.insert(out, { x = rec.x, y = rec.y, w = rec.w, h = rec.h, obj = obj, owner = rec.owner, ext = rec.ext })
		end
	end
	for _, r in ipairs(self:_ovExternal()) do table.insert(out, r) end
	return out
end

-- hides exactly the listed elements; whatever was hidden before and is not listed anymore comes back
function RailUI:_ovSet(list)
	local cur = self._ovHidden
	if not cur then
		cur = {}
		self._ovHidden = cur
	end
	local want = {}
	for _, e in ipairs(list) do want[e.obj] = e end
	for obj, rec in pairs(cur) do
		if not want[obj] then
			cur[obj] = nil
			pcall(function()
				if not obj.Parent then return end
				local o = rec.owner
				if o == "main" and not self._mainOpen then return end
				if type(o) == "table" and (o.Closing or o.Gated) then return end
				obj.Visible = true
			end)
		end
	end
	for obj, e in pairs(want) do
		if not cur[obj] then
			cur[obj] = { x = e.x, y = e.y, w = e.w, h = e.h, owner = e.owner, ext = e.ext }
			pcall(function() obj.Visible = false end)
		end
	end
end

-- the core scripts / game scripts switch their UI back on from time to time: keep the covered elements hidden
function RailUI:_ovTick()
	local cur = self._ovHidden
	if not cur or next(cur) == nil then return end
	for obj, rec in pairs(cur) do
		if rec.ext and obj.Parent and obj.Visible then pcall(function() obj.Visible = false end) end
	end
end

-- candidate spots (top-left, screen px) for a menu of pw x ph next to the window rect a, best direction first.
-- every spot is inside the screen; a direction without room is left out
function RailUI:_menuCands(a, pw, ph)
	local sc = self:_screen()
	local E, G = MENU_EDGE, MENU_GAP
	local maxX, maxY = math.max(sc.X - pw - E, E), math.max(sc.Y - ph - E, E)
	local belowFirst = (a.y + a.h / 2) < sc.Y / 2
	local leftFirst = (a.x + a.w / 2) < sc.X / 2
	local out = {}
	local function add(dir, x, y)
		out[#out + 1] = { dir = dir, x = math.clamp(x, E, maxX), y = math.clamp(y, E, maxY) }
	end
	local function vert(below)
		local y = below and (a.y + a.h + G) or (a.y - G - ph)
		if y < E or y > maxY then return end
		local dir = below and "below" or "above"
		if leftFirst then
			add(dir, a.x, y)
			add(dir, a.x + a.w - pw, y)
		else
			add(dir, a.x + a.w - pw, y)
			add(dir, a.x, y)
		end
	end
	local function side(right)
		local x = right and (a.x + a.w + G) or (a.x - G - pw)
		if x < E or x > maxX then return end
		local dir = right and "right" or "left"
		if belowFirst then
			add(dir, x, a.y)
			add(dir, x, a.y + a.h - ph)
		else
			add(dir, x, a.y + a.h - ph)
			add(dir, x, a.y)
		end
	end
	vert(belowFirst)
	vert(not belowFirst)
	side(leftFirst)
	side(not leftFirst)
	if #out == 0 then -- tiny screen: nothing fits, take the side with more room and clamp
		add("below", a.x, belowFirst and (a.y + a.h + G) or (a.y - G - ph))
	end
	return out
end

-- picks the spot: first free one, else the one that covers the least. result: { x, y, dir, hit = elements to hide }
function RailUI:_menuChoose(a, pw, ph, exclude)
	local els = self:_ovElements(exclude)
	local best
	for _, c in ipairs(self:_menuCands(a, pw, ph)) do
		local rect = { x = c.x, y = c.y, w = pw, h = ph }
		local hit, area = {}, 0
		for _, e in ipairs(els) do
			local ar = rectHit(rect, e)
			if ar > 0 then
				table.insert(hit, e)
				area = area + ar
			end
		end
		c.hit, c.area = hit, area
		if #hit == 0 then return c end
		if not best or area < best.area - 1 then best = c end
	end
	return best
end

-- popups of the bar open where they stay on the screen (see the menu placement block above). without an open popup the
-- host just hangs below / above the bar like before
function RailUI:_applySide()
	if not self.Host or not self._pos then return end
	local s = self:_screen()
	local k = self:_k()
	local popup = self._popup and self.Popups and self.Popups[self._popup]
	if not (popup and popup.Frame.Visible) then
		self._sideKey = nil
		local below = (self._pos.Y + 22 * k) < s.Y / 2
		local left = (self._pos.X + self._barW * k / 2) < s.X / 2
		self.Host.AnchorPoint = Vector2.new(left and 0 or 1, below and 0 or 1)
		self.Host.Position = UDim2.new(left and 0 or 1, 0, below and 1 or 0, below and 8 or -8)
		self.HostLayout.HorizontalAlignment = left and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right
		if not self._monMenu and self._ovHidden then self:_ovSet({}) end
		return
	end
	local pw, ph = 330, popup.Frame.Size.Y.Offset
	local bw, bh = self._barW * k, 44 * k
	local key = string.format("%.0f|%.0f|%.0f|%.2f|%.0f|%.0f|%.0f|%s", self._pos.X, self._pos.Y, bw, k, ph, s.X, s.Y, self._popup)
	if key == self._sideKey then return end
	self._sideKey = key
	self._sideAt = os.clock()
	local c = self:_menuChoose({ x = self._pos.X, y = self._pos.Y, w = bw, h = bh }, pw, ph, "bar")
	-- the host sits inside the scaled bar: offsets are bar-local (screen px / k)
	self.Host.AnchorPoint = Vector2.new(0, 0)
	self.Host.Position = UDim2.fromOffset((c.x - self._pos.X) / k, (c.y - self._pos.Y) / k)
	self.HostLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
	self:_ovSet(c.hit)
end

-- safety net: whatever the maths says, the real popup is pushed back inside the screen
function RailUI:_clampBarPopup()
	local p = self._popup and self.Popups and self.Popups[self._popup]
	if not p or not p.Frame.Visible or math.abs(p.Scale.Scale - 1) > 0.01 then return end
	if os.clock() - (self._sideAt or 0) < 0.08 then return end -- the layout still has the old numbers
	local s = self:_screen()
	local pos, size = p.Frame.AbsolutePosition, p.Frame.AbsoluteSize
	local dx = math.clamp(pos.X, MENU_EDGE, math.max(s.X - size.X - MENU_EDGE, MENU_EDGE)) - pos.X
	local dy = math.clamp(pos.Y, MENU_EDGE, math.max(s.Y - size.Y - MENU_EDGE, MENU_EDGE)) - pos.Y
	if math.abs(dx) > 0.5 or math.abs(dy) > 0.5 then
		local k = self:_k()
		local hp = self.Host.Position
		self.Host.Position = UDim2.new(hp.X.Scale, hp.X.Offset + dx / k, hp.Y.Scale, hp.Y.Offset + dy / k)
	end
end

function RailUI:_menuTick()
	if self._destroyed then return end
	if self._popup then
		self:_applySide() -- cached: only works when bar / size / screen changed
		self:_clampBarPopup()
	end
	self:_ovTick()
end

function RailUI:_moveTo(target, duration, style)
	self._pos = target
	if self._moveTween then
		self._moveTween:Cancel()
		self._moveTween = nil
	end
	local y = target.Y
	if self._barHidden then
		local sc = self:_screen()
		y = (target.Y + 22 * self:_k()) < sc.Y / 2 and -(80 * self:_k()) or (sc.Y + 40)
	end
	local pos = UDim2.fromOffset(math.floor(target.X + 0.5), math.floor(y + 0.5))
	if not duration or duration <= 0 then
		self.Bar.Position = pos
	else
		local tw = TweenService:Create(self.Bar,
			TweenInfo.new(duration, style or Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = pos })
		self._moveTween = tw
		tw:Play()
	end
	self:_applySide()
end

-- the bar slides out of the screen while the main window is open (and comes back when it closes)
function RailUI:_setBarHidden(on)
	on = on == true
	if self._barHidden == on or not self.Bar then return end
	self._barHidden = on
	if on then self:_open(nil) end
	self:_moveTo(self._pos, self._noIntro and 0 or 0.4)
end

function RailUI:_applyPosition(duration)
	if self._destroyed or self._dragging then return end
	self:_moveTo(self:_posFromFrac(), duration)
end

function RailUI:_showGhost(target)
	local g = self.Ghost
	self._ghostToken = (self._ghostToken or 0) + 1
	self._ghostTarget = target
	g.Size = UDim2.fromOffset(self._barW * self:_k(), 44 * self:_k())
	g.Position = UDim2.fromOffset(target.X, target.Y)
	g.Visible = true
	tween(g, { BackgroundTransparency = 0.86 }, 0.18)
	tween(self.GhostStroke, { Transparency = 0.35 }, 0.18)
end

function RailUI:_updateGhost(target)
	if self._ghostTarget == target then return end
	self._ghostTarget = target
	TweenService:Create(self.Ghost, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		{ Position = UDim2.fromOffset(target.X, target.Y) }):Play()
end

function RailUI:_hideGhost()
	local g = self.Ghost
	self._ghostTarget = nil
	tween(g, { BackgroundTransparency = 1 }, 0.18)
	tween(self.GhostStroke, { Transparency = 1 }, 0.18)
	local token = (self._ghostToken or 0) + 1
	self._ghostToken = token
	task.delay(0.22, function()
		if self._ghostToken == token and not self._destroyed then g.Visible = false end
	end)
end

function RailUI:_dragStart()
	self._dragging = true
	if self._moveTween then
		self._moveTween:Cancel()
		self._moveTween = nil
	end
	self:_open(nil)
	if isSnap(self.Mode) then self:_showGhost(self:_snapTarget(self._pos)) end
end

function RailUI:_dragEnd()
	self._dragging = false
	local target = self._pos
	if isSnap(self.Mode) then
		target = self:_snapTarget(self._pos)
		self:_hideGhost()
	end
	local fx, fy = self:_fracFromPos(target)
	self.Frac = { x = fx, y = fy }
	self:_save()
	-- smooth glide from where the finger/mouse let go
	self:_moveTo(self:_posFromFrac(), isSnap(self.Mode) and 0.42 or 0)
end

function RailUI:_bindDrag(handle)
	handle.InputBegan:Connect(function(input)
		if not isPress(input) or self._dialog or self._drag then return end
		local cur = self.Bar.Position
		self._drag = {
			input = input,
			start = Vector2.new(input.Position.X, input.Position.Y),
			origin = Vector2.new(cur.X.Offset, cur.Y.Offset), -- live value, also mid-tween
			moved = false,
		}
	end)

	table.insert(self._conns, UserInputService.InputChanged:Connect(function(input)
		local d = self._drag
		if not d then return end
		if input ~= d.input and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local delta = Vector2.new(input.Position.X, input.Position.Y) - d.start
		if not d.moved then
			if self.Mode == "lock" or delta.Magnitude < 6 then return end
			d.moved = true
			self:_dragStart()
		end
		local x0, x1, y0, y1 = self:_range()
		local p = Vector2.new(math.clamp(d.origin.X + delta.X, x0, x1), math.clamp(d.origin.Y + delta.Y, y0, y1))
		self._pos = p
		self.Bar.Position = UDim2.fromOffset(p.X, p.Y)
		if isSnap(self.Mode) then self:_updateGhost(self:_snapTarget(p)) end
	end))

	table.insert(self._conns, UserInputService.InputEnded:Connect(function(input)
		local d = self._drag
		if not d then return end
		local same = input == d.input
			or (input.UserInputType == Enum.UserInputType.MouseButton1
				and d.input.UserInputType == Enum.UserInputType.MouseButton1)
		if not same then return end
		self._drag = nil
		if d.moved then
			self:_dragEnd()
		elseif self._popup == "pos" then
			self:_open(nil)
		else
			self:_open("pos")
		end
	end))
end

function RailUI:_refreshHandle()
	local h = self.HandleIcon
	if not h then return end
	for _, c in ipairs(h:GetChildren()) do c:Destroy() end
	if self.Mode == "lock" then Icons.Lock(h, Theme.SubText) else Icons.Grip(h, Theme.SubText) end
end

--// build ------------------------------------------------------------------
function RailUI:_iconButton(parent, size, icon, order, radius, baseTransp, bg)
	local btn = create("TextButton", {
		LayoutOrder = order, Size = size, AutoButtonColor = false, Text = "",
		BackgroundColor3 = bg or Color3.new(1, 1, 1), BackgroundTransparency = baseTransp,
		BorderSizePixel = 0, Parent = parent,
	}, { corner(radius) })
	icon(iconHolder(btn), Theme.Text)
	interactive(btn, baseTransp, math.max(baseTransp - 0.12, 0), 0.92)
	return btn
end

local function divider(parent, order)
	return create("Frame", {
		LayoutOrder = order, Size = UDim2.fromOffset(1, 24), BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.82, BorderSizePixel = 0, Parent = parent,
	})
end

function RailUI:_makePopup(parent, order)
	local frame = create("Frame", {
		Name = "Popup", LayoutOrder = order, Size = UDim2.fromOffset(330, 0),
		BackgroundTransparency = 1, Visible = false, Parent = parent,
	})
	glassLayer(frame, 20, { transparency = Theme.GlassTransparency - 0.07, blur = true })
	local scale = create("UIScale", { Scale = 1, Parent = frame })
	local header = create("TextLabel", {
		Position = UDim2.fromOffset(16, 8), Size = UDim2.new(1, -32, 0, 22), BackgroundTransparency = 1,
		Text = "", TextColor3 = Theme.SubText, Font = Theme.FontBold, TextSize = 11,
		TextXAlignment = Enum.TextXAlignment.Left, Visible = false, ZIndex = 2, Parent = frame,
	})
	local scroll = create("ScrollingFrame", {
		Name = "List", Position = UDim2.fromOffset(6, 6), Size = UDim2.new(1, -12, 1, -12),
		BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
		ScrollBarImageColor3 = Color3.new(1, 1, 1), ScrollBarImageTransparency = 0.6,
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 2, Parent = frame,
	})
	local layout = create("UIListLayout", {
		Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder, Parent = scroll,
	})
	bindCanvas(scroll)
	fadeScroll(scroll)
	local popup = { Frame = frame, Scroll = scroll, Header = header, Layout = layout, Scale = scale }
	function popup.Resize()
		local top = (header.Visible and 28 or 0) + (popup.Extra or 0) -- Extra: search box row of the "Add shortcut" popup
		scroll.Position = UDim2.fromOffset(6, 6 + top)
		scroll.Size = UDim2.new(1, -12, 1, -12 - top)
		frame.Size = UDim2.fromOffset(330, math.min(layout.AbsoluteContentSize.Y + 12 + top, 320))
		if popup.OnResize then popup.OnResize() end -- the menu is placed again for its new height
	end
	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(popup.Resize)
	return popup
end

function RailUI:_build()
	local gui = create("ScreenGui", {
		Name = "RailUI_" .. HttpService:GenerateGUID(false):sub(1, 8),
		ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 999,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	})
	-- keep device cutouts/rounded corners safe, ignore the topbar inset
	pcall(function() gui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets end)
	protect(gui)
	gui.Parent = getGuiParent()
	self.Gui = gui

	-- outside tap closes popups
	self.Backdrop = create("TextButton", {
		Name = "Backdrop", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "",
		AutoButtonColor = false, Visible = false, ZIndex = 1, Parent = gui,
	})
	self.Backdrop.Activated:Connect(function() self:_open(nil) end)

	-- snap preview (ghost of the spot the bar will glide to)
	self.Ghost = create("Frame", {
		Name = "SnapPreview", Size = UDim2.fromOffset(self._barW, 44), BackgroundColor3 = Theme.Accent,
		BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 1, Parent = gui,
	}, {
		corner(UDim.new(0.5, 0)),
		create("UIStroke", {
			Color = Theme.Accent, Thickness = 2, Transparency = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}),
	})
	self.GhostStroke = self.Ghost:FindFirstChildOfClass("UIStroke")

	-- notifications live here (bottom center)
	self.ToastHost = create("Frame", {
		Name = "Toasts", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Active = false, ZIndex = 60,
		Parent = gui,
	})

	-- bar: fixed-size container > glass layer + content. NO AutomaticSize here: a scale-sized child
	-- (the glass layer) inside an AutomaticSize parent blows it up to the max width.
	-- width comes from the layout's AbsoluteContentSize instead.
	local startPos = self:_posFromFrac()
	local startY = startPos.Y
	if not self._noIntro then startY = self.Frac.y > 0.5 and (self:_screen().Y + 30) or -70 end
	local bar = create("Frame", {
		Name = "Bar", Size = UDim2.fromOffset(self._barW, 44), Position = UDim2.fromOffset(startPos.X, startY),
		BackgroundTransparency = 1, ZIndex = 2, Parent = gui,
	})
	glassLayer(bar, 22)
	self.BarScaleObj = create("UIScale", { Name = "BarScale", Scale = self.BarScale, Parent = bar })
	local content = create("Frame", {
		Name = "Content", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 2, Parent = bar,
	}, {
		create("UIPadding", { PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5) }),
	})
	local barLayout = create("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6),
		SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center,
		Parent = content,
	})
	self.Bar = bar
	self.Root = bar
	self.BarContent = content

	-- the bar width is computed from the item sizes every frame (see _syncBar) instead of tweening towards the
	-- layout's AbsoluteContentSize: a lagging bar left the close button hanging outside the box while hovering
	self._introUntil = self._noIntro and 0 or (os.clock() + 0.7)
	table.insert(self._conns, RunService.RenderStepped:Connect(function()
		self:_syncBar()
		self:_monTick() -- monitors follow their toggle (the bar geometry of this frame is final)
		self:_menuTick() -- popups: keep them on the screen, keep hidden UI hidden
		self:_blurTick() -- behind _syncBar + _monTick: bar and monitor geometry of this frame are final
	end))
	-- the glass parts of the region blur: once more at the very end of the frame (after the camera script, camera shake, tweens...),
	-- so they always see the final camera CFrame and the final UI. unchanged rectangles cost nothing (see _blurFrame)
	self._blurBind = "RailBlur_" .. HttpService:GenerateGUID(false):sub(1, 8)
	pcall(function()
		RunService:BindToRenderStep(self._blurBind, Enum.RenderPriority.Last.Value, function()
			self:_blurTick()
		end)
	end)
	-- measures the exact gui -> viewport offset (see _calSample)
	table.insert(self._conns, UserInputService.InputChanged:Connect(function(input) self:_calSample(input) end))

	-- popups live in a host that hangs off the bar (below or above, see _applySide)
	local host = create("Frame", {
		Name = "Popups", Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundTransparency = 1, ZIndex = 3, Parent = bar,
	})
	self.Host = host
	self.HostLayout = create("UIListLayout", {
		Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder,
		HorizontalAlignment = Enum.HorizontalAlignment.Right, Parent = host,
	})
	-- popups keep their size when the bar is scaled
	self.HostScale = create("UIScale", { Scale = 1 / self.BarScale, Parent = host })

	-- drag handle (grip) - tap opens the position menu
	local handle = create("TextButton", {
		Name = "Handle", LayoutOrder = 0, Size = UDim2.fromOffset(22, 36), AutoButtonColor = false, Text = "",
		BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Parent = content,
	}, { corner(11) })
	self.HandleIcon = iconHolder(handle)
	interactive(handle, 1, 0.88, 0.94)
	self:_refreshHandle()
	self:_bindDrag(handle)

	-- home
	local home = self:_iconButton(content, UDim2.fromOffset(36, 36), Icons.Home, 1, UDim.new(1, 0), 1)
	home.Activated:Connect(function()
		self:_open(nil)
		self:ToggleMain()
		for _, cb in ipairs(self._homeCbs) do task.spawn(pcall, cb, self) end
	end)

	divider(content, 2)

	-- search: just the magnifier until hovered / focused / has text / popup open (see _applySearchWidth)
	local searchFrame = create("Frame", {
		LayoutOrder = 3, Size = UDim2.fromOffset(32, 32), BackgroundColor3 = Theme.Inset,
		BackgroundTransparency = Theme.InsetTransparency, BorderSizePixel = 0, Parent = content,
	}, { corner(16), stroke(0.9) })
	self.SearchFrame = searchFrame
	local sIcon = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 16, 0.5, 0),
		Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, ZIndex = 3, Parent = searchFrame,
	})
	Icons.Search(sIcon, Theme.Text)
	-- the box covers the whole frame (also collapsed), so tapping the magnifier focuses it
	local box = create("TextBox", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 4, ClipsDescendants = true,
		Text = "", PlaceholderText = "", PlaceholderColor3 = Color3.fromRGB(205, 209, 224),
		TextColor3 = Theme.Text, Font = Theme.Font, TextSize = 14, ClearTextOnFocus = false,
		TextXAlignment = Enum.TextXAlignment.Left, Parent = searchFrame,
	}, {
		create("UIPadding", { PaddingLeft = UDim.new(0, 34), PaddingRight = UDim.new(0, 8) }),
	})
	self.SearchBox = box
	box.MouseEnter:Connect(function()
		self._searchHover = true
		self:_applySearchWidth()
	end)
	box.MouseLeave:Connect(function()
		self._searchHover = false
		self:_applySearchWidth()
	end)
	box.Focused:Connect(function()
		self._searchFocus = true
		self:_applySearchWidth()
		if self._popup ~= "search" then self:_open("search") end
	end)
	box.FocusLost:Connect(function()
		self._searchFocus = false
		self:_applySearchWidth()
	end)
	box:GetPropertyChangedSignal("Text"):Connect(function()
		if self._popup == "search" then self:_refreshSearch() else self:_open("search") end
		self:_applySearchWidth()
	end)

	-- tab shortcuts (pinned categories), right next to the search
	self.TabsFrame = create("Frame", {
		Name = "Tabs", LayoutOrder = 4, Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1, Visible = false, Parent = content,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4),
			SortOrder = Enum.SortOrder.LayoutOrder, VerticalAlignment = Enum.VerticalAlignment.Center,
		}),
	})

	-- plus: grows to "+ Add shortcut" on hover / while its menu is open (see _applyPlus)
	local plus = create("TextButton", {
		Name = "Add", LayoutOrder = 5, Size = UDim2.fromOffset(32, 32), AutoButtonColor = false, Text = "",
		BackgroundColor3 = Theme.Item, BackgroundTransparency = 0.9, BorderSizePixel = 0, Parent = content,
	}, { corner(UDim.new(1, 0)), stroke(0.86) })
	local plusIcon = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(16, 16), Size = UDim2.fromOffset(20, 20),
		BackgroundTransparency = 1, ZIndex = 3, Parent = plus,
	})
	Icons.Plus(plusIcon, Theme.Text)
	self.PlusBtn = plus
	self.PlusLabel = create("TextLabel", {
		Position = UDim2.fromOffset(32, 0), Size = UDim2.fromOffset(60, 32), BackgroundTransparency = 1,
		Text = "", TextColor3 = Theme.Text, Font = Theme.Font, TextSize = 13, TextTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3, Parent = plus,
	})
	plus.MouseEnter:Connect(function()
		self._plusHover = true
		self:_applyPlus()
		if not self.GlassButtons then tween(plus, { BackgroundTransparency = 0.78 }, 0.15) end
	end)
	plus.MouseLeave:Connect(function()
		self._plusHover = false
		self:_applyPlus()
		tween(plus, { BackgroundTransparency = self.GlassButtons and 1 or 0.9 }, 0.15)
	end)
	interactive(plus, nil, nil, 0.94)
	plus.Activated:Connect(function()
		if self._popup == "plus" then self:_open(nil) else self:_open("plus") end
	end)

	divider(content, 6)

	-- close
	local close = self:_iconButton(content, UDim2.fromOffset(36, 36), Icons.Close, 7, UDim.new(1, 0), 1)
	close.Activated:Connect(function() self:RequestUnload() end)

	self.Popups = {
		search = self:_makePopup(host, 2),
		plus = self:_makePopup(host, 3),
		tab = self:_makePopup(host, 4),
		pos = self:_makePopup(host, 5),
	}
	for _, p in pairs(self.Popups) do p.OnResize = function() self:_applySide() end end

	-- search inside the "Add shortcut" popup (under the heading, above the list)
	do
		local pp = self.Popups.plus
		pp.Extra = 32
		local sf = create("Frame", {
			Name = "PlusSearch", Position = UDim2.fromOffset(10, 34), Size = UDim2.new(1, -20, 0, 28),
			BackgroundColor3 = Theme.Inset, BackgroundTransparency = Theme.InsetTransparency, BorderSizePixel = 0,
			ZIndex = 3, Parent = pp.Frame,
		}, { corner(14), stroke(0.9) })
		local ic = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 16, 0.5, 0), Size = UDim2.fromOffset(20, 20),
			BackgroundTransparency = 1, ZIndex = 4, Parent = sf,
		}, { create("UIScale", { Scale = 0.8 }) })
		Icons.Search(ic, Theme.SubText)
		local pbox = create("TextBox", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 4, ClipsDescendants = true,
			Text = "", PlaceholderText = self:_t().search, PlaceholderColor3 = Color3.fromRGB(205, 209, 224),
			TextColor3 = Theme.Text, Font = Theme.Font, TextSize = 14, ClearTextOnFocus = false,
			TextXAlignment = Enum.TextXAlignment.Left, Parent = sf,
		}, { create("UIPadding", { PaddingLeft = UDim.new(0, 32), PaddingRight = UDim.new(0, 8) }) })
		self.PlusSearchBox = pbox
		self._plusQuery = ""
		pbox:GetPropertyChangedSignal("Text"):Connect(function()
			self._plusQuery = (pbox.Text:lower():gsub("^%s+", ""):gsub("%s+$", ""))
			if self._popup == "plus" then self:_refreshPlus() end
		end)
	end

	-- keys: rebinding (listening), escape closes dialog / popup / main window, then keybinds fire
	table.insert(self._conns, UserInputService.InputBegan:Connect(function(input, gp)
		if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
		local l = self._listening
		if l then
			self._listening = nil
			local key = input.KeyCode
			if key ~= Enum.KeyCode.Escape then
				if key == Enum.KeyCode.Backspace or key == Enum.KeyCode.Delete then
					l.set(nil)
				else
					l.set(key)
				end
			end
			self:_refreshPages()
			return
		end
		if gp then return end
		if input.KeyCode == Enum.KeyCode.Escape then
			if self._dialog then
				self:_closeDialog()
			elseif self:_monExitFull() then
				-- a monitor was in full screen: Escape leaves it
			elseif self._monMenu then
				self:_monMenuClose()
			elseif self._popup then
				self:_open(nil)
			elseif self._mainOpen then
				self:CloseMain()
			end
			return
		end
		self:_fireBinds(input.KeyCode)
	end))

	-- screen size changes (rotation, resize): keep the saved spot
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		self:_applyPosition(0)
		self:_placeAttached()
		for _, w in ipairs(self._fws) do w.Fit(false) end
	end)

	self._pos = startPos
	self:_applySide()
	self:_styleButtons()
	self:_makeSettings()
	self:_refreshAll()
end

-- plain property tween; duration <= 0 sets the properties directly
function RailUI:_anim(obj, props, t)
	if not t or t <= 0 then
		for k, v in pairs(props) do obj[k] = v end
		return
	end
	TweenService:Create(obj, TweenInfo.new(t, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), props):Play()
end

-- width of the bar from the live Size values of its items (same frame as the layout sees them)
function RailUI:_contentWidth()
	local w, n = 0, 0
	for _, c in ipairs(self.BarContent:GetChildren()) do
		if c:IsA("GuiObject") and c.Visible then
			local x = c.Size.X.Offset
			if c == self.TabsFrame then
				x = 0
				local k = 0
				for _, chip in pairs(self._chips) do
					x += chip.btn.Size.X.Offset
					k += 1
				end
				if k > 1 then x += 4 * (k - 1) end
			end
			w += x
			n += 1
		end
	end
	if n > 1 then w += 6 * (n - 1) end
	return math.floor(w + 10 + 0.5) -- + content padding (5 + 5)
end

-- scale that is really applied: the chosen bar size, but never wider than the screen
function RailUI:_k()
	return self._effScale or self.BarScale
end

function RailUI:_refreshScale()
	local s = self:_screen()
	local avail = math.max(s.X - 2 * MARGIN, 100)
	local eff = math.min(self.BarScale, avail / math.max(self._barW, 1))
	if self._effScale and math.abs(eff - self._effScale) < 1e-4 then return false end
	self._effScale = eff
	if self.BarScaleObj then self.BarScaleObj.Scale = eff end
	if self.HostScale then self.HostScale.Scale = 1 / eff end
	return true
end

function RailUI:_syncBar()
	if self._destroyed or not self.Bar then return end
	self:_enforceRobloxUI()
	local w = self:_contentWidth()
	if w <= 10 then return end
	local changed = w ~= self._barW
	if changed then
		self._barW = w
		self.Bar.Size = UDim2.fromOffset(w, 44)
	end
	local scaleChanged = self:_refreshScale()
	if changed or scaleChanged then
		local k = self:_k()
		self.Ghost.Size = UDim2.fromOffset(w * k, 44 * k)
		-- keeps the bar glued to its edge while the width changes (also drives the slide-in)
		self:_applyPosition(os.clock() < self._introUntil and 0.45 or 0)
	end
end

-- search + "+": glass look like the shortcuts (option) or the plain inset / tinted look.
-- the search gets a darker glass so its icon and text stay readable on bright backgrounds
function RailUI:_styleButtons()
	local glass = self.GlassButtons
	local function restyle(frame, radius, plainTransparency, gColor, gTransparency)
		local old = frame:FindFirstChild("Glass")
		if old then old:Destroy() end
		local st = frame:FindFirstChildOfClass("UIStroke")
		if glass then
			frame.BackgroundTransparency = 1
			if st then st.Enabled = false end
			glassLayer(frame, radius, { color = gColor, transparency = gTransparency, rim = 0.1 })
		else
			frame.BackgroundTransparency = plainTransparency
			if st then st.Enabled = true end
		end
	end
	if self.SearchFrame then restyle(self.SearchFrame, 16, Theme.InsetTransparency, Color3.fromRGB(8, 10, 16), 0.45) end
	if self.PlusBtn then restyle(self.PlusBtn, UDim.new(1, 0), 0.9, Color3.new(1, 1, 1), 0.9) end
	if self.PlusBtn then
		self.PlusBtn:SetAttribute("RailBase_BackgroundTransparency", nil) -- restyle changed the base value
		self:_applyMainFaint()
	end
end

-- the + goes faint while the main window is open (it is not part of it)
function RailUI:_applyMainFaint()
	local plus = self.PlusBtn
	if not plus then return end
	local faint = self._mainOpen
	local keep = 0.35 -- opacity that is left while faint
	-- the + is not part of the main window: everything of it gets more see-through (not darker).
	-- the original value of every property is remembered in an attribute, so it can come back exactly
	local function fade(inst, prop)
		local attr = "RailBase_" .. prop
		local base = inst:GetAttribute(attr)
		if base == nil then
			base = inst[prop]
			inst:SetAttribute(attr, base)
		end
		tweenEx(inst, { [prop] = faint and (1 - (1 - base) * keep) or base }, 0.3)
	end
	fade(plus, "BackgroundTransparency")
	for _, d in ipairs(plus:GetDescendants()) do
		if d:IsA("GuiObject") then
			fade(d, "BackgroundTransparency")
		elseif d:IsA("UIStroke") and d.Enabled then
			fade(d, "Transparency")
		end
	end
end

function RailUI:_applyPlus()
	if self._destroyed or not self.PlusBtn then return end
	local T = self:_t()
	local tw = textWidth(T.addShortcut, 13, Theme.Font)
	local w = 32 + tw + 14
	local open = self._plusHover or self._popup == "plus"
	if open == self._plusOpenState and w == self._plusW then return end
	self._plusOpenState, self._plusW = open, w
	self.PlusLabel.Text = T.addShortcut
	self.PlusLabel.Size = UDim2.fromOffset(tw + 4, 32)
	self:_anim(self.PlusBtn, { Size = UDim2.fromOffset(open and w or 32, 32) }, self.AnimTime)
	self:_anim(self.PlusLabel, { TextTransparency = open and 0 or 1 }, self.AnimTime * 0.7)
end

function RailUI:_searchExpanded()
	return self._searchHover or self._searchFocus or self.SearchBox.Text ~= "" or self._popup == "search"
end

function RailUI:_applySearchWidth()
	if self._destroyed or not self.SearchFrame then return end
	local open = self:_searchExpanded()
	if open == self._searchOpenState then return end
	self._searchOpenState = open
	self:_anim(self.SearchFrame, { Size = UDim2.fromOffset(open and 170 or 32, 32) }, self.AnimTime)
	self.SearchBox.PlaceholderText = open and self:_t().search or ""
end

--// popup logic ------------------------------------------------------------
function RailUI:_open(name, tab)
	if name and self._monMenu then self:_monMenuClose() end
	local was, wasTab = self._popup, self._tab
	self._popup = name
	self._tab = name == "tab" and tab or nil
	for key, p in pairs(self.Popups) do p.Frame.Visible = key == name end
	self.Backdrop.Visible = name ~= nil
	if name == "search" then
		self:_refreshSearch()
	elseif name == "plus" then
		if was ~= "plus" and self.PlusSearchBox and self.PlusSearchBox.Text ~= "" then self.PlusSearchBox.Text = "" end
		self:_refreshPlus()
	elseif name == "tab" then
		self:_refreshTab()
	elseif name == "pos" then
		self:_refreshPos()
	end
	if name and (name ~= was or self._tab ~= wasTab) then
		local p = self.Popups[name]
		p.Scale.Scale = 0.94
		tween(p.Scale, { Scale = 1 }, 0.18)
	end
	if name ~= "search" and self.SearchBox:IsFocused() then self.SearchBox:ReleaseFocus() end
	if name ~= "plus" and self.PlusSearchBox and self.PlusSearchBox:IsFocused() then self.PlusSearchBox:ReleaseFocus() end
	self:_refreshTabs()
	self:_applySide() -- direction + hiding of covered UI (or back to rest when closed)
end

-- glass switch; animates from the last rendered state
function RailUI:_switch(parent, id, on)
	local from = self._sw[id]
	if from == nil then from = on end
	local function look(state)
		return state and Theme.Accent or Color3.new(1, 1, 1), state and 0.12 or 0.8
	end
	local function knobPos(state)
		return state and UDim2.new(1, -21, 0.5, 0) or UDim2.new(0, 3, 0.5, 0)
	end
	local c0, t0 = look(from)
	local track = create("Frame", {
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0),
		Size = UDim2.fromOffset(40, 24), BackgroundColor3 = c0, BackgroundTransparency = t0,
		BorderSizePixel = 0, Parent = parent,
	}, {
		corner(UDim.new(1, 0)), stroke(0.8),
		create("UIGradient", {
			Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(190, 195, 215)), Rotation = 90,
		}),
	})
	local knob = create("Frame", {
		AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.fromOffset(18, 18), Position = knobPos(from),
		BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = track,
	}, {
		corner(UDim.new(1, 0)), stroke(0.88, 1, Color3.new(0, 0, 0)),
		create("UIGradient", {
			Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(215, 220, 235)), Rotation = 90,
		}),
	})
	if from ~= on then
		local c1, t1 = look(on)
		tween(track, { BackgroundColor3 = c1, BackgroundTransparency = t1 }, 0.18)
		tween(knob, { Position = knobPos(on) }, 0.18)
	end
	self._sw[id] = on
end

-- slider row: relative drag (grab anywhere on the track), live onChange, onCommit on release
-- s: name, value, min, max, step, format(v), onChange(v), onCommit(v)
function RailUI:_slider(parent, order, s)
	local min, max, step = s.min or 0, s.max or 1, s.step or 0.05
	local value = math.clamp(s.value, min, max)
	local fmt = s.format or function(v) return tostring(v) end

	local frame = create("Frame", {
		LayoutOrder = order, Size = UDim2.new(1, s.widthOffset or -6, 0, 56), BackgroundColor3 = Theme.Item,
		BackgroundTransparency = Theme.ItemTransparency, BorderSizePixel = 0, Parent = parent,
	}, { corner(14), stroke(0.93) })
	if s.position then frame.Position = s.position end
	create("TextLabel", {
		Position = UDim2.fromOffset(14, 6), Size = UDim2.new(1, -100, 0, 20), BackgroundTransparency = 1,
		Text = s.name, TextColor3 = Theme.Text, Font = Theme.Font, TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = frame,
	})
	local valueLabel = create("TextLabel", {
		AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 6), Size = UDim2.fromOffset(80, 20),
		BackgroundTransparency = 1, Text = fmt(value), TextColor3 = Theme.Accent, Font = Theme.FontBold,
		TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right, Parent = frame,
	})
	local track = create("Frame", {
		Position = UDim2.new(0, 14, 0, 38), Size = UDim2.new(1, -28, 0, 6), BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.8, BorderSizePixel = 0, Parent = frame,
	}, { corner(UDim.new(1, 0)) })
	local fill = create("Frame", {
		Size = UDim2.fromScale(0, 1), BackgroundColor3 = Theme.Accent, BorderSizePixel = 0, Parent = track,
	}, { corner(UDim.new(1, 0)) })
	if s.gradient then
		-- colored track (color picker): no fill, the gradient is the scale
		track.BackgroundTransparency = 0
		create("UIGradient", { Name = "TrackGradient", Color = s.gradient, Parent = track })
		fill.Visible = false
	end
	local knob = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(18, 18), Position = UDim2.fromScale(0, 0.5),
		BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 2, Parent = track,
	}, {
		corner(UDim.new(1, 0)), stroke(0.88, 1, Color3.new(0, 0, 0)),
		create("UIGradient", {
			Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(215, 220, 235)), Rotation = 90,
		}),
	})
	local function render()
		local f = max > min and (value - min) / (max - min) or 0
		fill.Size = UDim2.fromScale(f, 1)
		knob.Position = UDim2.fromScale(f, 0.5)
		valueLabel.Text = fmt(value)
	end
	render()

	local hit = create("TextButton", {
		Position = UDim2.fromOffset(0, 24), Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "",
		AutoButtonColor = false, ZIndex = 3, Parent = frame,
	})
	local drag, scrollFrame
	local function endDrag()
		drag = nil
		self._sliderActive = false
		tween(knob, { Size = UDim2.fromOffset(18, 18) }, 0.12)
		if scrollFrame then
			scrollFrame.ScrollingEnabled = true
			scrollFrame = nil
		end
	end
	hit.InputBegan:Connect(function(input)
		-- only one slider can be dragged at a time (multi-touch); the list behind it must not scroll meanwhile
		if not isPress(input) or drag or self._sliderActive then return end
		self._sliderActive = true
		scrollFrame = frame:FindFirstAncestorOfClass("ScrollingFrame")
		if scrollFrame then scrollFrame.ScrollingEnabled = false end
		drag = { input = input, x = input.Position.X, value = value, width = math.max(track.AbsoluteSize.X, 1) }
		tween(knob, { Size = UDim2.fromOffset(22, 22) }, 0.1)
	end)
	local conns = {}
	table.insert(conns, UserInputService.InputChanged:Connect(function(input)
		if not drag then return end
		if input ~= drag.input and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local v = drag.value + (input.Position.X - drag.x) / drag.width * (max - min)
		v = math.clamp(math.floor(v / step + 0.5) * step, min, max)
		v = math.floor(v * 1e6 + 0.5) / 1e6
		if math.abs(v - value) > 1e-6 then
			value = v
			render()
			if s.onChange then s.onChange(value) end
		end
	end))
	table.insert(conns, UserInputService.InputEnded:Connect(function(input)
		if not drag then return end
		local same = input == drag.input
			or (input.UserInputType == Enum.UserInputType.MouseButton1
				and drag.input.UserInputType == Enum.UserInputType.MouseButton1)
		if not same then return end
		endDrag()
		if s.onCommit then s.onCommit(value) end
	end))
	frame.Destroying:Connect(function()
		for _, c in ipairs(conns) do c:Disconnect() end
		if drag then
			drag = nil
			self._sliderActive = false
			if scrollFrame then scrollFrame.ScrollingEnabled = true end
		end
	end)
	return frame
end

function RailUI:_fill(popup, rows)
	local keepPos = holdScroll(popup.Scroll)
	for _, c in ipairs(popup.Scroll:GetChildren()) do
		if c:IsA("GuiObject") then c:Destroy() end
	end
	if #rows == 0 then
		create("TextLabel", {
			Size = UDim2.new(1, -6, 0, 38), BackgroundTransparency = 1, Text = self:_t().noResults,
			TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 14, Parent = popup.Scroll,
		})
	end
	for i, r in ipairs(rows) do
		if r.slider then
			self:_slider(popup.Scroll, i, r.slider)
			continue
		end
		local btn = create("TextButton", {
			LayoutOrder = i, Size = UDim2.new(1, -6, 0, 40), BackgroundColor3 = Theme.Item,
			BackgroundTransparency = Theme.ItemTransparency, AutoButtonColor = false, Text = "",
			BorderSizePixel = 0, Parent = popup.Scroll,
		}, { corner(14), stroke(0.93) })
		local extra = r.onOpen and 30 or 0
		create("TextLabel", {
			Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -(106 + extra), 1, 0), BackgroundTransparency = 1,
			Text = r.name, TextColor3 = r.active and Theme.Accent or Theme.Text, Font = Theme.Font,
			TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
			Parent = btn,
		})
		if r.switchId then
			self:_switch(btn, r.switchId, r.active == true)
		else
			create("TextLabel", {
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -(14 + extra), 0.5, 0),
				Size = UDim2.fromOffset(100, 20), BackgroundTransparency = 1, Text = r.right or "",
				Font = Theme.FontBold, TextSize = 11, TextColor3 = r.active and Theme.Accent or Theme.SubText,
				TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd, Parent = btn,
			})
		end
		if r.onOpen then
			-- chevron: open the feature's tab instead of triggering it
			local chev = create("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -(r.switchId and 58 or 10), 0.5, 0),
				Size = UDim2.fromOffset(26, 26), BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
				Parent = btn,
			})
			Icons.ChevronRight(iconHolder(chev), Theme.SubText)
			interactive(chev, 1, 1, 0.9)
			chev.Activated:Connect(r.onOpen)
		end
		interactive(btn, Theme.ItemTransparency, Theme.ItemHover, 0.98)
		btn.Activated:Connect(r.onClick)
	end
	releaseScroll(popup.Scroll, keepPos)
	popup.Resize()
end

function RailUI:_refreshSearch()
	local q = (self.SearchBox.Text:lower():gsub("^%s+", ""):gsub("%s+$", ""))
	local hits = {}
	for _, id in ipairs(self.FeatureOrder) do
		local f = self.Features[id]
		local score = matchScore(f, q)
		if score then table.insert(hits, { f = f, score = score }) end
	end
	table.sort(hits, function(a, b)
		if a.score ~= b.score then return a.score < b.score end
		return a.f.Name < b.f.Name
	end)
	local rows = {}
	for _, h in ipairs(hits) do
		local f = h.f
		local isToggle = f.Type == "toggle"
		table.insert(rows, {
			name = f.Name,
			right = f.Category,
			active = isToggle and f.State,
			switchId = isToggle and ("feat:" .. f.Id) or nil,
			onClick = function() self:Trigger(f.Id) end,
			onOpen = function() self:_open("tab", f.Id) end,
		})
	end
	local sig = { q }
	for _, r in ipairs(rows) do sig[#sig + 1] = tostring(r.name) .. "|" .. tostring(r.right) .. "|" .. tostring(r.active) end
	sig = table.concat(sig, "\n")
	if self._searchSig == sig and self.Popups.search.Frame.Visible then return end
	self._searchSig = sig
	self.Popups.search.Header.Visible = false
	self:_fill(self.Popups.search, rows)
end

function RailUI:_refreshPlus()
	local T = self:_t()
	local rows = {}
	local q = self._plusQuery or ""
	if self.PlusSearchBox then self.PlusSearchBox.PlaceholderText = T.search end
	for _, id in ipairs(self.FeatureOrder) do
		local f = self.Features[id]
		if q == "" or matchScore(f, q) then
			local pinned = self:IsPinned(id)
			table.insert(rows, {
				name = f.Name,
				right = pinned and T.pinned or ("+ " .. T.pin),
				active = pinned,
				onClick = function() self:SetPinned(id, not self:IsPinned(id)) end,
			})
		end
	end
	if #rows == 0 then table.insert(rows, { name = T.noResults, right = "", onClick = function() end }) end
	self.Popups.plus.Header.Text = T.pinHeader
	self.Popups.plus.Header.Visible = true
	self:_fill(self.Popups.plus, rows)
end

-- compact tab popup: the feature's page (master control, keybind, pin, then its elements)
function RailUI:_refreshTab()
	local popup = self.Popups.tab
	local f = self.Features[self._tab]
	popup.Header.Text = f and f.Name:upper() or ""
	popup.Header.Visible = true
	if f then
		self:_renderPage(popup.Scroll, f, { width = 318, key = "popup.tab" })
	else
		for _, c in ipairs(popup.Scroll:GetChildren()) do
			if c:IsA("GuiObject") then c:Destroy() end
		end
	end
	popup.Resize()
end

-- grip menu of the bar: only the elements that belong to the bar (shared with the Settings tab): drag (window mode, lock),
-- bar size, glass buttons, hover animation. theme / blur / Roblox UI / toggle key live in the Settings tab only
function RailUI:_refreshPos()
	local popup = self.Popups.pos
	local T = self:_t()
	popup.Header.Text = T.posHeader
	popup.Header.Visible = true
	if self.WindowFeat then
		local els = {}
		for _, el in ipairs({ self._modeEl, self._lockEl, self._scaleEl, self._glassEl, self._animEl }) do
			if el then table.insert(els, el) end
		end
		self:_renderPage(popup.Scroll, { Id = "rail.barmenu", Elements = els }, { width = 318, bare = true, key = "popup.pos" })
	end
	popup.Resize()
end

-- true while the feature is a toggle that is switched on (blue dot on its shortcut)
function RailUI:_tabLit(key)
	local f = self.Features[key]
	return f ~= nil and f.Type == "toggle" and f.State == true
end

-- grows from the icon-only circle to icon + name on hover and while its tab is open
function RailUI:_chipSize(chip)
	local open = chip.hover or chip.active
	self:_anim(chip.btn, { Size = UDim2.fromOffset(open and chip.w or 32, 32) }, self.AnimTime)
	self:_anim(chip.label, { TextTransparency = open and 0 or 1 }, self.AnimTime * 0.7)
end

function RailUI:_newChip(parent, key)
	local chip = { key = key, hover = false, active = false, w = 32 }
	local btn = create("TextButton", {
		Name = "Tab", Size = UDim2.fromOffset(32, 32), AutoButtonColor = false, Text = "",
		BackgroundTransparency = 1, BorderSizePixel = 0, Parent = parent,
	})
	chip.btn = btn
	self:_regAnchor("feat:" .. key, btn)
	glassLayer(btn, 16, { color = Color3.new(1, 1, 1), transparency = 0.9, rim = 0.1 })
	-- "open" state: accent fill + outline (faded in/out)
	chip.accent = create("Frame", {
		Name = "Open", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme.Accent, BackgroundTransparency = 1,
		BorderSizePixel = 0, Active = false, ZIndex = 1, Parent = btn,
	}, {
		corner(16),
		create("UIStroke", {
			Color = Theme.Accent, Thickness = 1.5, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}),
	})
	chip.accentStroke = chip.accent:FindFirstChildOfClass("UIStroke")
	chip.icon = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(16, 16), Size = UDim2.fromOffset(20, 20),
		BackgroundTransparency = 1, ZIndex = 3, Parent = btn,
	})
	local feat = self.Features[key]
	pickTabIcon(feat and (feat.Name .. " " .. feat.Category) or tostring(key), self:_tabName(key),
		(feat and feat.Icon) or self._tabIcons[key])(chip.icon, Theme.Text)
	chip.label = create("TextLabel", {
		Position = UDim2.fromOffset(32, 0), Size = UDim2.fromOffset(40, 32), BackgroundTransparency = 1,
		Text = "", TextColor3 = Theme.Text, Font = Theme.Font, TextSize = 13, TextTransparency = 1,
		TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 3, Parent = btn,
	})
	-- "something is on in this tab": badge on the icon corner
	chip.dot = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(25, 7), Size = UDim2.fromOffset(8, 8),
		BackgroundColor3 = Theme.Accent, BorderSizePixel = 0, Visible = false, ZIndex = 4, Parent = btn,
	}, {
		corner(UDim.new(1, 0)),
		create("UIStroke", {
			Color = Theme.Glass, Thickness = 1.5, Transparency = 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}),
	})
	chip.dotRing = chip.dot:FindFirstChildOfClass("UIStroke")

	btn.MouseEnter:Connect(function()
		chip.hover = true
		self:_chipSize(chip)
	end)
	btn.MouseLeave:Connect(function()
		chip.hover = false
		self:_chipSize(chip)
	end)
	interactive(btn, nil, nil, 0.94)
	btn.Activated:Connect(function()
		if self._popup == "tab" and self._tab == key then self:_open(nil) else self:_open("tab", key) end
	end)

	self._chips[key] = chip
	return chip
end

function RailUI:_updateChip(chip, key, order)
	local name = self:_tabName(key)
	chip.btn.LayoutOrder = order
	chip.label.Text = name
	local tw = textWidth(name, 13, Theme.Font)
	chip.label.Size = UDim2.fromOffset(tw + 4, 32)
	local w = 32 + tw + 14
	local changed = w ~= chip.w
	chip.w = w
	local active = self._popup == "tab" and self._tab == key
	local activeChanged = active ~= chip.active
	chip.active = active
	if activeChanged or (changed and (chip.hover or active)) then self:_chipSize(chip) end
	local lit = self:_tabLit(key)
	tween(chip.accent, { BackgroundTransparency = active and 0.3 or 1 }, 0.18)
	tween(chip.accentStroke, { Transparency = active and 0.1 or 1 }, 0.18)
	chip.dot.Visible = lit
	chip.dot.BackgroundColor3 = active and Color3.new(1, 1, 1) or Theme.Accent
	chip.dotRing.Color = active and Theme.Accent or Theme.Glass
end

function RailUI:_refreshTabs()
	if self._destroyed then return end
	local frame = self.TabsFrame
	local wanted, count = {}, 0
	for i, key in ipairs(self.Pinned) do
		if self.Features[key] and not wanted[key] then
			count += 1
			wanted[key] = i
		end
	end
	for key, chip in pairs(self._chips) do
		if not wanted[key] then
			chip.btn:Destroy()
			self._chips[key] = nil
		end
	end
	for key, i in pairs(wanted) do
		local chip = self._chips[key] or self:_newChip(frame, key)
		self:_updateChip(chip, key, i)
	end
	frame.Visible = count > 0
	self._hasTabs = count > 0
	self:_applySearchWidth()
	self:_applyPlus()
end

-- re-render the pages that are currently visible (tab popup / main window / feature windows);
-- several calls in one frame = one render
function RailUI:_refreshPages()
	if self._destroyed or self._pagesQueued then return end
	self._pagesQueued = true
	task.defer(function()
		self._pagesQueued = false
		if self._destroyed then return end
		-- typing in a page textbox: a rebuild destroys it (focus lost, input eaten) -> retry shortly (max 2 s, then rebuild anyway)
		local fb = UserInputService:GetFocusedTextBox()
		if fb and fb ~= self.SearchBox and fb ~= self.PlusSearchBox and self.Gui and fb:IsDescendantOf(self.Gui) then
			self._pagesHeld = self._pagesHeld or os.clock()
			if os.clock() - self._pagesHeld < 2 then
				if not self._pagesRetry then
					self._pagesRetry = true
					task.delay(0.25, function()
						self._pagesRetry = false
						self:_refreshPages()
					end)
				end
				return
			end
		end
		self._pagesHeld = nil
		if self._popup == "tab" then self:_refreshTab() end
		if self._popup == "pos" then self:_refreshPos() end
		if self._monMenu then self:_refreshMonMenu() end
		if self._setup then self:_refreshSetupPage() end
		if #self._fws > 0 then self:_refreshWindows() end
		if self._mainOpen then self:_refreshMain() end
	end)
end

function RailUI:_refreshAll()
	if self._destroyed then return end
	self:_refreshTabs()
	if self._popup == "search" then self:_refreshSearch() end
	if self._popup == "plus" then self:_refreshPlus() end
	if self._popup == "pos" then self:_refreshPos() end
	self:_refreshPages()
end

--// dialog -----------------------------------------------------------------
function RailUI:_closeDialog()
	if self._dialog then
		self._dialog:Destroy()
		self._dialog = nil
	end
end

function RailUI:Confirm(title, text, confirmText, onConfirm)
	if self._dialog or self._destroyed then return end
	local T = self:_t()
	local overlay = create("TextButton", {
		Name = "Dialog", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 50, Parent = self.Gui,
	})
	self._dialog = overlay
	tween(overlay, { BackgroundTransparency = 0.45 }, 0.2)

	-- explicit card height (driven from the layout), no AutomaticSize next to the glass layer
	local card = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(320, 150), BackgroundTransparency = 1, Parent = overlay,
	})
	glassLayer(card, 24, { transparency = Theme.GlassTransparency - 0.2, blur = true })
	local pop = create("UIScale", { Scale = 0.92, Parent = card })
	tween(pop, { Scale = 1 }, 0.2)

	local content = create("Frame", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 2, Parent = card,
	}, {
		create("UIPadding", {
			PaddingTop = UDim.new(0, 18), PaddingBottom = UDim.new(0, 18),
			PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18),
		}),
	})
	local list = create("UIListLayout", {
		Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder, Parent = content,
	})
	local function fitCard()
		card.Size = UDim2.fromOffset(320, list.AbsoluteContentSize.Y + 36)
	end
	list:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(fitCard)
	fitCard()

	create("TextLabel", {
		LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1, Text = title, TextColor3 = Theme.Text, Font = Theme.FontBold,
		TextSize = 17, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, Parent = content,
	})
	create("TextLabel", {
		LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1, Text = text, TextColor3 = Theme.SubText, Font = Theme.Font,
		TextSize = 14, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, Parent = content,
	})
	local row = create("Frame", {
		LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1, Parent = content,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})
	local function button(order, label, color, transparency, cb)
		local b = create("TextButton", {
			LayoutOrder = order, Size = UDim2.new(0.5, -4, 1, 0), BackgroundTransparency = 1,
			AutoButtonColor = false, Text = "", BorderSizePixel = 0, Parent = row,
		})
		glassLayer(b, 21, { color = color, transparency = transparency })
		create("TextLabel", {
			Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = label, TextColor3 = Theme.Text,
			Font = Theme.FontBold, TextSize = 14, ZIndex = 2, Parent = b,
		})
		interactive(b, nil, nil, 0.96)
		b.Activated:Connect(cb)
	end
	button(1, T.cancel, Color3.new(1, 1, 1), 0.88, function() self:_closeDialog() end)
	button(2, confirmText or "OK", Theme.Danger, 0.3, function()
		self:_closeDialog()
		if onConfirm then onConfirm() end
	end)
end

--// features + elements ---------------------------------------------------------
local Feature = {}
Feature.__index = Feature
local Element = {}
-- rendered instances of label / paragraph elements: SetText updates them in place instead of rebuilding the page
local function trackLive(el, label, paragraph, width, h)
	local live = el._live
	if not live then live = {}; el._live = live end
	for i = #live, 1, -1 do
		if not live[i].label.Parent then table.remove(live, i) end
	end
	table.insert(live, { label = label, paragraph = paragraph, width = width, h = h })
end
Element.__index = Element

local FLAG_KINDS = {
	toggle = true, slider = true, dropdown = true, keybind = true, textbox = true, color = true, swatches = true,
}

function Feature:_add(kind, def)
	def = def or {}
	local rail = self.Rail
	rail._uid += 1
	local el = setmetatable({
		Kind = kind, Feature = self, Rail = rail, uid = rail._uid, Name = tostring(def.Name or ""),
		Callback = def.Callback, OnChange = def.OnChange, OnCommit = def.OnCommit,
	}, Element)

	if kind == "toggle" then
		el.Value = def.Default == true
	elseif kind == "slider" then
		el.Min, el.Max, el.Step = def.Min or 0, def.Max or 100, def.Step or 1
		el.Suffix = def.Suffix or ""
		el.Value = math.clamp(def.Default or el.Min, el.Min, el.Max)
	elseif kind == "dropdown" then
		el.Options = def.Options or {}
		el.Multi = def.Multi == true
		if el.Multi then
			el.Value = {}
			for _, v in ipairs(type(def.Default) == "table" and def.Default or {}) do table.insert(el.Value, v) end
		else
			el.Value = def.Default
		end
	elseif kind == "keybind" then
		el.Value = def.Default
	elseif kind == "textbox" then
		el.Value = tostring(def.Default or "")
		el.Placeholder = def.Placeholder or "Type here…"
		el.Numeric = def.Numeric == true
	elseif kind == "color" then
		el.Value = typeof(def.Default) == "Color3" and def.Default or Color3.new(1, 1, 1)
	elseif kind == "swatches" then
		el.Options = def.Options or {} -- { { Name = "Blue", Color = Color3 }, ... }
		el.Value = typeof(def.Default) == "Color3" and def.Default or nil
	elseif kind == "button" then
		el.ButtonText = def.ButtonText
	elseif kind == "label" then
		el.Text = tostring(def.Text or def.Name or "")
	elseif kind == "paragraph" then
		el.Title = def.Title
		el.Text = tostring(def.Text or "")
	end

	-- flag: persistent value (configs). internal elements (Settings) are not part of configs
	if FLAG_KINDS[kind] and not self.Internal then
		local flag = def.Flag or (self.Id .. "/" .. (el.Name ~= "" and el.Name or kind))
		if rail._flagEls[flag] then flag = flag .. "#" .. el.uid end
		el.Flag = flag
		rail.Flags[flag] = el.Value
		rail._flagEls[flag] = el
	end

	table.insert(self.Elements, el)
	rail:_refreshPages()
	return el
end

function Feature:AddToggle(def) return self:_add("toggle", def) end
function Feature:AddButton(def) return self:_add("button", def) end
function Feature:AddSlider(def) return self:_add("slider", def) end
function Feature:AddDropdown(def) return self:_add("dropdown", def) end
function Feature:AddKeybind(def) return self:_add("keybind", def) end
function Feature:AddTextbox(def) return self:_add("textbox", def) end
function Feature:AddColorPicker(def) return self:_add("color", def) end
function Feature:AddSwatches(def) return self:_add("swatches", def) end
function Feature:AddLabel(text) return self:_add("label", type(text) == "table" and text or { Text = text }) end
function Feature:AddParagraph(title, text)
	return self:_add("paragraph", type(title) == "table" and title or { Title = title, Text = text })
end
function Feature:AddSection(name) return self:_add("section", type(name) == "table" and name or { Name = name }) end
function Feature:AddDivider() return self:_add("divider", {}) end

function Feature:SetState(on) self.Rail:SetFeature(self.Id, on == true) end
function Feature:GetState() return self.State end
function Feature:Trigger() self.Rail:Trigger(self.Id) end
function Feature:Open() self.Rail:OpenTab(self.Id) end
function Feature:OpenMain() self.Rail:OpenMain(self.Id) end
function Feature:OpenWindow() self.Rail:OpenFeatureWindow(self.Id) end
function Feature:Pin(on) self.Rail:SetPinned(self.Id, on ~= false) end
function Feature:SetKey(key) self.Rail:SetFeatureKey(self.Id, key) end
function Feature:GetKey() return self.Rail.FeatureKeys[self.Id] end
function Feature:SetIcon(icon)
	self.Icon = icon
	self.Rail:SetTabIcon(self.Id, icon)
end

function Element:Get()
	return self.Value
end

-- fromUI: the change came from the widget itself (sliders/color/textbox already show it, no re-render)
function Element:Set(value, fromUI)
	local k = self.Kind
	if k == "toggle" then
		value = value == true
	elseif k == "slider" then
		value = tonumber(value)
		if not value then return end
		value = math.clamp(math.floor(value / self.Step + 0.5) * self.Step, self.Min, self.Max)
		value = math.floor(value * 1e6 + 0.5) / 1e6
	elseif k == "dropdown" then
		if self.Multi and type(value) ~= "table" then value = {} end
	elseif k == "keybind" then
		if typeof(value) ~= "EnumItem" then value = nil end
	elseif k == "textbox" then
		value = tostring(value or "")
	elseif k == "color" or k == "swatches" then
		if typeof(value) ~= "Color3" then return end
	else
		return
	end
	local same = type(value) ~= "table" and self.Value == value
	self.Value = value
	if self.Flag then self.Rail.Flags[self.Flag] = value end
	if k ~= "keybind" then fireCallback(self.Callback, value) end -- keybind callback = key pressed
	if self.OnChange then fireCallback(self.OnChange, value) end
	if not same and not (fromUI and (k == "slider" or k == "color" or k == "textbox")) then self.Rail:_refreshPages() end
end

function Element:SetOptions(list)
	list = list or {}
	local old = self.Options
	if type(old) == "table" and #old == #list then
		local same = true
		for i, v in ipairs(list) do
			if old[i] ~= v then same = false break end
		end
		if same then return end
	end
	self.Options = list
	if not self.Multi and self.Value ~= nil and not table.find(self.Options, self.Value) then self.Value = nil end
	if self.Flag then self.Rail.Flags[self.Flag] = self.Value end
	self.Rail:_refreshPages()
end

function Element:SetText(text)
	text = tostring(text)
	if self.Text == text then return end
	self.Text = text
	-- a page rebuild per call (status labels tick several times a second) = flicker + lost textbox focus.
	-- rendered label / paragraph: change the text in place; only a changed paragraph height needs a rebuild.
	-- not rendered anywhere: nothing to refresh, the next render reads self.Text.
	local live = self._live
	if not live then return end
	local rebuild = false
	for i = #live, 1, -1 do
		local l = live[i]
		if not l.label.Parent then
			table.remove(live, i)
		elseif l.paragraph then
			local bh = text ~= "" and textHeight(text, 13, Theme.Font, math.max(l.width - 22, 120)) or 0
			if bh == l.h then
				if bh > 0 then l.label.Text = text end
			else
				rebuild = true
			end
		else
			l.label.Text = text
		end
	end
	if rebuild then self.Rail:_refreshPages() end
end

function Element:SetName(name)
	name = tostring(name)
	if self.Name == name then return end
	self.Name = name
	self.Rail:_refreshPages()
end

function Element:SetVisible(on)
	local hidden = on == false
	if self.Hidden == hidden then return end
	self.Hidden = hidden
	self.Rail:_refreshPages()
end

--// pages (every feature is a tab) --------------------------------------------------
local ROW_H = 40

local function keyText(key)
	return key and key.Name or "None"
end

function RailUI:_row(parent, order, h, clickable)
	local props = {
		LayoutOrder = order, Size = UDim2.new(1, -6, 0, h), BackgroundColor3 = Theme.Item,
		BackgroundTransparency = Theme.ItemTransparency, BorderSizePixel = 0, Parent = parent,
	}
	if clickable then
		props.AutoButtonColor = false
		props.Text = ""
	end
	local row = create(clickable and "TextButton" or "Frame", props, { corner(14), stroke(0.93) })
	if clickable then interactive(row, Theme.ItemTransparency, Theme.ItemHover, 0.98) end
	return row
end

local function rowText(row, text, rightPad, color)
	return create("TextLabel", {
		Position = UDim2.fromOffset(14, 0), Size = UDim2.new(1, -(14 + (rightPad or 14)), 0, ROW_H),
		BackgroundTransparency = 1, Text = text, TextColor3 = color or Theme.Text, Font = Theme.Font, TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = row,
	})
end

local function rightText(row, text, color)
	return create("TextLabel", {
		AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 0), Size = UDim2.fromOffset(120, ROW_H),
		BackgroundTransparency = 1, Text = text, TextColor3 = color or Theme.SubText, Font = Theme.FontBold,
		TextSize = 11, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
		Parent = row,
	})
end

function RailUI:_textBlock(parent, order, title, body, width)
	local tw = math.max(width - 22, 120)
	local th = (title and title ~= "") and 18 or 0
	local bh = (body and body ~= "") and textHeight(body, 13, Theme.Font, tw) or 0
	local h = 8 + th + ((th > 0 and bh > 0) and 2 or 0) + bh + 8
	local f = create("Frame", {
		LayoutOrder = order, Size = UDim2.new(1, -6, 0, h), BackgroundTransparency = 1, Parent = parent,
	})
	local y = 8
	if th > 0 then
		create("TextLabel", {
			Position = UDim2.fromOffset(8, y), Size = UDim2.new(1, -16, 0, 18), BackgroundTransparency = 1,
			Text = title, TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = f,
		})
		y += th + 2
	end
	local bodyLabel
	if bh > 0 then
		bodyLabel = create("TextLabel", {
			Position = UDim2.fromOffset(8, y), Size = UDim2.new(1, -16, 0, bh), BackgroundTransparency = 1,
			Text = body, TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 13, TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Parent = f,
		})
	end
	return f, bodyLabel, bh
end

-- waits for the next key press and hands it to setter(key | nil)
function RailUI:_listen(owner, setter)
	self._listening = { owner = owner, set = setter }
	self:_refreshPages()
end

function RailUI:_keyRow(scroll, order, label, key, owner, setter)
	if self.HideKeyRows then return end -- mobile: no keyboard keybinds
	local T = self:_t()
	local row = self:_row(scroll, order, ROW_H, true)
	local listening = self._listening ~= nil and self._listening.owner == owner
	local shownKey = listening and T.pressKey or keyText(key)
	rowText(row, label, textWidth(shownKey, 11, Theme.FontBold) + 28)
	rightText(row, shownKey, listening and Theme.Accent or nil)
	row.Activated:Connect(function() self:_listen(owner, setter) end)
	return row
end

-- expands/collapses an inline box (dropdown / color picker); the page scrolls it into view and back again
function RailUI:_toggleExpand(el, scroll)
	if not el.Open then
		el.Open = true
		el._scrollBack = scroll.CanvasPosition.Y
	else
		el.Open = false
	end
	self._focusEl = el
	self:_refreshPages()
end

function RailUI:_focusBox(scroll, box, el)
	task.spawn(function()
		for _ = 1, 3 do RunService.Heartbeat:Wait() end -- layout + popup resize settle
		if not box.Parent or not scroll.Parent then return end
		local viewH = scroll.AbsoluteSize.Y
		local maxY = math.max(scroll.AbsoluteCanvasSize.Y - viewH, 0)
		local cur = scroll.CanvasPosition.Y
		local target
		if el.Open then
			local top = box.AbsolutePosition.Y - scroll.AbsolutePosition.Y + cur -- box top in canvas coordinates
			local bottom = top + box.AbsoluteSize.Y
			target = cur
			if bottom + 8 > cur + viewH then target = bottom + 8 - viewH end
			if top - 4 < target then target = top - 4 end -- never push the header out of view
		else
			target = el._scrollBack or cur
			el._scrollBack = nil
		end
		target = math.clamp(target, 0, maxY)
		if math.abs(target - cur) > 1 then
			TweenService:Create(scroll, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
				{ CanvasPosition = Vector2.new(0, target) }):Play()
		end
	end)
end

function RailUI:_renderElement(scroll, o, el, width)
	local T = self:_t()
	local k = el.Kind
	if el.Hidden then return end

	if k == "toggle" then
		local row = self:_row(scroll, o, ROW_H, true)
		rowText(row, el.Name, 70)
		self:_switch(row, "el:" .. el.uid, el.Value)
		self:_regAnchor(el, row)
		row.Activated:Connect(function() el:Set(not el.Value, true) end)

	elseif k == "button" then
		local row = self:_row(scroll, o, ROW_H, true)
		rowText(row, el.Name, textWidth(el.ButtonText or T.run, 11, Theme.FontBold) + 28)
		rightText(row, el.ButtonText or T.run)
		row.Activated:Connect(function() fireCallback(el.Callback) end)

	elseif k == "slider" then
		local dec = el.Step >= 1 and 0 or (el.Step >= 0.1 and 1 or 2)
		self:_slider(scroll, o, {
			name = el.Name, value = el.Value, min = el.Min, max = el.Max, step = el.Step,
			format = function(v) return string.format("%." .. dec .. "f", v) .. el.Suffix end,
			onChange = function(v) el:Set(v, true) end,
			onCommit = function(v)
				if el.OnCommit then fireCallback(el.OnCommit, v) end
			end,
		})

	elseif k == "dropdown" then
		local n = #el.Options
		local open = el.Open == true
		local h = ROW_H + (open and (n * 32 + 8) or 0)
		local box = create("Frame", {
			LayoutOrder = o, Size = UDim2.new(1, -6, 0, h), BackgroundColor3 = Theme.Item,
			BackgroundTransparency = Theme.ItemTransparency, BorderSizePixel = 0, Parent = scroll,
		}, { corner(14), stroke(0.93) })
		local head = create("TextButton", {
			Size = UDim2.new(1, 0, 0, ROW_H), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Parent = box,
		})
		local shown
		if el.Multi then
			local parts = {}
			for _, v in ipairs(el.Value) do table.insert(parts, tostring(v)) end
			shown = #parts > 0 and table.concat(parts, ", ") or T.none
		else
			shown = el.Value ~= nil and tostring(el.Value) or T.none
		end
		-- the name gets the width it needs, the value shows in the rest (it was cut to "W..." in narrow windows)
		local avail = math.max(width - 4, 120) - 14 - 38 - 8
		local nameNeed = textWidth(el.Name, 14, Theme.Font) + 6
		local valueW = math.min(math.max(avail - nameNeed, 40), math.max(textWidth(shown, 11, Theme.FontBold) + 6, 40)) -- (math.clamp errors when min > max)
		rowText(head, el.Name, 38 + valueW + 8)
		create("TextLabel", {
			AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -38, 0, 0), Size = UDim2.fromOffset(valueW, ROW_H),
			BackgroundTransparency = 1, Text = shown, TextColor3 = Theme.Accent, Font = Theme.FontBold, TextSize = 11,
			TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd, Parent = head,
		})
		local chev = create("Frame", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(20, 20),
			BackgroundTransparency = 1, Parent = head,
		})
		if open then Icons.ChevronUp(chev, Theme.SubText) else Icons.ChevronDown(chev, Theme.SubText) end
		interactive(head, 1, 1, 0.98)
		head.Activated:Connect(function() self:_toggleExpand(el, scroll) end)
		if self._focusEl == el then
			self._focusEl = nil
			self:_focusBox(scroll, box, el)
		end
		if open then
			for i, opt in ipairs(el.Options) do
				local selected
				if el.Multi then selected = table.find(el.Value, opt) ~= nil else selected = el.Value == opt end
				local ob = create("TextButton", {
					Position = UDim2.fromOffset(6, ROW_H + 4 + (i - 1) * 32), Size = UDim2.new(1, -12, 0, 30),
					BackgroundColor3 = selected and Theme.Accent or Color3.new(1, 1, 1),
					BackgroundTransparency = selected and 0.78 or 0.95, AutoButtonColor = false, Text = "",
					BorderSizePixel = 0, Parent = box,
				}, { corner(10) })
				create("TextLabel", {
					Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -24, 1, 0), BackgroundTransparency = 1,
					Text = tostring(opt), TextColor3 = selected and Theme.Accent or Theme.Text, Font = Theme.Font,
					TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
					Parent = ob,
				})
				interactive(ob, selected and 0.78 or 0.95, selected and 0.7 or 0.88, 0.97)
				ob.Activated:Connect(function()
					if el.Multi then
						local list = {}
						local found = false
						for _, v in ipairs(el.Value) do
							if v == opt then found = true else table.insert(list, v) end
						end
						if not found then table.insert(list, opt) end
						el:Set(list, true)
					else
						el.Open = false
						self._focusEl = el
						el:Set(opt, true)
					end
				end)
			end
		end

	elseif k == "keybind" then
		self:_keyRow(scroll, o, el.Name, el.Value, el, function(key) el:Set(key, true) end)

	elseif k == "textbox" then
		local row = self:_row(scroll, o, ROW_H, false)
		rowText(row, el.Name, 150)
		local box = create("TextBox", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(130, 26),
			BackgroundColor3 = Theme.Inset, BackgroundTransparency = Theme.InsetTransparency, BorderSizePixel = 0,
			Text = el.Value, PlaceholderText = el.Placeholder, PlaceholderColor3 = Theme.SubText,
			TextColor3 = Theme.Text, Font = Theme.Font, TextSize = 13, ClearTextOnFocus = false,
			ClipsDescendants = true, TextXAlignment = Enum.TextXAlignment.Left, Parent = row,
		}, {
			corner(8), stroke(0.9),
			create("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
		})
		box.FocusLost:Connect(function()
			local text = box.Text
			if el.Numeric and tonumber(text) == nil then
				box.Text = el.Value
				return
			end
			el:Set(text, true)
		end)

	elseif k == "color" then
		local open = el.Open == true
		local h = ROW_H + (open and (3 * 58 + 8) or 0)
		local box = create("Frame", {
			LayoutOrder = o, Size = UDim2.new(1, -6, 0, h), BackgroundColor3 = Theme.Item,
			BackgroundTransparency = Theme.ItemTransparency, BorderSizePixel = 0, Parent = scroll,
		}, { corner(14), stroke(0.93) })
		local head = create("TextButton", {
			Size = UDim2.new(1, 0, 0, ROW_H), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Parent = box,
		})
		rowText(head, el.Name, 70)
		local swatch = create("Frame", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(38, 22),
			BackgroundColor3 = el.Value, BorderSizePixel = 0, Parent = head,
		}, { corner(8), stroke(0.7) })
		interactive(head, 1, 1, 0.98)
		head.Activated:Connect(function()
			el.Open = not el.Open
			self:_refreshPages()
		end)
		if open then
			local hh, ss, vv = el.Value:ToHSV()
			local mem = el._hsv
			if mem then
				-- ToHSV of a grey / black color forgets hue (and saturation): use the remembered values while they still match
				local m = Color3.fromHSV(mem[1], mem[2], mem[3])
				local v = el.Value
				if math.abs(m.R - v.R) < 0.004 and math.abs(m.G - v.G) < 0.004 and math.abs(m.B - v.B) < 0.004 then
					hh, ss, vv = mem[1], mem[2], mem[3]
				end
			end
			local satFrame, valFrame
			local function apply()
				local c = Color3.fromHSV(hh, ss, vv)
				el._hsv = { hh, ss, vv }
				swatch.BackgroundColor3 = c
				-- the saturation / brightness tracks show the current hue
				local sg = satFrame and satFrame:FindFirstChild("TrackGradient", true)
				if sg then sg.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromHSV(hh, 1, 1)) end
				local vg = valFrame and valFrame:FindFirstChild("TrackGradient", true)
				if vg then vg.Color = ColorSequence.new(Color3.new(0, 0, 0), Color3.fromHSV(hh, ss, 1)) end
				el:Set(c, true)
			end
			local function pct(v) return string.format("%d%%", math.floor(v * 100 + 0.5)) end
			local function commit()
				if el.OnCommit then fireCallback(el.OnCommit, el.Value) end
			end
			local stops = {}
			for i = 0, 6 do table.insert(stops, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1))) end
			self:_slider(box, 1, {
				name = "Hue", value = hh, min = 0, max = 1, step = 0.01, format = pct,
				position = UDim2.fromOffset(3, ROW_H + 4), gradient = ColorSequence.new(stops),
				onChange = function(v)
					hh = v
					apply()
				end,
				onCommit = commit,
			})
			satFrame = self:_slider(box, 2, {
				name = "Saturation", value = ss, min = 0, max = 1, step = 0.01, format = pct,
				position = UDim2.fromOffset(3, ROW_H + 4 + 58),
				gradient = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromHSV(hh, 1, 1)),
				onChange = function(v)
					ss = v
					apply()
				end,
				onCommit = commit,
			})
			valFrame = self:_slider(box, 3, {
				name = "Brightness", value = vv, min = 0, max = 1, step = 0.01, format = pct,
				position = UDim2.fromOffset(3, ROW_H + 4 + 116),
				gradient = ColorSequence.new(Color3.new(0, 0, 0), Color3.fromHSV(hh, ss, 1)),
				onChange = function(v)
					vv = v
					apply()
				end,
				onCommit = commit,
			})
		end

	elseif k == "swatches" then
		local box = self:_row(scroll, o, 64, false)
		create("TextLabel", {
			Position = UDim2.fromOffset(14, 6), Size = UDim2.new(1, -28, 0, 20), BackgroundTransparency = 1, Text = el.Name,
			TextColor3 = Theme.Text, Font = Theme.Font, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, Parent = box,
		})
		for i, opt in ipairs(el.Options) do
			local c = opt.Color
			local selected = el.Value ~= nil and math.abs(el.Value.R - c.R) < 0.01 and math.abs(el.Value.G - c.G) < 0.01
				and math.abs(el.Value.B - c.B) < 0.01
			local sw = create("TextButton", {
				Position = UDim2.fromOffset(14 + (i - 1) * 36, 32), Size = UDim2.fromOffset(26, 26), BackgroundColor3 = c,
				AutoButtonColor = false, Text = "", BorderSizePixel = 0, Parent = box,
			}, {
				corner(UDim.new(1, 0)),
				stroke(selected and 0 or 0.7, selected and 2.5 or 1, Color3.new(1, 1, 1)),
			})
			interactive(sw, 0, 0.12, 0.9)
			sw.Activated:Connect(function() el:Set(c, true) end)
		end

	elseif k == "label" then
		local lbl = create("TextLabel", {
			LayoutOrder = o, Size = UDim2.new(1, -6, 0, 24), BackgroundTransparency = 1, Text = el.Text,
			TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd, Parent = scroll,
		}, { create("UIPadding", { PaddingLeft = UDim.new(0, 8) }) })
		trackLive(el, lbl, false)

	elseif k == "paragraph" then
		local blockFrame, blockBody, blockH = self:_textBlock(scroll, o, el.Title, el.Text, width)
		trackLive(el, blockBody or blockFrame, true, width, blockH)

	elseif k == "section" then
		create("TextLabel", {
			LayoutOrder = o, Size = UDim2.new(1, -6, 0, 26), BackgroundTransparency = 1, Text = el.Name:upper(),
			TextColor3 = Theme.SubText, Font = Theme.FontBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Bottom, Parent = scroll,
		}, { create("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingBottom = UDim.new(0, 2) }) })

	elseif k == "divider" then
		create("Frame", {
			LayoutOrder = o, Size = UDim2.new(1, -6, 0, 1), BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 0.9, BorderSizePixel = 0, Parent = scroll,
		})
	end
end

-- scroll positions that have to survive a rebuild (see _rebuild): taken by the first render of the same key
function RailUI:_takeKeep(key)
	local k = self._keepScroll
	if not k then return nil end
	local v = k[key]
	k[key] = nil
	return v
end

function RailUI:_applyKeep(scroll, v)
	task.spawn(function()
		for _ = 1, 3 do RunService.Heartbeat:Wait() end -- canvas size has to settle first
		if scroll.Parent then scroll.CanvasPosition = v end
	end)
end

-- renders a feature page into a ScrollingFrame that owns a UIListLayout
-- ctx: width (px of the scroll), title (big title row, used by the main window), key (scroll restore after a rebuild),
--      bare (only the elements), noPin (no "Pin to bar" row: feature windows have a Pin button in the header)
function RailUI:_renderPage(scroll, feat, ctx)
	ctx = ctx or {}
	local width = ctx.width or 318
	local T = self:_t()
	-- same feature -> keep the scroll position, another feature -> start at the top
	local sameFeature = scroll:GetAttribute("RailFeat") == feat.Id
	scroll:SetAttribute("RailFeat", feat.Id)
	local keepPos = holdScroll(scroll)
	local pend = ctx.key and self:_takeKeep(ctx.key) -- scroll position that survives a rebuild
	for _, c in ipairs(scroll:GetChildren()) do
		if c:IsA("GuiObject") then c:Destroy() end
	end
	local order = 0
	local function nxt()
		order += 1
		return order
	end

	if ctx.bare then -- grip menu: just the elements
		for _, el in ipairs(feat.Elements) do
			self:_renderElement(scroll, nxt(), el, width)
		end
		releaseScroll(scroll, sameFeature and keepPos or Vector2.zero)
		if pend then self:_applyKeep(scroll, pend) end
		return
	end

	if ctx.title then
		-- heading + pin toggle directly next to it (replaces the "Pin to bar" row)
		local row = create("Frame", {
			LayoutOrder = nxt(), Size = UDim2.new(1, -6, 0, 30), BackgroundTransparency = 1, Parent = scroll,
		})
		local pinW = 90
		local labelW = math.clamp(textWidth(feat.Name, 18, Theme.FontBold) + 8, 40, math.max(width - 6 - pinW - 14, 40))
		create("TextLabel", {
			Position = UDim2.fromOffset(6, 0), Size = UDim2.fromOffset(labelW, 30), BackgroundTransparency = 1,
			Text = feat.Name, TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = 18,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = row,
		})
		-- right edge of the row: the switch sits at the same x as the switches of all other rows
		local pinBtn = create("TextButton", {
			AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 3), Size = UDim2.fromOffset(pinW, 24),
			BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Parent = row,
		})
		create("TextLabel", {
			Position = UDim2.fromOffset(0, 0), Size = UDim2.fromOffset(pinW - 12 - 40 - 8, 24), BackgroundTransparency = 1,
			Text = T.pin, TextColor3 = Theme.SubText, Font = Theme.FontBold, TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Right, Parent = pinBtn,
		})
		self:_switch(pinBtn, "pin:" .. feat.Id, self:IsPinned(feat.Id))
		pinBtn.Activated:Connect(function() self:SetPinned(feat.Id, not self:IsPinned(feat.Id)) end)
	end
	if feat.Description and feat.Description ~= "" then
		self:_textBlock(scroll, nxt(), nil, feat.Description, width)
	end

	-- master control
	if feat.Type == "toggle" then
		local row = self:_row(scroll, nxt(), ROW_H, true)
		self:_regAnchor("feat:" .. feat.Id, row)
		rowText(row, T.enabled, 70)
		self:_switch(row, "feat:" .. feat.Id, feat.State)
		row.Activated:Connect(function() self:Trigger(feat.Id) end)
	elseif feat.Type == "button" then
		local row = self:_row(scroll, nxt(), ROW_H, true)
		rowText(row, T.runFeature, 90)
		rightText(row, T.run)
		row.Activated:Connect(function() self:Trigger(feat.Id) end)
	end
	if feat.Type ~= "page" then
		self:_keyRow(scroll, nxt(), T.keybind, self.FeatureKeys[feat.Id], feat,
			function(key) self:SetFeatureKey(feat.Id, key) end)
	end
	if not ctx.noPin and not ctx.title then
		local pinRow = self:_row(scroll, nxt(), ROW_H, true)
		rowText(pinRow, T.pinToBar, 70)
		self:_switch(pinRow, "pin:" .. feat.Id, self:IsPinned(feat.Id))
		pinRow.Activated:Connect(function() self:SetPinned(feat.Id, not self:IsPinned(feat.Id)) end)
	end

	if #feat.Elements > 0 then
		create("TextLabel", {
			LayoutOrder = nxt(), Size = UDim2.new(1, -6, 0, 26), BackgroundTransparency = 1, Text = T.options,
			TextColor3 = Theme.SubText, Font = Theme.FontBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Bottom, Parent = scroll,
		}, { create("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingBottom = UDim.new(0, 2) }) })
		for _, el in ipairs(feat.Elements) do
			self:_renderElement(scroll, nxt(), el, width)
		end
	end
	releaseScroll(scroll, sameFeature and keepPos or Vector2.zero)
	if pend then self:_applyKeep(scroll, pend) end
end

function RailUI:_fireBinds(key)
	for _, id in ipairs(self.FeatureOrder) do
		local f = self.Features[id]
		if f.Type ~= "page" and self.FeatureKeys[id] == key then self:Trigger(id) end
		for _, el in ipairs(f.Elements) do
			if el.Kind == "keybind" and el.Value == key then fireCallback(el.Callback, key) end
		end
	end
end

--// configs ---------------------------------------------------------------------------
local CONFIG_DIR = "RailHub/configs"

local function encodeValue(v)
	if v == nil then return { __t = "nil" } end
	if typeof(v) == "Color3" then return { __t = "color", r = v.R, g = v.G, b = v.B } end
	if typeof(v) == "EnumItem" then return { __t = "key", name = v.Name } end
	return v
end

local function decodeValue(v)
	if type(v) == "table" then
		if v.__t == "color" then return Color3.new(v.r, v.g, v.b) end
		if v.__t == "key" then
			local ok, key = pcall(function() return Enum.KeyCode[v.name] end)
			return ok and key or nil
		end
		if v.__t == "nil" then return nil end
	end
	return v
end

local function cleanName(name)
	local clean = (tostring(name or ""):gsub("[^%w _%-]", ""))
	clean = (clean:gsub("^%s+", ""):gsub("%s+$", ""))
	return clean
end

function RailUI:_cfgPath(name)
	return CONFIG_DIR .. "/" .. name .. ".json"
end

function RailUI:_snapshot()
	local data = { version = 1, flags = {}, features = {}, keys = {} }
	for flag, el in pairs(self._flagEls) do data.flags[flag] = encodeValue(el.Value) end
	for _, id in ipairs(self.FeatureOrder) do
		local f = self.Features[id]
		if not f.Internal then
			if f.Type == "toggle" then data.features[id] = f.State end
			if f.Type ~= "page" then data.keys[id] = encodeValue(self.FeatureKeys[id]) end
		end
	end
	return data
end

function RailUI:_applySnapshot(data)
	if type(data) ~= "table" then return false end
	for flag, raw in pairs(data.flags or {}) do
		local el = self._flagEls[flag]
		if el then el:Set(decodeValue(raw)) end
	end
	for id, state in pairs(data.features or {}) do
		if self.Features[id] then self:SetFeature(id, state == true) end
	end
	for id, raw in pairs(data.keys or {}) do
		if self.Features[id] then self.FeatureKeys[id] = decodeValue(raw) end
	end
	self:_refreshAll()
	return true
end

function RailUI:ListConfigs()
	local out = {}
	pcall(function()
		if typeof(listfiles) ~= "function" or typeof(isfolder) ~= "function" or not isfolder(CONFIG_DIR) then return end
		for _, path in ipairs(listfiles(CONFIG_DIR)) do
			local name = tostring(path):match("([^/\\]+)%.json$")
			if name then table.insert(out, name) end
		end
	end)
	table.sort(out)
	return out
end

function RailUI:SaveConfig(name)
	name = cleanName(name)
	if name == "" then return false, "invalid name" end
	local ok, err = pcall(function()
		if typeof(writefile) ~= "function" then error("writefile not available") end
		if typeof(isfolder) == "function" and typeof(makefolder) == "function" then
			if not isfolder("RailHub") then makefolder("RailHub") end
			if not isfolder(CONFIG_DIR) then makefolder(CONFIG_DIR) end
		end
		writefile(self:_cfgPath(name), HttpService:JSONEncode(self:_snapshot()))
	end)
	return ok, ok and nil or tostring(err)
end

function RailUI:LoadConfig(name)
	name = cleanName(name)
	if name == "" then return false, "invalid name" end
	local ok, data = pcall(function()
		return HttpService:JSONDecode(readfile(self:_cfgPath(name)))
	end)
	if not ok then return false, tostring(data) end
	return self:_applySnapshot(data)
end

function RailUI:DeleteConfig(name)
	name = cleanName(name)
	local ok = pcall(function() delfile(self:_cfgPath(name)) end)
	if ok and self.Autoload == name then self:SetAutoload(nil) end
	return ok
end

function RailUI:SetAutoload(name)
	self.Autoload = name and cleanName(name) or nil
	if self.Autoload == "" then self.Autoload = nil end
	self:_save()
end

-- call once after your hub registered its features
function RailUI:LoadAutoConfig()
	if not self.Autoload then return false end
	local ok = self:LoadConfig(self.Autoload)
	if ok then self:Notify({ Title = "Config", Content = "Loaded \"" .. self.Autoload .. "\"", Type = "success" }) end
	return ok
end

--// notifications -------------------------------------------------------------------------
local TOAST_COLORS = {
	info = Theme.Accent, success = Color3.fromRGB(80, 200, 120), warn = Color3.fromRGB(240, 180, 60),
	error = Theme.Danger,
}

function RailUI:_layoutToasts()
	local y = -16
	for i = #self._toasts, 1, -1 do
		local t = self._toasts[i]
		TweenService:Create(t.frame, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
			{ Position = UDim2.new(0.5, 0, 1, y) }):Play()
		y -= t.h + 8
	end
end

function RailUI:_dismissToast(t)
	if t.gone then return end
	t.gone = true
	local idx = table.find(self._toasts, t)
	if idx then table.remove(self._toasts, idx) end
	self:_layoutToasts()
	tween(t.scale, { Scale = 0.85 }, 0.18)
	TweenService:Create(t.frame, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
		{ Position = UDim2.new(0.5, 0, 1, t.frame.Position.Y.Offset + 40) }):Play()
	task.delay(0.22, function() t.frame:Destroy() end)
end

-- o: string | { Title, Content, Type = "info"|"success"|"warn"|"error", Duration = 4 (0 = until clicked) }
function RailUI:Notify(o)
	if self._destroyed then return end
	if type(o) == "string" then o = { Content = o } end
	o = o or {}
	local title, content = tostring(o.Title or ""), tostring(o.Content or "")
	local kind = o.Type or "info"
	local color = (kind == "info" and Theme.Accent) or TOAST_COLORS[kind] or Theme.Accent
	local width = 280
	local th = title ~= "" and 18 or 0
	local bh = content ~= "" and textHeight(content, 13, Theme.Font, width - 40) or 0
	local height = 14 + th + ((th > 0 and bh > 0) and 4 or 0) + bh + 14

	local frame = create("TextButton", {
		Size = UDim2.fromOffset(width, height), AnchorPoint = Vector2.new(0.5, 1),
		Position = UDim2.new(0.5, 0, 1, height + 40), BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
		Parent = self.ToastHost,
	})
	glassLayer(frame, 16, { transparency = Theme.GlassTransparency - 0.2, blur = true })
	local scale = create("UIScale", { Scale = 0.9, Parent = frame })
	tween(scale, { Scale = 1 }, 0.2)
	create("Frame", {
		Position = UDim2.fromOffset(10, 10), Size = UDim2.fromOffset(3, height - 20), BackgroundColor3 = color,
		BorderSizePixel = 0, ZIndex = 3, Parent = frame,
	}, { corner(UDim.new(1, 0)) })
	local y = 14
	if th > 0 then
		create("TextLabel", {
			Position = UDim2.fromOffset(24, y), Size = UDim2.new(1, -40, 0, 18), BackgroundTransparency = 1, Text = title,
			TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3, Parent = frame,
		})
		y += th + 4
	end
	if bh > 0 then
		create("TextLabel", {
			Position = UDim2.fromOffset(24, y), Size = UDim2.new(1, -40, 0, bh), BackgroundTransparency = 1, Text = content,
			TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 13, TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 3, Parent = frame,
		})
	end

	local t = { frame = frame, scale = scale, h = height }
	table.insert(self._toasts, t)
	self:_layoutToasts()
	frame.Activated:Connect(function() self:_dismissToast(t) end)
	local duration = o.Duration or 4
	if duration > 0 then
		task.delay(duration, function()
			if not self._destroyed then self:_dismissToast(t) end
		end)
	end
end

--// main window (Home) ----------------------------------------------------------------------
function RailUI:_sidebarWidth()
	if self.TabView == 1 then return 52 end
	if self.TabView == 2 then return 168 end
	return 0
end

function RailUI:_buildMain()
	local sc = self:_screen()
	local maxW, maxH = sc.X - 24, sc.Y - 24
	local w = math.floor(math.clamp(self.MainSize and self.MainSize.X or 560, math.min(460, maxW), maxW))
	local h = math.floor(math.clamp(self.MainSize and self.MainSize.Y or 320, math.min(240, maxH), maxH))
	-- CanvasGroup: GroupTransparency fades the whole window (glass + content) for the open/close animation
	local main = create("CanvasGroup", {
		Name = "Main", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(w, h), BackgroundTransparency = 1, Visible = false, ZIndex = 5, Parent = self.Gui,
	})
	glassLayer(main, 24, { transparency = Theme.GlassTransparency - 0.17 })
	local scale = create("UIScale", { Scale = 1, Parent = main })
	-- W = current width (narrower while a feature window is attached), BaseW = the size the user chose,
	-- Rest = resting position (the open/close animation moves the frame away from it and back)
	local M = {
		Frame = main, Scale = scale, W = w, H = h, BaseW = w, ContentW = w - 204, Narrow = false, NarrowW = self.MainNarrowW,
		Rest = UDim2.fromScale(0.5, 0.5),
	}
	self.Main = M

	-- header = drag handle: script name + footer top left, view button, search next to the close button
	local header = create("TextButton", {
		Name = "Header", Size = UDim2.new(1, 0, 0, 52), BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
		ZIndex = 2, Parent = main,
	})
	M.Title = create("TextLabel", {
		Position = UDim2.fromOffset(18, 8), Size = UDim2.fromOffset(200, 20), BackgroundTransparency = 1, Text = "",
		TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3, Parent = main,
	})
	M.Footer = create("TextLabel", {
		Position = UDim2.fromOffset(18, 29), Size = UDim2.fromOffset(200, 14), BackgroundTransparency = 1, Text = "",
		TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3, Parent = main,
	})

	-- tab view: icons only -> icons + names -> features only (grid, 4 per row)
	M.ModeBtn = create("TextButton", {
		Name = "ViewMode", Size = UDim2.fromOffset(30, 30), Position = UDim2.fromOffset(180, 11), AutoButtonColor = false,
		Text = "", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 3,
		Parent = main,
	}, { corner(UDim.new(1, 0)), stroke(0.86) })
	M.ModeIcon = iconHolder(M.ModeBtn)
	interactive(M.ModeBtn, 0.9, 0.8, 0.92)
	M.ModeBtn.Activated:Connect(function() self:SetTabView(self.TabView % 3 + 1) end)

	local close = self:_iconButton(main, UDim2.fromOffset(30, 30), Icons.Close, 0, UDim.new(1, 0), 1)
	close.AnchorPoint = Vector2.new(1, 0)
	close.Position = UDim2.new(1, -12, 0, 11)
	close.ZIndex = 3
	close.Activated:Connect(function() self:CloseMain() end)
	create("Frame", {
		Position = UDim2.fromOffset(12, 52), Size = UDim2.new(1, -24, 0, 1), BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 2, Parent = main,
	})

	-- search: right next to the close button (anchored to the right edge, width in _layoutMainHeader)
	M.SearchFrame = create("Frame", {
		AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -50, 0, 11), Size = UDim2.fromOffset(200, 30),
		BackgroundColor3 = Theme.Inset, BackgroundTransparency = Theme.InsetTransparency, BorderSizePixel = 0,
		ZIndex = 3, Parent = main,
	}, { corner(15), stroke(0.9) })
	local sIcon = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(15, 15), Size = UDim2.fromOffset(20, 20),
		BackgroundTransparency = 1, ZIndex = 4, Parent = M.SearchFrame,
	})
	Icons.Search(sIcon, Theme.Text)
	M.Search = create("TextBox", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
		Text = "", PlaceholderText = self:_t().searchFeatures, PlaceholderColor3 = Color3.fromRGB(205, 209, 224),
		TextColor3 = Theme.Text, Font = Theme.Font, TextSize = 13, ClearTextOnFocus = false,
		TextXAlignment = Enum.TextXAlignment.Left, ClipsDescendants = true, ZIndex = 4, Parent = M.SearchFrame,
	}, {
		create("UIPadding", { PaddingLeft = UDim.new(0, 34), PaddingRight = UDim.new(0, 8) }),
	})
	-- narrow window (feature window attached): only the magnifier, grows while it is focused / has text
	M.Search.Focused:Connect(function()
		M.SearchFocus = true
		self:_layoutMainHeader()
	end)
	M.Search.FocusLost:Connect(function()
		M.SearchFocus = false
		self:_layoutMainHeader()
	end)
	M.Search:GetPropertyChangedSignal("Text"):Connect(function()
		self:_layoutMainHeader()
		self:_refreshMain()
	end)

	local drag
	header.InputBegan:Connect(function(input)
		if not isPress(input) or drag then return end
		drag = {
			input = input, start = Vector2.new(input.Position.X, input.Position.Y),
			ox = main.Position.X.Offset, oy = main.Position.Y.Offset,
		}
		M.Dragging = true
	end)
	table.insert(self._conns, UserInputService.InputChanged:Connect(function(input)
		if not drag then return end
		if input ~= drag.input and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local d = Vector2.new(input.Position.X, input.Position.Y) - drag.start
		local s2 = self:_screen()
		local mx, my = math.max((s2.X - M.W) / 2, 0), math.max((s2.Y - M.H) / 2, 0)
		local px = math.clamp(drag.ox + d.X, -mx, mx)
		local aw = self:_fwAttached()
		if aw then
			-- room for the attached window on one side; in the gap between both sides main stops at the nearer one
			local left = s2.X / 2 + px - M.W / 2
			local maxR = s2.X - 6 - (M.W + 10 + aw.W) -- window right of main
			local minL = 6 + aw.W + 10 -- window left of main
			local canR, canL = maxR >= 0, minL <= s2.X - M.W
			if not ((canR and left <= maxR) or (canL and left >= minL)) then
				if canR and (not canL or left - maxR <= minL - left) then left = maxR elseif canL then left = minL end
				px = left + M.W / 2 - s2.X / 2
			end
		end
		main.Position = UDim2.new(0.5, px, 0.5, math.clamp(drag.oy + d.Y, -my, my))
		M.Rest = main.Position
		self:_placeAttached() -- the attached feature window follows
	end))
	table.insert(self._conns, UserInputService.InputEnded:Connect(function(input)
		if not drag then return end
		if input == drag.input or (input.UserInputType == Enum.UserInputType.MouseButton1
			and drag.input.UserInputType == Enum.UserInputType.MouseButton1) then
			drag = nil
			M.Dragging = false
		end
	end))

	-- sidebar (views 1 + 2): feature list grouped by category
	M.List = create("ScrollingFrame", {
		Position = UDim2.fromOffset(12, 60), Size = UDim2.new(0, 168, 1, -72), BackgroundTransparency = 1,
		BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageTransparency = 0.6,
		CanvasSize = UDim2.new(), ZIndex = 2, Parent = main,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }),
		create("UIPadding", { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2), PaddingLeft = UDim.new(0, 2) }),
	})
	bindCanvas(M.List)
	fadeScroll(M.List)

	M.VLine = create("Frame", {
		Position = UDim2.fromOffset(186, 60), Size = UDim2.new(0, 1, 1, -72), BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 2, Parent = main,
	})

	-- content: the selected feature's page
	M.Content = create("ScrollingFrame", {
		Position = UDim2.fromOffset(194, 60), Size = UDim2.new(1, -204, 1, -72), BackgroundTransparency = 1,
		BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = Color3.new(1, 1, 1),
		ScrollBarImageTransparency = 0.6, CanvasSize = UDim2.new(), ZIndex = 2, Parent = main,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
		create("UIPadding", { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2), PaddingLeft = UDim.new(0, 2) }),
	})
	bindCanvas(M.Content)
	fadeScroll(M.Content)

	-- features only (view 3): all features as tiles, 4 per row (2 while a feature window is attached)
	M.Grid = create("ScrollingFrame", {
		Position = UDim2.fromOffset(12, 60), Size = UDim2.new(1, -24, 1, -72), BackgroundTransparency = 1,
		BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = Color3.new(1, 1, 1),
		ScrollBarImageTransparency = 0.6, CanvasSize = UDim2.new(), Visible = false, ZIndex = 2, Parent = main,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
		create("UIPadding", {
			PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4),
		}),
	})
	bindCanvas(M.Grid)
	fadeScroll(M.Grid)

	-- resize grip (bottom right): the window is center-anchored, so the position follows to keep the top-left corner.
	-- hidden while the window is narrow (a feature window is attached)
	local grip = create("TextButton", {
		Name = "Resize", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -6, 1, -6), Size = UDim2.fromOffset(24, 24),
		BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 6, Parent = main,
	})
	M.Grip = grip
	Icons.ResizeGrip(iconHolder(grip), Theme.SubText)
	interactive(grip, 1, 1, 0.9)
	local rs
	grip.InputBegan:Connect(function(input)
		if not isPress(input) or rs or drag then return end
		rs = {
			input = input, start = Vector2.new(input.Position.X, input.Position.Y), w = M.W + (M.Squeeze or 0), h = M.H,
			ox = main.Position.X.Offset, oy = main.Position.Y.Offset, narrow = M.Narrow,
		}
		M.Resizing = true
		M.Squeeze = 0
		if rs.narrow then
			-- a feature window is attached: only the main window changes. the window keeps the height it has now
			-- (it would follow the main window height otherwise); its width does not depend on the narrow width
			local aw = self:_fwAttached()
			if aw then aw.UserH = aw.UserH or aw.Height() end
		end
	end)
	table.insert(self._conns, UserInputService.InputChanged:Connect(function(input)
		if not rs then return end
		if input ~= rs.input and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local d = Vector2.new(input.Position.X, input.Position.Y) - rs.start
		local s2 = self:_screen()
		local aw = rs.narrow and self:_fwAttached() or nil
		local minW, maxW = math.min(460, s2.X - 24), s2.X - 24
		if rs.narrow then
			-- narrow: from 2 columns up to what is left next to the feature window
			minW = gridWidth(2)
			maxW = s2.X - 12 - 10 - (aw and aw.W or self:_fwWidth())
		end
		local nw = math.clamp(rs.w + d.X, math.min(minW, maxW), math.max(maxW, 1))
		local nh = math.clamp(rs.h + d.Y, math.min(240, s2.Y - 24), math.max(s2.Y - 24, 1))
		local px = rs.ox + (nw - rs.w) / 2
		local py = rs.oy + (nh - rs.h) / 2
		if aw then
			-- main window + attached window stay on the screen: the main window keeps its side of the pair
			local left = s2.X / 2 + px - nw / 2
			if aw.Side == 1 then
				left = math.clamp(left, 6, math.max(s2.X - 6 - (nw + 10 + aw.W), 6))
			else
				left = math.clamp(left, 6 + aw.W + 10, math.max(s2.X - 6 - nw, 6 + aw.W + 10))
			end
			px = left + nw / 2 - s2.X / 2
		end
		local mx, my = math.max((s2.X - nw) / 2, 0), math.max((s2.Y - nh) / 2, 0)
		M.W, M.H = nw, nh
		if rs.narrow then M.NarrowW = nw else M.BaseW = nw end -- BaseW drives the feature window width: untouched while narrow
		main.Size = UDim2.fromOffset(nw, nh)
		main.Position = UDim2.new(0.5, math.clamp(px, -mx, mx), 0.5, math.clamp(py, -my, my))
		M.Rest = main.Position
		self:_layoutMain()
		if aw then self:_placeAttached() end
	end))
	table.insert(self._conns, UserInputService.InputEnded:Connect(function(input)
		if not rs then return end
		if input == rs.input or (input.UserInputType == Enum.UserInputType.MouseButton1
			and rs.input.UserInputType == Enum.UserInputType.MouseButton1) then
			rs = nil
			M.Resizing = false
			self.MainSize = Vector2.new(M.BaseW, M.H)
			self.MainNarrowW = M.NarrowW
			self:_saveSoon()
			self:_refreshMain() -- text blocks / grid re-measure for the new width
		end
	end))

	self:_layoutMain()
end

-- positions of sidebar / page / grid for the current tab view
function RailUI:_layoutMain()
	local M = self.Main
	if not M then return end
	local sb = self:_sidebarWidth()
	local showSidebar = self.TabView ~= 3
	local showGrid = self.TabView == 3
	local cl = showSidebar and (sb + 26) or 12
	M.List.Visible = showSidebar
	M.VLine.Visible = showSidebar
	M.List.Size = UDim2.new(0, sb, 1, -72)
	M.VLine.Position = UDim2.fromOffset(sb + 18, 60)
	M.Content.Visible = not showGrid
	M.Content.Position = UDim2.fromOffset(cl, 60)
	M.Content.Size = UDim2.new(1, -(cl + 10), 1, -72)
	M.ContentW = M.W - cl - 10
	M.Grid.Visible = showGrid
	self:_refreshModeIcon()
	self:_layoutMainHeader()
end

function RailUI:_refreshModeIcon()
	local M = self.Main
	if not M then return end
	for _, c in ipairs(M.ModeIcon:GetChildren()) do c:Destroy() end
	local draw = Icons.ViewList
	if self.TabView == 1 then draw = Icons.ViewIcons elseif self.TabView == 3 then draw = TabIcons.Grid end
	draw(M.ModeIcon, Theme.Text)
end

-- title / footer texts, view button and the search next to the close button (as wide as the page below it)
function RailUI:_layoutMainHeader()
	local M = self.Main
	if not M then return end
	local title = self.Title or self:_t().mainTitle
	local footer = self.Footer or ""
	local tw = math.max(textWidth(title, 16, Theme.FontBold), textWidth(footer, 11, Theme.Font))
	M.Title.Text = title
	M.Footer.Text = footer
	M.Title.Size = UDim2.fromOffset(tw + 6, 20)
	M.Footer.Size = UDim2.fromOffset(tw + 6, 14)
	local x = 18 + tw + 14
	M.ModeBtn.Position = UDim2.fromOffset(x, 11)
	local leftBound = x + 30 + 10
	local right = M.W - 50 -- directly left of the close button
	local contentLeft = (self.TabView ~= 3) and (self:_sidebarWidth() + 26) or 12
	local left = math.max(contentLeft, leftBound)
	local full = math.clamp(right - left, 80, 460)
	local collapsed = M.Narrow and not M.SearchFocus and M.Search.Text == ""
	if M.Narrow and not collapsed then full = math.clamp(right - 12, 80, 460) end -- focused: grows over the title
	local size = UDim2.fromOffset(collapsed and 30 or full, 30)
	local state = collapsed and "icon" or "full"
	if M._searchState ~= nil and M._searchState ~= state then
		tweenEx(M.SearchFrame, { Size = size }, 0.2)
	else
		M.SearchFrame.Size = size
	end
	M._searchState = state
	M.SearchFrame.ZIndex = collapsed and 3 or 7
	M.Search.PlaceholderText = collapsed and "" or self:_t().searchFeatures
	-- the expanded search grows over the title / footer / view button: they fade out while it covers them instead of
	-- showing through the glass, and the field gets (nearly) opaque
	local covers = (not collapsed) and (right - full) < (leftBound - 1)
	if M._covers ~= covers then
		M._covers = covers
		local tt = covers and 1 or 0
		tweenEx(M.Title, { TextTransparency = tt }, 0.18)
		tweenEx(M.Footer, { TextTransparency = tt }, 0.18)
		M.ModeBtn.Visible = not covers
		tweenEx(M.SearchFrame, { BackgroundTransparency = covers and 0.12 or Theme.InsetTransparency }, 0.18)
	end
end

function RailUI:SetTitle(text)
	self.Title = text ~= nil and tostring(text) or nil
	self:_layoutMainHeader()
end

function RailUI:SetFooter(text)
	self.Footer = text ~= nil and tostring(text) or ""
	self:_layoutMainHeader()
end

-- 1 = icons only, 2 = icons + names, 3 = features only (grid, 4 tiles per row; a tile opens a feature window)
function RailUI:SetTabView(n)
	n = math.floor(tonumber(n) or 2)
	if n < 1 or n > 3 then return end
	self.TabView = n
	local M = self.Main
	if M then
		M.Narrow = nil -- the narrow width depends on the view: compute it again
		if n ~= 3 then -- attached feature windows only exist in the features-only view (custom windows stay)
			for _, w in ipairs(table.clone(self._fws)) do
				if w.Attached and not w.Custom then self:_closeWindow(w) end
			end
		end
		self:_syncNarrow()
		self:_layoutMain()
		self:_refreshMain()
	end
	self:_saveSoon()
end

function RailUI:GetTabView()
	return self.TabView
end

-- features grouped by category, user categories first, internal ones (Settings) last
function RailUI:_groupedFeatures(q)
	local groups, order = {}, {}
	local igroups, iorder = {}, {}
	for _, id in ipairs(self.FeatureOrder) do
		local f = self.Features[id]
		if matchScore(f, q) then
			local g, o = groups, order
			if f.Internal then g, o = igroups, iorder end
			if not g[f.Category] then
				g[f.Category] = {}
				table.insert(o, f.Category)
			end
			table.insert(g[f.Category], f)
		end
	end
	local result = {}
	for _, c in ipairs(order) do table.insert(result, { cat = c, features = groups[c] }) end
	for _, c in ipairs(iorder) do table.insert(result, { cat = c, features = igroups[c] }) end
	return result
end

function RailUI:_featureIcon(parent, f, color, position)
	local holder = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = position, Size = UDim2.fromOffset(20, 20),
		BackgroundTransparency = 1, Parent = parent,
	})
	pickTabIcon(f.Name .. " " .. f.Category, f.Name, f.Icon or self._tabIcons[f.Id])(holder, color)
	return holder
end

-- category heading, used by all three tab views: small text, thin line, fold arrow on the right.
-- opts: first (no gap above), compact (icons-only sidebar: tiny text + arrow, line underneath), inset (width offset),
--       maxText (widest the text may get), collapsed, searching (search text: everything open, no arrow)
function RailUI:_catHeader(parent, order, cat, opts)
	local compact = opts.compact == true
	local h = opts.first and 22 or 30 -- the extra 8 px are the gap above a group
	local size = compact and 9 or 10
	local btn = create("TextButton", {
		Name = "CatHeader", LayoutOrder = order, Size = UDim2.new(1, opts.inset or 0, 0, h), BackgroundTransparency = 1,
		Text = "", AutoButtonColor = false, Parent = parent,
	})
	local text = cat:upper()
	local label
	if compact then
		label = create("TextLabel", {
			Position = UDim2.fromOffset(4, 0), Size = UDim2.new(1, -20, 1, 0), BackgroundTransparency = 1, Text = text,
			TextColor3 = Theme.SubText, Font = Theme.FontBold, TextSize = size, TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Bottom, TextTruncate = Enum.TextTruncate.AtEnd, Parent = btn,
		}, { create("UIPadding", { PaddingBottom = UDim.new(0, 3) }) })
		create("Frame", {
			Position = UDim2.new(0, 6, 1, -1), Size = UDim2.new(1, -16, 0, 1), BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 0.88, BorderSizePixel = 0, Parent = btn,
		})
	else
		local tw = math.min(textWidth(text, size, Theme.FontBold), opts.maxText or 400)
		label = create("TextLabel", {
			Position = UDim2.fromOffset(8, 0), Size = UDim2.new(0, tw, 1, 0), BackgroundTransparency = 1, Text = text,
			TextColor3 = Theme.SubText, Font = Theme.FontBold, TextSize = size, TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Bottom, TextTruncate = Enum.TextTruncate.AtEnd, Parent = btn,
		}, { create("UIPadding", { PaddingBottom = UDim.new(0, 2) }) })
		-- thin line from the end of the text up to the arrow
		local x = 8 + tw + 8
		create("Frame", {
			Position = UDim2.fromOffset(x, h - 8), Size = UDim2.new(1, -(x + 30), 0, 1), BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 0.88, BorderSizePixel = 0, Parent = btn,
		})
	end
	if not opts.searching then
		local holder = create("Frame", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, compact and 0 or -4, 0, h - 10), Size = UDim2.fromOffset(20, 20),
			BackgroundTransparency = 1, Parent = btn,
		})
		if compact then create("UIScale", { Scale = 0.7, Parent = holder }) end
		if opts.collapsed then Icons.ChevronRight(holder, Theme.SubText) else Icons.ChevronDown(holder, Theme.SubText) end
		btn.MouseEnter:Connect(function() label.TextColor3 = Theme.Text end)
		btn.MouseLeave:Connect(function() label.TextColor3 = Theme.SubText end)
		btn.Activated:Connect(function()
			self.CatCollapsed[cat] = (not opts.collapsed) or nil
			self:_saveSoon()
			self:_refreshMain()
		end)
	end
	return btn
end

function RailUI:_refreshMainList()
	local M = self.Main
	if not M or self.TabView == 3 then return end
	local keepPos = holdScroll(M.List)
	local pend = self:_takeKeep("main.list")
	for _, c in ipairs(M.List:GetChildren()) do
		if c:IsA("GuiObject") then c:Destroy() end
	end
	local q = (M.Search.Text:lower():gsub("^%s+", ""):gsub("%s+$", ""))
	local iconsOnly = self.TabView == 1
	local searching = q ~= ""
	local order = 0
	for gi, g in ipairs(self:_groupedFeatures(q)) do
		order += 1
		local collapsed = (not searching) and self.CatCollapsed[g.cat] == true
		self:_catHeader(M.List, order, g.cat, {
			first = gi == 1, compact = iconsOnly, inset = -4, maxText = 120, collapsed = collapsed, searching = searching,
		})
		for _, f in ipairs(collapsed and {} or g.features) do
			order += 1
			local selected = f.Id == self._mainFeature
			local lit = f.Type == "toggle" and f.State
			local btn = create("TextButton", {
				LayoutOrder = order, Size = UDim2.new(1, -4, 0, 34), AutoButtonColor = false, Text = "",
				BackgroundColor3 = selected and Theme.Accent or Theme.Item,
				BackgroundTransparency = selected and 0.7 or 0.95, BorderSizePixel = 0, Parent = M.List,
			}, { corner(12), stroke(selected and 0.6 or 0.94, 1, selected and Theme.Accent or Color3.new(1, 1, 1)) })
			if iconsOnly then
				self:_featureIcon(btn, f, Theme.Text, UDim2.new(0.5, 0, 0.5, 0))
			else
				self:_featureIcon(btn, f, Theme.Text, UDim2.new(0, 20, 0.5, 0))
				create("TextLabel", {
					Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -62, 1, 0), BackgroundTransparency = 1,
					Text = f.Name, TextColor3 = Theme.Text, Font = Theme.Font, TextSize = 13,
					TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = btn,
				})
			end
			if lit then
				create("Frame", {
					AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(7, 7), BackgroundColor3 = Theme.Accent,
					Position = iconsOnly and UDim2.new(1, -5, 0, 8) or UDim2.new(1, -12, 0.5, 0), BorderSizePixel = 0,
					Parent = btn,
				}, { corner(UDim.new(1, 0)) })
			end
			interactive(btn, selected and 0.7 or 0.95, selected and 0.62 or 0.88, 0.97)
			self:_regAnchor("feat:" .. f.Id, btn)
			btn.Activated:Connect(function()
				self._mainFeature = f.Id
				self:_refreshMain()
			end)
		end
	end
	if order == 0 then
		create("TextLabel", {
			Size = UDim2.new(1, -4, 0, 34), BackgroundTransparency = 1, Text = self:_t().noResults,
			TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 13, Parent = M.List,
		})
	end
	releaseScroll(M.List, keepPos)
	if pend then self:_applyKeep(M.List, pend) end
end

function RailUI:_refreshMainGrid()
	local M = self.Main
	if not M then return end
	local keepPos = holdScroll(M.Grid)
	local pend = self:_takeKeep("main.grid")
	for _, c in ipairs(M.Grid:GetChildren()) do
		if c:IsA("GuiObject") then c:Destroy() end
	end
	local q = (M.Search.Text:lower():gsub("^%s+", ""):gsub("%s+$", ""))
	local gap = GRID_GAP
	local cols = gridCols(M.W) -- proportional: a wider window shows more columns, the tiles keep their size
	local cw = math.max(math.floor((M.W - GRID_PAD - gap * (cols - 1)) / cols), 40)
	local order = 0
	local searching = q ~= ""
	for gi, g in ipairs(self:_groupedFeatures(q)) do
		order += 1
		local collapsed = (not searching) and self.CatCollapsed[g.cat] == true
		self:_catHeader(M.Grid, order, g.cat, { first = gi == 1, maxText = 400, collapsed = collapsed, searching = searching })
		if not collapsed then
			-- one grid per category under its heading (a UIGridLayout cannot hold full-width heading rows)
			order += 1
			local rows = math.ceil(#g.features / cols)
			local section = create("Frame", {
				Name = "CatGrid", LayoutOrder = order, Size = UDim2.new(1, 0, 0, rows * 86 + math.max(rows - 1, 0) * gap),
				BackgroundTransparency = 1, BorderSizePixel = 0, Parent = M.Grid,
			}, {
				create("UIGridLayout", {
					CellPadding = UDim2.fromOffset(gap, gap), CellSize = UDim2.fromOffset(cw, 86), SortOrder = Enum.SortOrder.LayoutOrder,
				}),
			})
			for i, f in ipairs(g.features) do
				local lit = f.Type == "toggle" and f.State
				local isOpen = self:_fwFor(f.Id) ~= nil -- its window is open: bold name
				local tile = create("TextButton", {
					LayoutOrder = i, AutoButtonColor = false, Text = "", BackgroundColor3 = Theme.Item,
					BackgroundTransparency = Theme.ItemTransparency, BorderSizePixel = 0, Parent = section,
				}, { corner(16), stroke(lit and 0.5 or 0.93, 1, lit and Theme.Accent or Color3.new(1, 1, 1)) })
				self:_featureIcon(tile, f, Theme.Text, UDim2.new(0.5, 0, 0, 30))
				create("TextLabel", {
					Position = UDim2.new(0, 6, 1, -32), Size = UDim2.new(1, -12, 0, 20), BackgroundTransparency = 1,
					Text = f.Name, TextColor3 = Theme.Text, Font = isOpen and Enum.Font.GothamBlack or Theme.Font, TextSize = 12,
					TextTruncate = Enum.TextTruncate.AtEnd, Parent = tile,
				})
				if lit then
					create("Frame", {
						AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 10), Size = UDim2.fromOffset(8, 8),
						BackgroundColor3 = Theme.Accent, BorderSizePixel = 0, Parent = tile,
					}, { corner(UDim.new(1, 0)) })
				end
				interactive(tile, Theme.ItemTransparency, Theme.ItemHover, 0.96)
				self:_regAnchor("feat:" .. f.Id, tile)
				tile.Activated:Connect(function()
					self._mainFeature = f.Id
					self:OpenFeatureWindow(f.Id)
				end)
			end
		end
	end
	if order == 0 then
		create("TextLabel", {
			LayoutOrder = 1, Size = UDim2.fromOffset(cw * 2, 34), BackgroundTransparency = 1, Text = self:_t().noResults,
			TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 13, Parent = M.Grid,
		})
	end
	releaseScroll(M.Grid, keepPos)
	if pend then self:_applyKeep(M.Grid, pend) end
end

function RailUI:_refreshMain()
	local M = self.Main
	if not M or not self._mainOpen then return end
	if self.TabView == 3 then
		self:_refreshMainGrid()
		return
	end
	self:_refreshMainList()
	local f = self.Features[self._mainFeature]
	if f then
		self:_renderPage(M.Content, f, { title = true, width = M.ContentW, key = "main.content" })
	else
		for _, c in ipairs(M.Content:GetChildren()) do
			if c:IsA("GuiObject") then c:Destroy() end
		end
	end
end

-- open: fades + scales in while gliding out of the bar's side. close: the same backwards.
-- noWindow: do not open a feature window for `id` (features-only view)
function RailUI:OpenMain(id, noWindow)
	if self._destroyed then return end
	if not self.Main then self:_buildMain() end
	if id and self.Features[id] then self._mainFeature = id end
	if not self._mainFeature or not self.Features[self._mainFeature] then
		for _, fid in ipairs(self.FeatureOrder) do
			if not self.Features[fid].Internal then
				self._mainFeature = fid
				break
			end
		end
		if not self._mainFeature then self._mainFeature = self.FeatureOrder[1] end
	end
	local M = self.Main
	self._mainOpen = true
	self._mainToken += 1
	self:_syncNarrow(true)
	self:_layoutMain()
	self:_applyBlur()
	self:_applyMainFaint()
	self:_applyRobloxUI()
	self:_setBarHidden(true)
	M.Frame.Visible = true
	if self._noIntro then
		M.Frame.GroupTransparency = 0
		M.Scale.Scale = 1
		M.Frame.Position = M.Rest
	else
		local sc = self:_screen()
		local up = (self._pos.Y + 22 * self:_k()) < sc.Y / 2
		local shift = up and -26 or 26
		M.Frame.GroupTransparency = 1
		M.Scale.Scale = 0.9
		M.Frame.Position = UDim2.new(M.Rest.X.Scale, M.Rest.X.Offset, M.Rest.Y.Scale, M.Rest.Y.Offset + shift)
		tweenEx(M.Frame, { GroupTransparency = 0 }, 0.22)
		tweenEx(M.Frame, { Position = M.Rest }, 0.38)
		tweenEx(M.Scale, { Scale = 1 }, 0.42, Enum.EasingStyle.Back)
	end
	self:_refreshMain()
	if id and not noWindow and self.TabView == 3 and self.Features[id] then self:OpenFeatureWindow(id) end
end

function RailUI:CloseMain()
	local M = self.Main
	if not M or not self._mainOpen then return end
	self._mainOpen = false
	self._mainToken += 1
	local token = self._mainToken
	self:_closeAttachedWindows(true) -- keepNarrow: the window stays narrow while it fades out
	self:_applyBlur()
	self:_applyMainFaint()
	self:_applyRobloxUI()
	self:_setBarHidden(false)
	local sc = self:_screen()
	local up = (self._pos.Y + 22 * self:_k()) < sc.Y / 2
	local shift = up and -26 or 26
	tweenEx(M.Frame, { GroupTransparency = 1 }, 0.2)
	tweenEx(M.Frame, { Position = UDim2.new(M.Rest.X.Scale, M.Rest.X.Offset, M.Rest.Y.Scale, M.Rest.Y.Offset + shift) },
		0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
	tweenEx(M.Scale, { Scale = 0.94 }, 0.24)
	task.delay(0.26, function()
		if self._destroyed or self._mainToken ~= token then return end
		M.Frame.Visible = false
		M.Frame.Position = M.Rest
		M.Scale.Scale = 1
		self:_syncNarrow(true)
	end)
end

-- hides the Roblox UI (core gui + top bar) while the MAIN window is open. feature windows do not count,
-- so detached windows never keep the Roblox UI hidden. restored on close / unload.
function RailUI:_applyRobloxUI()
	local want = (not self._destroyed) and self.HideRobloxUI and self._mainOpen
	if want and not self._rbx then
		local saved = { core = {}, topbar = nil, guis = {}, objs = {} }
		for _, t in ipairs(Enum.CoreGuiType:GetEnumItems()) do
			if t ~= Enum.CoreGuiType.All then
				local ok, on = pcall(function() return StarterGui:GetCoreGuiEnabled(t) end)
				if ok and on then table.insert(saved.core, t) end
			end
		end
		pcall(function() saved.topbar = StarterGui:GetCore("TopbarEnabled") end)
		local seen = {}
		local function consider(g)
			if g == self.Gui or tostring(g.Name):find("^RailUI_") or seen[g] then return end
			seen[g] = true
			if g:IsA("ScreenGui") then
				if g.Enabled then table.insert(saved.guis, g) end
			elseif g:IsA("GuiObject") then
				if g.Visible then table.insert(saved.objs, g) end
			end
		end
		-- the new top bar (logo, menu, ...) is its own ScreenGui: SetCoreGuiEnabled / TopbarEnabled leave it alone
		local coreGui
		pcall(function() coreGui = cloneref(game:GetService("CoreGui")) end)
		if coreGui then
			pcall(function()
				for _, g in ipairs(coreGui:GetChildren()) do
					local n = tostring(g.Name):lower()
					if n:find("topbar") or n:find("unibar") then consider(g) end
				end
			end)
			-- anything else with a button in the top strip of the screen (the Roblox logo, ...): hide the gui that holds it
			pcall(function()
				for _, g in ipairs(coreGui:GetChildren()) do
					if g:IsA("ScreenGui") and g.Enabled and g ~= self.Gui then
						for _, d in ipairs(g:GetDescendants()) do
							if d:IsA("GuiButton") and d.Visible and d.AbsoluteSize.X > 8 and d.AbsolutePosition.Y < 100
								and d.AbsolutePosition.Y + d.AbsoluteSize.Y < 150 then
								consider(g)
								break
							end
						end
					end
				end
			end)
			-- fallback: the frames that hold the logo / menu buttons
			pcall(function()
				for _, name in ipairs({ "UnibarLeftFrame", "UnibarRightFrame", "TopBarFrame" }) do
					local o = coreGui:FindFirstChild(name, true)
					if o then consider(o) end
				end
			end)
		end
		-- ScreenGuis of the game (its own top bar buttons: options, shop, ...); TouchGui (controls) stays
		pcall(function()
			local pg = Players.LocalPlayer and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
			if not pg then return end
			for _, g in ipairs(pg:GetChildren()) do
				if g.Name ~= "TouchGui" then consider(g) end
			end
		end)
		self._rbx = saved
		for _, t in ipairs(saved.core) do pcall(function() StarterGui:SetCoreGuiEnabled(t, false) end) end
		if saved.topbar ~= false then pcall(function() StarterGui:SetCore("TopbarEnabled", false) end) end
		self:_enforceRobloxUI()
	elseif not want and self._rbx then
		local saved = self._rbx
		self._rbx = nil
		for _, t in ipairs(saved.core) do pcall(function() StarterGui:SetCoreGuiEnabled(t, true) end) end
		if saved.topbar ~= false then pcall(function() StarterGui:SetCore("TopbarEnabled", true) end) end
		for _, g in ipairs(saved.guis) do
			pcall(function() if g.Parent then g.Enabled = true end end)
		end
		for _, o in ipairs(saved.objs) do
			pcall(function() if o.Parent then o.Visible = true end end)
		end
	end
end

-- every frame while hidden: the core scripts switch their guis back on from time to time
function RailUI:_enforceRobloxUI()
	local saved = self._rbx
	if not saved then return end
	for _, g in ipairs(saved.guis) do
		if g.Parent and g.Enabled then pcall(function() g.Enabled = false end) end
	end
	for _, o in ipairs(saved.objs) do
		if o.Parent and o.Visible then pcall(function() o.Visible = false end) end
	end
end

-- writes the names of the Roblox / game guis to RailHub/guis.txt (and prints them): if something stays visible
-- while the main window is open, the name of that gui is in there
function RailUI:DumpGuis()
	local lines = {}
	local function dump(root, label)
		if not root then return end
		table.insert(lines, "== " .. label)
		for _, g in ipairs(root:GetChildren()) do
			local extra = g:IsA("ScreenGui") and (" Enabled=" .. tostring(g.Enabled)) or ""
			table.insert(lines, "  " .. g.ClassName .. " " .. g.Name .. extra)
			local n = tostring(g.Name):lower()
			if n:find("topbar") or n:find("unibar") then
				for _, d in ipairs(g:GetDescendants()) do
					if d:IsA("GuiObject") and #lines < 600 then
						table.insert(lines, "      " .. d.ClassName .. " " .. d.Name .. " Visible=" .. tostring(d.Visible))
					end
				end
			end
		end
	end
	pcall(function() dump(cloneref(game:GetService("CoreGui")), "CoreGui") end)
	pcall(function()
		dump(Players.LocalPlayer and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"), "PlayerGui")
	end)
	local text = table.concat(lines, "\n")
	pcall(function()
		if typeof(writefile) ~= "function" then return end
		if typeof(isfolder) == "function" and typeof(makefolder) == "function" and not isfolder("RailHub") then
			makefolder("RailHub")
		end
		writefile("RailHub/guis.txt", text)
	end)
	print("[RailUI] GUI list:\n" .. text)
	self:Notify({ Title = "Roblox GUI list", Content = "Saved to RailHub/guis.txt (" .. #lines .. " lines)", Type = "success" })
end

function RailUI:SetHideRobloxUI(on)
	on = on ~= false
	self.HideRobloxUI = on
	self:_applyRobloxUI()
	if self._hideEl and self._hideEl.Value ~= on then self._hideEl:Set(on, true) end
	if self._popup == "pos" then self:_refreshPos() end
	self:_saveSoon()
end

function RailUI:ToggleMain()
	if self._mainOpen then self:CloseMain() else self:OpenMain() end
end

function RailUI:SetVisible(on)
	if self.Gui then self.Gui.Enabled = on ~= false end
end

function RailUI:IsVisible()
	return self.Gui ~= nil and self.Gui.Enabled
end

--// feature windows (features-only view) --------------------------------------------------------
-- a tile opens its feature in a window next to the main window. the main window gets narrower while such a window is
-- "attached". one attached window at a time; dragging a window detaches it for good (it stays until X, the main
-- window gets wide again). windows collapse to their header, and dragging can be switched off for all of them.

function RailUI:_fwAttached()
	for _, w in ipairs(self._fws) do
		if w.Attached and not w.Closing then return w end
	end
	return nil
end

function RailUI:_fwFor(id)
	for _, w in ipairs(self._fws) do
		if w.Id == id and not w.Closing then return w end
	end
	return nil
end

-- bring to front (list order = z order)
function RailUI:_fwFront(w)
	local idx = table.find(self._fws, w)
	if idx then table.remove(self._fws, idx) end
	table.insert(self._fws, w)
	for i, x in ipairs(self._fws) do x.Frame.ZIndex = math.min(6 + i, 45) end
end

-- feature window width: main window width / FW_RATIO, but usable (FW_MIN_W .. FW_MAX_W)
function RailUI:_fwWidth()
	local base = self.Main and self.Main.BaseW or 560
	return math.floor(math.clamp(base / FW_RATIO, FW_MIN_W, FW_MAX_W))
end

-- width of the attached window (custom windows bring their own)
function RailUI:_attW()
	local aw = self:_fwAttached()
	return aw and aw.W or self:_fwWidth()
end

-- width of the main window while a feature window is attached. default: one column less than the wide window (3 instead of
-- 2 where the wide one has 4); the user's own narrow width wins. in both cases it only gets smaller when the feature window
-- would not fit on the screen otherwise, down to 2 columns at worst
function RailUI:_narrowWidth()
	local M = self.Main
	local sc = self:_screen()
	local avail = math.floor(sc.X - 12 - 10 - self:_attW()) -- what is left for the main window next to the feature window
	if self.TabView ~= 3 then -- list views (custom window attached): only shrink as far as needed
		return math.floor(math.max(math.min(M.BaseW, avail), math.min(self:_sidebarWidth() + 220, M.BaseW)))
	end
	local want = M.NarrowW or gridWidth(math.max(gridCols(M.BaseW) - 1, 2))
	return math.floor(math.max(math.min(want, avail), math.min(gridWidth(2), M.BaseW)))
end

-- narrow <-> wide: the left edge stays where it is (clamped so main + window stay on screen)
function RailUI:_setNarrow(on, instant)
	local M = self.Main
	if not M or M.Narrow == on then return end
	M.Narrow = on
	M.Squeeze = 0 -- the width is computed fresh below (the monitor adapting starts over)
	local sc = self:_screen()
	local old = M.W
	local new = on and self:_narrowWidth() or M.BaseW
	local left = sc.X / 2 + M.Rest.X.Offset - old / 2
	local maxLeft = on and (sc.X - 6 - (new + 10 + self:_attW())) or (sc.X - 6 - new)
	left = math.clamp(left, 6, math.max(maxLeft, 6))
	M.W = new
	M.Rest = UDim2.new(0.5, left + new / 2 - sc.X / 2, 0.5, M.Rest.Y.Offset)
	local target = UDim2.fromOffset(new, M.H)
	local animate = not instant and M.Frame.Visible
	if animate then
		tweenEx(M.Frame, { Size = target, Position = M.Rest }, 0.34)
	else
		M.Frame.Size = target
		M.Frame.Position = M.Rest
	end
	self:_layoutMain()
	self:_refreshMain()
	self:_placeAttached(animate and 0.34 or nil)
end

function RailUI:_syncNarrow(instant)
	local M = self.Main
	if not M then return end
	local aw = self:_fwAttached()
	local want = self._mainOpen and aw ~= nil and (aw.Custom ~= nil or self.TabView == 3)
	self:_setNarrow(want, instant)
end

-- puts the attached window next to the main window (right side, left side if there is no room); dur = tween seconds
function RailUI:_placeAttached(dur)
	local aw = self:_fwAttached()
	local M = self.Main
	if not aw or not M then return end
	local sc = self:_screen()
	local left = sc.X / 2 + M.Rest.X.Offset - M.W / 2
	local top = sc.Y / 2 + M.Rest.Y.Offset - M.H / 2
	-- keeps its side as long as it fits (no flipping while the main window adapts to a monitor)
	local xr, xl = left + M.W + 10, left - aw.W - 10
	local x
	if aw.Side == -1 and xl >= 6 then
		x, aw.Side = xl, -1
	elseif xr + aw.W <= sc.X - 6 then
		x, aw.Side = xr, 1
	else
		x, aw.Side = xl, -1
	end
	x = math.clamp(x, 6, math.max(sc.X - aw.W - 6, 6))
	if aw.Custom then
		local h = aw.Collapsed and FW_HEAD or aw.Height()
		top = math.clamp(top, 6, math.max(sc.Y - h - 6, 6))
	end
	aw.Home = Vector2.new(x, top)
	local pos = UDim2.fromOffset(x, top)
	if aw.PosTween then
		aw.PosTween:Cancel()
		aw.PosTween = nil
	end
	if dur and dur > 0 then
		aw.PosTween = tweenEx(aw.Frame, { Position = pos }, dur)
	else
		aw.Frame.Position = pos
	end
end

-- click on a tile: open (attached) / swap the attached one / close it again / focus an already detached one
function RailUI:OpenFeatureWindow(id)
	if self._destroyed or not self.Features[id] then return end
	if self.TabView ~= 3 then
		-- no windows outside the features-only view: show the page in the main window instead
		if self._mainOpen then
			self._mainFeature = id
			self:_refreshMain()
		else
			self:OpenMain(id, true)
		end
		return
	end
	if not self._mainOpen then self:OpenMain(nil, true) end
	local M = self.Main
	local existing = self:_fwFor(id)
	if existing then
		if existing.Attached then
			self:_closeWindow(existing) -- tile of the attached window again = close
		else
			self:_fwFront(existing)
			existing.Scale.Scale = 1.04
			tweenEx(existing.Scale, { Scale = 1 }, 0.3, Enum.EasingStyle.Back)
		end
		return
	end
	local aw = self:_fwAttached()
	if aw and aw.Custom then -- a custom window never gets swapped to a feature page: close it, open a new one
		self:_closeWindow(aw, { keepNarrow = true })
		M.Narrow = nil -- width is computed again for the new window
		aw = nil
	end
	if aw then
		-- swap: the attached window shows the new feature
		aw.Id = id
		self:_renderWindow(aw)
		aw.Scale.Scale = 0.96
		tweenEx(aw.Scale, { Scale = 1 }, 0.3, Enum.EasingStyle.Back)
		self:_refreshPages()
		return
	end
	-- new attached window: grows out of the main window's edge while the main window gets narrower
	local wasNarrow = M.Narrow
	local w = self:_newWindow(id, true, {})
	self:_placeAttached() -- start at the current edge
	w.Frame.Position = UDim2.fromOffset(w.Home.X - 18 * w.Side, w.Home.Y)
	tweenEx(w.Frame, { GroupTransparency = 0 }, 0.22)
	tweenEx(w.Scale, { Scale = 1 }, 0.4, Enum.EasingStyle.Back)
	self:_syncNarrow() -- narrows (and slides the window with it)
	if wasNarrow then self:_placeAttached(0.34) end
	self:_refreshPages()
end

--// custom windows: host content inside a feature window -----------------------------------------
function RailUI:AddWindow(def)
	assert(type(def) == "table" and type(def.Id) == "string" and type(def.Build) == "function", "AddWindow needs Id and Build")
	self.CustomWindows[def.Id] = def
	return def
end

function RailUI:IsWindowOpen(id)
	return self:_fwFor(id) ~= nil
end

function RailUI:CloseWindow(id)
	local w = self:_fwFor(id)
	if w then self:_closeWindow(w) end
end

-- opens (attached to the main window when that is open, free otherwise); called again = close
function RailUI:OpenWindow(id)
	local def = self.CustomWindows[id]
	if self._destroyed or not def then return end
	local existing = self:_fwFor(id)
	if existing then
		self:_closeWindow(existing)
		return
	end
	local M = self.Main
	local attach = M ~= nil and self._mainOpen
	if attach then
		local aw = self:_fwAttached()
		if aw then
			self:_closeWindow(aw, { keepNarrow = true })
			M.Narrow = nil
		end
	end
	local w = self:_newWindow(id, attach, {})
	if attach then
		self:_syncNarrow() -- main gets its final size / position first, the window starts from there
		self:_placeAttached()
		w.Frame.Position = UDim2.fromOffset(w.Home.X - 18 * w.Side, w.Home.Y)
	else
		local sc = self:_screen()
		w.Frame.Position = UDim2.fromOffset(math.floor((sc.X - w.W) / 2), math.floor(math.max((sc.Y - w.Height()) / 2, 6)))
	end
	task.delay(attach and 0.14 or 0, function() -- the main window is still shrinking
		if not w.Closing then tweenEx(w.Frame, { GroupTransparency = 0 }, 0.22) end
	end)
	tweenEx(w.Scale, { Scale = 1 }, 0.4, Enum.EasingStyle.Back)
	if attach then self:_placeAttached(0.34) end
	self:_refreshPages()
end

function RailUI:_releaseCustom(w)
	if w.Custom and w.Custom.Release and w.Body then
		local ok, err = pcall(w.Custom.Release, w.Body)
		if not ok then warn("[RailUI] window release: " .. tostring(err)) end
	end
end

function RailUI:_newWindow(id, attached, opts)
	opts = opts or {}
	local T = self:_t()
	local custom = self.CustomWindows[id]
	local W = self:_fwWidth()
	if custom then
		local room = self:_screen().X - 24
		if attached then room = self:_screen().X - 28 - 388 end -- 388 = narrowest usable main window in the list views
		W = math.floor(math.clamp(custom.Width or 320, 250, math.max(room, 250)))
	end
	local w = {
		Id = id, Attached = attached, Collapsed = opts.collapsed == true, Closing = false, Conns = {},
		Home = Vector2.new(0, 0), Side = 1, W = W, UserH = opts.userH, Custom = custom,
	}
	local frame = create("CanvasGroup", {
		Name = "FeatureWindow", Size = UDim2.fromOffset(W, 200), Position = UDim2.fromOffset(opts.x or 0, opts.y or 0),
		BackgroundTransparency = 1, GroupTransparency = opts.instant and 0 or 1, ZIndex = 6, Parent = self.Gui,
	})
	w.Frame = frame
	if custom and custom.FullBleed then corner(UDim.new(0, 22)).Parent = frame end -- content stays round while it collapses
	glassLayer(frame, 22, { transparency = Theme.GlassTransparency - 0.17 })
	w.Scale = create("UIScale", { Scale = opts.instant and 1 or 0.92, Parent = frame })

	-- header: name | Pin | lock | collapse | X
	local header = create("TextButton", {
		Name = "Header", Size = UDim2.new(1, 0, 0, FW_HEAD), BackgroundTransparency = 1, Text = "",
		AutoButtonColor = false, ZIndex = 2, Parent = frame,
	})
	w.Title = create("TextLabel", {
		Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -(16 + 154), 0, FW_HEAD), BackgroundTransparency = 1,
		Text = "", TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3, Parent = frame,
	})
	local function headerButton(x)
		local b = create("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, x, 0, FW_HEAD / 2), Size = UDim2.fromOffset(28, 28),
			AutoButtonColor = false, Text = "", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1,
			BorderSizePixel = 0, ZIndex = 3, Parent = frame,
		}, { corner(UDim.new(1, 0)) })
		local holder = iconHolder(b)
		interactive(b, 1, 0.88, 0.92)
		return b, holder
	end
	local closeBtn, closeHolder = headerButton(-8)
	Icons.Close(closeHolder, Theme.Text)
	local collapseBtn, collapseHolder = headerButton(-38)
	local lockBtn, lockHolder = headerButton(-68)
	local pin = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -98, 0, FW_HEAD / 2), Size = UDim2.fromOffset(52, 24),
		AutoButtonColor = false, Text = T.pin, TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = 12,
		BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 3,
		Parent = frame,
	}, { corner(UDim.new(1, 0)), stroke(0.86) })
	interactive(pin, nil, nil, 0.94) -- press scale only: the fill depends on the pinned state, see Redraw
	pin.MouseEnter:Connect(function()
		tween(pin, { BackgroundTransparency = self:IsPinned(w.Id) and 0.42 or 0.82 }, 0.12)
	end)
	pin.MouseLeave:Connect(function()
		tween(pin, { BackgroundTransparency = self:IsPinned(w.Id) and 0.55 or 0.9 }, 0.12)
	end)
	local line = create("Frame", {
		Position = UDim2.fromOffset(12, FW_HEAD), Size = UDim2.new(1, -24, 0, 1), BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 2, Parent = frame,
	})

	-- body: the feature page (leaves room for the height grip at the bottom), custom windows: a plain clipping frame
	local scroll
	if custom then
		scroll = create("Frame", {
			Name = "Body", Position = UDim2.fromOffset(0, custom.FullBleed and 0 or FW_HEAD + 1),
			Size = UDim2.new(1, 0, 1, custom.FullBleed and 0 or -(FW_HEAD + 1 + 18)),
			BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 2, Parent = frame,
		})
		w.Body = scroll
		if custom.FullBleed then -- header floats above the content
			header.ZIndex = 3
			w.Title.ZIndex, closeBtn.ZIndex, collapseBtn.ZIndex, lockBtn.ZIndex = 4, 4, 4, 4
			line.Visible = false
		end
		pin.Visible = false
		w.Title.Size = UDim2.new(1, -(16 + 98), 0, FW_HEAD)
	else
		scroll = create("ScrollingFrame", {
			Name = "Body", Position = UDim2.fromOffset(8, FW_HEAD + 8), Size = UDim2.new(1, -16, 1, -(FW_HEAD + 8 + 22)),
			BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = Color3.new(1, 1, 1),
			ScrollBarImageTransparency = 0.6, CanvasSize = UDim2.new(), ZIndex = 2, Parent = frame,
		}, { create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }) })
		bindCanvas(scroll)
		fadeScroll(scroll)
		w.Scroll = scroll
		w.Layout = scroll:FindFirstChildOfClass("UIListLayout")
	end

	-- height grip: two bars at the bottom center, changes the HEIGHT only (the width follows the main window)
	local grip = create("TextButton", {
		Name = "HeightGrip", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -2),
		Size = UDim2.fromOffset(64, 20), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 6,
		Parent = frame,
	})
	Icons.ResizeBar(iconHolder(grip), Theme.SubText)
	interactive(grip, 1, 1, 0.9)

	function w.MinHeight()
		return math.min((custom and custom.MinHeight) or FW_MIN_H, math.max(self:_screen().Y - 24, FW_MIN_H))
	end
	-- wanted height: own (resized) > last resized > same as the main window; never taller than the screen
	function w.Height()
		local sc = self:_screen()
		local base = w.UserH or (custom and custom.Height) or self.FWHeight or (self.Main and self.Main.H) or 320
		local minH = w.MinHeight()
		return math.clamp(base, minH, math.max(sc.Y - 24, minH))
	end
	-- collapsed = header only
	function w.Fit(animate)
		if w.Closing then return end
		local full = w.Height()
		-- body + height grip keep their full size, the window frame only clips them while it collapses
		if custom then
			local bh = custom.FullBleed and full or math.max(full - (FW_HEAD + 1 + 18), 10)
			scroll.Size = UDim2.new(1, 0, 0, bh)
			if custom.Resize then pcall(custom.Resize, scroll, w.W, bh) end
		else
			scroll.Size = UDim2.new(1, -16, 0, math.max(full - (FW_HEAD + 8 + 22), 10))
		end
		grip.Position = UDim2.new(0.5, 0, 0, full - 2)
		local size = UDim2.fromOffset(w.W, w.Collapsed and FW_HEAD or full)
		if animate then
			tweenEx(frame, { Size = size }, 0.28)
		else
			frame.Size = size
		end
		if w.Collapsed then
			task.delay(animate and 0.28 or 0, function()
				if w.Collapsed and not w.Closing then
					scroll.Visible = false
					line.Visible = false
					grip.Visible = false
				end
			end)
		else
			scroll.Visible = true
			line.Visible = not (custom and custom.FullBleed)
			grip.Visible = true
		end
	end

	-- icons / pin state (also called when the global lock changes)
	function w.Redraw()
		if w.Closing then return end
		for _, c in ipairs(collapseHolder:GetChildren()) do c:Destroy() end
		if w.Collapsed then Icons.ChevronDown(collapseHolder, Theme.Text) else Icons.ChevronUp(collapseHolder, Theme.Text) end
		for _, c in ipairs(lockHolder:GetChildren()) do c:Destroy() end
		if self.WindowsLocked then Icons.Lock(lockHolder, Theme.Accent) else Icons.Grip(lockHolder, Theme.SubText) end
		local pinned = self:IsPinned(w.Id)
		pin.Text = pinned and T.pinned or T.pin
		pin.BackgroundColor3 = pinned and Theme.Accent or Color3.new(1, 1, 1)
		tween(pin, { BackgroundTransparency = pinned and 0.55 or 0.9 }, 0.12)
	end

	closeBtn.Activated:Connect(function() self:_closeWindow(w) end)
	collapseBtn.Activated:Connect(function()
		w.Collapsed = not w.Collapsed
		w.Redraw()
		w.Fit(true)
		if w.Attached and w.Custom then self:_placeAttached(0.28) end
	end)
	lockBtn.Activated:Connect(function() self:SetWindowsLocked(not self.WindowsLocked) end)
	pin.Activated:Connect(function() self:SetPinned(w.Id, not self:IsPinned(w.Id)) end)

	-- drag by the header; the first real move detaches the window from the main window
	local drag
	header.InputBegan:Connect(function(input)
		if not isPress(input) then return end
		self:_fwFront(w)
		if self.WindowsLocked or drag or w.Closing then return end
		drag = {
			input = input, start = Vector2.new(input.Position.X, input.Position.Y),
			ox = frame.Position.X.Offset, oy = frame.Position.Y.Offset, moved = false,
		}
	end)
	table.insert(w.Conns, UserInputService.InputChanged:Connect(function(input)
		if not drag then return end
		if input ~= drag.input and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local d = Vector2.new(input.Position.X, input.Position.Y) - drag.start
		if not drag.moved then
			if d.Magnitude < 6 then return end
			drag.moved = true
			if w.PosTween then
				w.PosTween:Cancel()
				w.PosTween = nil
			end
			if w.Attached then
				w.Attached = false
				w.UserH = w.UserH or w.Height() -- keeps its height when the main window changes
				self:_syncNarrow() -- the main window gets wide again, this window is free now
				self:_refreshPages()
			end
		end
		local sc = self:_screen()
		frame.Position = UDim2.fromOffset(
			math.clamp(drag.ox + d.X, 0, math.max(sc.X - w.W, 0)),
			math.clamp(drag.oy + d.Y, 0, math.max(sc.Y - FW_HEAD, 0)))
	end))
	table.insert(w.Conns, UserInputService.InputEnded:Connect(function(input)
		if not drag then return end
		if input == drag.input or (input.UserInputType == Enum.UserInputType.MouseButton1
			and drag.input.UserInputType == Enum.UserInputType.MouseButton1) then
			drag = nil
		end
	end))

	-- height resize (not affected by the drag lock)
	local rs
	grip.InputBegan:Connect(function(input)
		if not isPress(input) or rs or w.Closing then return end
		self:_fwFront(w)
		rs = { input = input, start = Vector2.new(input.Position.X, input.Position.Y), h = frame.Size.Y.Offset }
	end)
	table.insert(w.Conns, UserInputService.InputChanged:Connect(function(input)
		if not rs then return end
		if input ~= rs.input and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local dy = input.Position.Y - rs.start.Y
		local sc = self:_screen()
		local minH = w.MinHeight()
		local maxH = math.max(sc.Y - frame.Position.Y.Offset - 6, minH)
		local nh = math.clamp(rs.h + dy, minH, maxH)
		w.UserH = nh
		if not custom then self.FWHeight = nh end -- a custom window keeps its own height
		w.Fit(false)
	end))
	table.insert(w.Conns, UserInputService.InputEnded:Connect(function(input)
		if not rs then return end
		if input == rs.input or (input.UserInputType == Enum.UserInputType.MouseButton1
			and rs.input.UserInputType == Enum.UserInputType.MouseButton1) then
			rs = nil
			self:_saveSoon()
		end
	end))

	table.insert(self._fws, w)
	self:_fwFront(w)
	self:_renderWindow(w)
	w.Fit(false)
	if custom then
		local ok, err = pcall(custom.Build, scroll, w)
		if not ok then warn("[RailUI] window build: " .. tostring(err)) end
		if custom.Header then
			local slot = create("Frame", { Name = "HeaderSlot", Size = UDim2.fromOffset(w.W - 100, FW_HEAD), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 5, Parent = frame })
			local okH, errH = pcall(custom.Header, slot, w)
			if not okH then warn("[RailUI] window header: " .. tostring(errH)) end
		end
		w.Fit(false)
	end
	return w
end

function RailUI:_renderWindow(w)
	if w.Custom then
		w.Title.Text = w.Custom.Name or w.Id
		w.Redraw()
		w.Fit(false)
		return
	end
	local feat = self.Features[w.Id]
	if not feat then
		self:_closeWindow(w)
		return
	end
	w.Title.Text = feat.Name
	self:_renderPage(w.Scroll, feat, { width = w.W - 22, noPin = true, key = "win." .. w.Id })
	w.Redraw()
	w.Fit(false)
end

function RailUI:_refreshWindows()
	for _, w in ipairs(table.clone(self._fws)) do
		if not w.Closing then self:_renderWindow(w) end
	end
end

-- opts: keepNarrow (main window stays narrow, used while the main window itself closes), instant (no animation)
function RailUI:_closeWindow(w, opts)
	if w.Closing then return end
	opts = opts or {}
	w.Closing = true
	if w.PosTween then w.PosTween:Cancel() end
	for _, c in ipairs(w.Conns) do c:Disconnect() end
	w.Conns = {}
	if not opts.keepNarrow then self:_syncNarrow(opts.instant) end
	local function finish()
		local i = table.find(self._fws, w)
		if i then table.remove(self._fws, i) end
		self:_releaseCustom(w)
		w.Frame:Destroy()
	end
	if opts.instant then
		finish()
	else
		tweenEx(w.Frame, { GroupTransparency = 1 }, 0.18)
		tweenEx(w.Scale, { Scale = 0.94 }, 0.2)
		task.delay(0.22, finish)
	end
	self:_refreshPages()
end

function RailUI:_closeAttachedWindows(keepNarrow)
	for _, w in ipairs(table.clone(self._fws)) do
		if w.Attached then self:_closeWindow(w, { keepNarrow = keepNarrow }) end
	end
end

-- no animation, no bookkeeping: for rebuild / destroy
function RailUI:_fwKill(w)
	w.Closing = true
	self:_releaseCustom(w)
	for _, c in ipairs(w.Conns) do c:Disconnect() end
	w.Conns = {}
	pcall(function() w.Frame:Destroy() end)
end

function RailUI:_fwSnapshot()
	local out = {}
	for _, w in ipairs(self._fws) do
		if not w.Closing then
			table.insert(out, {
				id = w.Id, x = w.Frame.Position.X.Offset, y = w.Frame.Position.Y.Offset,
				attached = w.Attached, collapsed = w.Collapsed, userH = w.UserH,
			})
		end
	end
	return out
end

function RailUI:_fwRestore(list)
	for _, s in ipairs(list or {}) do
		local custom = self.CustomWindows[s.id] ~= nil
		local ok = (custom or self.Features[s.id]) and (not s.attached
			or (self._mainOpen and (custom or self.TabView == 3) and not self:_fwAttached()))
		if ok then
			self:_newWindow(s.id, s.attached, { x = s.x, y = s.y, collapsed = s.collapsed, userH = s.userH, instant = true })
		end
	end
	self:_syncNarrow(true)
	self:_placeAttached()
end

-- dragging of ALL feature windows on/off (lock button in the header, Settings -> "Lock feature windows")
function RailUI:SetWindowsLocked(on)
	on = on == true
	self.WindowsLocked = on
	for _, w in ipairs(self._fws) do w.Redraw() end
	for _, m in ipairs(self._mons) do self:_monRefreshHandle(m) end
	if self._lockEl and self._lockEl.Value ~= on then self._lockEl:Set(on, true) end
	if self._popup == "pos" then self:_refreshPos() end
	self:_saveSoon()
end

function RailUI:GetWindowsLocked()
	return self.WindowsLocked
end

--// built-in Settings tab + grip menu (same element API as every feature) -----------------------------
function RailUI:_makeSettings()
	if self.WindowFeat then return end -- already there (rebuild): keep the elements and their state
	local T = self:_t()

	-- "window" is not listed anywhere: its elements show up in the grip menu and are shared with the Settings tab
	local win = setmetatable({
		Rail = self, Id = "rail.window", Name = "Window", Category = "Rail UI", Tags = {}, Internal = true,
		Type = "page", State = false, Elements = {},
	}, Feature)
	self.WindowFeat = win

	win:AddSection(T.secInterface)
	self._animEl = win:AddSlider({
		Name = T.animLabel, Min = 0, Max = 1, Step = 0.05, Default = self.AnimTime, Suffix = " s",
		Callback = function(v)
			self.AnimTime = v
			self:_saveSoon()
		end,
	})
	self._scaleEl = win:AddSlider({
		Name = T.barSize, Min = 0.7, Max = 1.4, Step = 0.05, Default = self.BarScale, Suffix = "x",
		Callback = function(v) self:SetBarScale(v) end,
	})
	self._glassEl = win:AddToggle({
		Name = T.glassButtons, Default = self.GlassButtons,
		Callback = function(on) self:SetGlassButtons(on) end,
	})
	self._lockEl = win:AddToggle({
		Name = T.lockWindows, Default = self.WindowsLocked,
		Callback = function(on) self:SetWindowsLocked(on) end,
	})
	self._hideEl = win:AddToggle({
		Name = T.hideRoblox, Default = self.HideRobloxUI,
		Callback = function(on) self:SetHideRobloxUI(on) end,
	})
	local modeNames = modeLabels(T)
	local modeOrder = MODE_ORDER
	self._modeEl = win:AddDropdown({
		Name = T.windowMode, Options = modeNames, Default = T[MODE_KEYS[self.Mode]],
		Callback = function(label)
			for i, n in ipairs(modeNames) do
				if n == label then self:SetDragMode(modeOrder[i]) end
			end
		end,
	})
	self._toggleEl = win:AddKeybind({
		Name = T.toggleUI, Default = self.ToggleKey,
		Callback = function() self:SetVisible(not self:IsVisible()) end,
		OnChange = function(key)
			self.ToggleKey = key
			self:_saveSoon()
		end,
	})

	-- colors are baked into the frames, so the UI is rebuilt when a color / the glass transparency is released
	win:AddSection(T.secTheme)
	win:AddColorPicker({
		Name = T.accent, Default = Theme.Accent,
		OnCommit = function(c) self:SetTheme({ accent = c }) end,
	})
	win:AddColorPicker({
		Name = T.glassTint, Default = Theme.Glass,
		OnCommit = function(c) self:SetTheme({ glass = c }) end,
	})
	win:AddSlider({
		Name = T.glassTransp, Min = 0, Max = 0.8, Step = 0.05, Default = Theme.GlassTransparency,
		OnCommit = function(v) self:SetTheme({ glassTransparency = v }) end,
	})
	self._blurEl = win:AddSlider({
		Name = T.blur, Min = 0, Max = 24, Step = 1, Default = self.BlurSize,
		Callback = function(v) self:SetBlur(v, true) end,
	})
	local blurLabels = {}
	for _, m in ipairs(BLUR_ORDER) do table.insert(blurLabels, BLUR_LABELS[m]) end
	self._blurModeEl = win:AddDropdown({
		Name = "Blur mode", Options = blurLabels, Default = BLUR_LABELS[self.BlurMode],
		Callback = function(label)
			for _, m in ipairs(BLUR_ORDER) do
				if BLUR_LABELS[m] == label then self:SetBlurMode(m) end
			end
		end,
	})
	win:AddParagraph("Behind the UI", "Uses DepthOfField on glass parts: PC only, needs graphics level 8+. The mobile client does not render it, use Full screen there. The alignment calibrates itself from the first mouse movement; Blur diagnose prints the details.")
	win:AddSlider({
		Name = "Blur inset", Min = 0, Max = 24, Step = 1, Default = self.BlurInset, Suffix = " px",
		Callback = function(v)
			self.BlurInset = v
			self:_saveSoon()
		end,
	})
	win:AddToggle({
		Name = "Blur auto-align", Default = self.BlurAlign,
		Callback = function(on)
			self.BlurAlign = on
			self:_saveSoon()
		end,
	})
	win:AddToggle({
		Name = "Blur debug (red plates)", Default = false,
		Callback = function(on) self.BlurDebug = on end,
	})
	win:AddSlider({
		Name = "Blur offset X", Min = -200, Max = 200, Step = 1, Default = self.BlurOffX, Suffix = " px",
		Callback = function(v)
			self.BlurOffX = v
			self:_saveSoon()
		end,
	})
	win:AddSlider({
		Name = "Blur offset Y", Min = -200, Max = 200, Step = 1, Default = self.BlurOffY, Suffix = " px",
		Callback = function(v)
			self.BlurOffY = v
			self:_saveSoon()
		end,
	})
	win:AddButton({ Name = "Blur diagnose", ButtonText = "PRINT", Callback = function() self:BlurDiag() end })
	win:AddButton({ Name = T.resetTheme, ButtonText = T.reset, Callback = function() self:ResetTheme() end })

	local f = self:AddFeature({
		Id = "rail.settings", Name = T.settings, Category = "Rail UI", Type = "page", Internal = true,
		Description = "Interface options, theme and the config manager.",
	})
	for _, el in ipairs(win.Elements) do table.insert(f.Elements, el) end

	if not self.NoConfigs then
	f:AddSection("Configs")
	local nameBox = f:AddTextbox({ Name = "Config name", Placeholder = "default" })
	local list = f:AddDropdown({ Name = "Config", Options = self:ListConfigs() })
	f:AddButton({
		Name = "Save config", ButtonText = "SAVE",
		Callback = function()
			local name = nameBox:Get()
			if name == "" then name = list:Get() or "" end
			local ok, err = self:SaveConfig(name)
			if ok then
				list:SetOptions(self:ListConfigs())
				list:Set(cleanName(name))
				self:Notify({ Title = "Config saved", Content = cleanName(name), Type = "success" })
			else
				self:Notify({ Title = "Could not save", Content = tostring(err or "enter a config name"), Type = "error" })
			end
		end,
	})
	f:AddButton({
		Name = "Load config", ButtonText = "LOAD",
		Callback = function()
			local name = list:Get()
			if not name then
				self:Notify({ Title = "Load config", Content = "Select a config first.", Type = "warn" })
				return
			end
			local ok, err = self:LoadConfig(name)
			if ok then
				self:Notify({ Title = "Config loaded", Content = name, Type = "success" })
			else
				self:Notify({ Title = "Could not load", Content = tostring(err), Type = "error" })
			end
		end,
	})
	f:AddButton({
		Name = "Delete config", ButtonText = "DELETE",
		Callback = function()
			local name = list:Get()
			if not name then return end
			if self:DeleteConfig(name) then
				list:SetOptions(self:ListConfigs())
				self:Notify({ Title = "Config deleted", Content = name, Type = "info" })
			end
		end,
	})
	f:AddToggle({
		Name = "Autoload selected config", Default = self.Autoload ~= nil,
		Callback = function(on)
			if on then
				local name = list:Get()
				if name then
					self:SetAutoload(name)
				else
					self:Notify({ Title = "Autoload", Content = "Select a config first.", Type = "warn" })
				end
			else
				self:SetAutoload(nil)
			end
		end,
	})
	if self.Autoload then list:Set(self.Autoload) end
	end

	f:AddSection(T.secHub)
	if self.Languages then
		local names, byName, cur = self:_langList()
		f:AddDropdown({
			Name = T.language, Options = names, Default = cur,
			Callback = function(label)
				local id = byName[label]
				if id and id ~= self.Language then
					self:SetLanguage(id)
					self:Notify({ Title = self:_t().language, Content = self:_t().langApply, Type = "info" })
					if self.OnLanguage then pcall(self.OnLanguage, id) end
				end
			end,
		})
	end
	f:AddButton({ Name = T.runSetup, ButtonText = T.start, Callback = function() self:OpenSetup(1) end })
	f:AddButton({ Name = "Save Roblox GUI list", ButtonText = "SAVE", Callback = function() self:DumpGuis() end })
	f:AddButton({ Name = "Unload UI", ButtonText = "UNLOAD", Callback = function() self:RequestUnload() end })
end

--// setup assistant (first start, like the iOS setup) ---------------------------------------------
local ACCENT_PRESETS = {
	{ Name = "Blue", Color = Color3.fromRGB(96, 152, 255) },
	{ Name = "Purple", Color = Color3.fromRGB(160, 110, 255) },
	{ Name = "Pink", Color = Color3.fromRGB(255, 110, 170) },
	{ Name = "Red", Color = Color3.fromRGB(240, 80, 90) },
	{ Name = "Orange", Color = Color3.fromRGB(255, 150, 60) },
	{ Name = "Green", Color = Color3.fromRGB(80, 200, 120) },
	{ Name = "Teal", Color = Color3.fromRGB(60, 200, 200) },
	{ Name = "Silver", Color = Color3.fromRGB(215, 218, 230) },
    { Name = "OLED", Color = Color3.fromRGB(1, 1, 1) },
}
local TINT_PRESETS = {
	{ Name = "Midnight", Color = Color3.fromRGB(22, 26, 40) },
	{ Name = "Graphite", Color = Color3.fromRGB(32, 32, 36) },
	{ Name = "Ocean", Color = Color3.fromRGB(14, 34, 60) },
	{ Name = "Plum", Color = Color3.fromRGB(42, 22, 54) },
	{ Name = "Forest", Color = Color3.fromRGB(16, 42, 34) },
	{ Name = "Wine", Color = Color3.fromRGB(56, 20, 34) },
	{ Name = "Black", Color = Color3.fromRGB(8, 8, 10) },
}

-- the pages of the assistant; their elements apply live (the UI rebuilds itself for color changes)
function RailUI:_setupSteps()
	local T = self:_t()
	local function newFeat(n)
		return setmetatable({
			Rail = self, Id = "rail.setup." .. n, Name = "Setup", Category = "Rail UI", Tags = {}, Internal = true,
			Type = "page", State = false, Elements = {},
		}, Feature)
	end
	local title = self.Title or T.mainTitle
	local steps = {}

	steps[1] = { kind = "welcome", title = T.setupWelcome, subtitle = T.setupWelcomeSub }

	local look = newFeat(2)
	look:AddSwatches({
		Name = T.accent, Options = ACCENT_PRESETS, Default = Theme.Accent,
		Callback = function(c) self:SetTheme({ accent = c }) end,
	})
	look:AddColorPicker({
		Name = T.customAccent, Default = Theme.Accent,
		OnCommit = function(c) self:SetTheme({ accent = c }) end,
	})
	look:AddSwatches({
		Name = T.glassTint, Options = TINT_PRESETS, Default = Theme.Glass,
		Callback = function(c) self:SetTheme({ glass = c }) end,
	})
	look:AddSlider({
		Name = T.glassTransp, Min = 0, Max = 0.8, Step = 0.05, Default = Theme.GlassTransparency,
		OnCommit = function(v) self:SetTheme({ glassTransparency = v }) end,
	})
	steps[2] = { kind = "page", title = T.setupLook, subtitle = T.setupLookSub, feat = look }

	local fx = newFeat(3)
	fx:AddToggle({
		Name = T.glassButtons, Default = self.GlassButtons,
		Callback = function(on) self:SetGlassButtons(on) end,
	})
	fx:AddSlider({
		Name = T.blur, Min = 0, Max = 24, Step = 1, Default = self.BlurSize,
		Callback = function(v) self:SetBlur(v) end,
	})
	fx:AddSlider({
		Name = T.animLabel, Min = 0, Max = 1, Step = 0.05, Default = self.AnimTime, Suffix = " s",
		Callback = function(v) self:SetAnimTime(v) end,
	})
	steps[3] = { kind = "page", title = T.setupFx, subtitle = T.setupFxSub, feat = fx }

	local lay = newFeat(4)
	lay:AddSlider({
		Name = T.barSize, Min = 0.7, Max = 1.4, Step = 0.05, Default = self.BarScale, Suffix = "x",
		Callback = function(v) self:SetBarScale(v) end,
	})
	local modeNames = modeLabels(T)
	local modeOrder = MODE_ORDER
	lay:AddDropdown({
		Name = T.windowMode, Options = modeNames, Default = T[MODE_KEYS[self.Mode]],
		Callback = function(label)
			for i, n in ipairs(modeNames) do
				if n == label then self:SetDragMode(modeOrder[i]) end
			end
		end,
	})
	local viewNames = { T.viewIcons, T.viewIconsNames, T.viewFeatures }
	lay:AddDropdown({
		Name = T.mainTabs, Options = viewNames, Default = viewNames[self.TabView],
		Callback = function(label)
			for i, n in ipairs(viewNames) do
				if n == label then self:SetTabView(i) end
			end
		end,
	})
	lay:AddKeybind({
		Name = T.toggleUI, Default = self.ToggleKey,
		OnChange = function(key)
			if self._toggleEl and self._toggleEl.Value ~= key then self._toggleEl:Set(key, true) end
		end,
	})
	steps[4] = { kind = "page", title = T.setupLayout, subtitle = T.setupLayoutSub, feat = lay }

	steps[5] = { kind = "done", title = T.setupDone, subtitle = T.setupDoneSub }

	if self.Languages then
		local names, byName, cur = self:_langList()
		local langFeat = newFeat(0)
		langFeat:AddDropdown({
			Name = T.language, Options = names, Default = cur,
			Callback = function(label)
				local id = byName[label]
				if id and id ~= self.Language then
					task.defer(function()
						if self._destroyed then return end
						self:SetLanguage(id) -- the whole assistant is rebuilt in the new language
						self:OpenSetup(1, true)
					end)
				end
			end,
		})
		table.insert(steps, 1, { kind = "page", title = T.setupLang, subtitle = T.setupLangSub, feat = langFeat })
	end
	return steps
end

function RailUI:OpenSetup(step, noAnim, reuseSteps)
	if self._destroyed then return end
	local T = self:_t()
	self:_open(nil)
	if self._mainOpen then self:CloseMain() end
	self:CloseSetup(true)
	local steps = reuseSteps or self:_setupSteps() -- reuseSteps: after a rebuild the same pages (open pickers stay open)
	local sc = self:_screen()
	local W = math.floor(math.min(400, sc.X - 24))
	local H = math.floor(math.min(340, sc.Y - 24))
	local S = { step = math.clamp(step or 1, 1, #steps), steps = steps, W = W, H = H }
	self._setup = S

	S.Overlay = create("TextButton", {
		Name = "Setup", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = noAnim and 0.4 or 1, Text = "", AutoButtonColor = false, ZIndex = 80, Parent = self.Gui,
	})
	if not noAnim then tween(S.Overlay, { BackgroundTransparency = 0.4 }, 0.25) end
	local card = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(W, H),
		BackgroundTransparency = 1, Parent = S.Overlay,
	})
	glassLayer(card, 28, { transparency = Theme.GlassTransparency - 0.2, blur = true })
	local pop = create("UIScale", { Scale = noAnim and 1 or 0.92, Parent = card })
	if not noAnim then tween(pop, { Scale = 1 }, 0.25) end

	S.Title = create("TextLabel", {
		Position = UDim2.fromOffset(16, 18), Size = UDim2.new(1, -32, 0, 28), BackgroundTransparency = 1, Text = "",
		TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = 22, ZIndex = 2, Parent = card,
	})
	S.Sub = create("TextLabel", {
		Position = UDim2.fromOffset(16, 48), Size = UDim2.new(1, -32, 0, 20), BackgroundTransparency = 1, Text = "",
		TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 2,
		Parent = card,
	})
	S.Skip = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 14), Size = UDim2.fromOffset(56, 24),
		BackgroundTransparency = 1, Text = T.skip, TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 13,
		AutoButtonColor = false, ZIndex = 3, Parent = card,
	})

	-- page content: a scroll list (elements) or a custom frame (welcome / done)
	S.Custom = create("Frame", {
		Position = UDim2.fromOffset(16, 82), Size = UDim2.new(1, -32, 1, -138), BackgroundTransparency = 1, ZIndex = 2,
		Parent = card,
	})
	S.Scroll = create("ScrollingFrame", {
		Position = UDim2.fromOffset(16, 82), Size = UDim2.new(1, -32, 1, -138), BackgroundTransparency = 1,
		BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageTransparency = 0.6, CanvasSize = UDim2.new(),
		Visible = false, ZIndex = 2, Parent = card,
	}, { create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }) })
	bindCanvas(S.Scroll)
	fadeScroll(S.Scroll) -- soft top / bottom edge instead of a hard cut

	-- footer: back, page dots, continue
	S.Dots = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 1, -34), Size = UDim2.fromOffset(100, 8),
		BackgroundTransparency = 1, ZIndex = 2, Parent = card,
	})
	S.Back = create("TextButton", {
		Position = UDim2.new(0, 16, 1, -52), Size = UDim2.fromOffset(70, 36), BackgroundTransparency = 1, Text = T.back,
		TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 14, AutoButtonColor = false, ZIndex = 3, Parent = card,
	})
	S.Next = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 1, -52), Size = UDim2.fromOffset(128, 36),
		BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 2, Parent = card,
	})
	glassLayer(S.Next, 18, { color = Theme.Accent, transparency = 0.25, rim = -0.1 })
	S.NextLabel = create("TextLabel", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = T.continue_, TextColor3 = Theme.Text,
		Font = Theme.FontBold, TextSize = 14, ZIndex = 3, Parent = S.Next,
	})
	interactive(S.Next, nil, nil, 0.95)
	interactive(S.Back, nil, nil, 0.95)

	S.Next.Activated:Connect(function()
		if S.step >= #S.steps then self:FinishSetup() else self:_setupGo(S.step + 1) end
	end)
	S.Back.Activated:Connect(function() self:_setupGo(S.step - 1) end)
	S.Skip.Activated:Connect(function() self:FinishSetup() end)

	self:_setupGo(S.step)
	self:_applyBlur()
end

function RailUI:_setupGo(step)
	local S = self._setup
	if not S then return end
	local T = self:_t()
	S.step = math.clamp(step, 1, #S.steps)
	local st = S.steps[S.step]
	local last = S.step == #S.steps
	S.Title.Text = st.title
	S.Sub.Text = st.subtitle
	S.Skip.Visible = not last
	S.Back.Visible = S.step > 1
	S.NextLabel.Text = last and T.getStarted or T.continue_

	for _, c in ipairs(S.Dots:GetChildren()) do c:Destroy() end
	local x = 0
	for i = 1, #S.steps do
		local cur = i == S.step
		local w = cur and 18 or 7
		create("Frame", {
			Position = UDim2.fromOffset(x, 0), Size = UDim2.fromOffset(w, 7),
			BackgroundColor3 = cur and Theme.Accent or Color3.new(1, 1, 1), BackgroundTransparency = cur and 0 or 0.7,
			BorderSizePixel = 0, Parent = S.Dots,
		}, { corner(UDim.new(1, 0)) })
		x += w + 6
	end
	S.Dots.Size = UDim2.fromOffset(x - 6, 8)

	S.Scroll.Visible = st.kind == "page"
	S.Custom.Visible = st.kind ~= "page"
	if st.kind == "page" then
		self:_renderPage(S.Scroll, st.feat, { bare = true, width = S.W - 32, key = "setup" })
	else
		self:_setupCustom(st.kind)
	end
end

function RailUI:_refreshSetupPage()
	local S = self._setup
	if not S then return end
	local st = S.steps[S.step]
	if st and st.kind == "page" then
		self:_renderPage(S.Scroll, st.feat, { bare = true, width = S.W - 32, key = "setup" })
	end
end

-- welcome / done pages
function RailUI:_setupCustom(kind)
	local S = self._setup
	local T = self:_t()
	local c = S.Custom
	for _, ch in ipairs(c:GetChildren()) do ch:Destroy() end
	local text, textY
	if kind == "welcome" then
		-- big name instead of a logo circle
		create("TextLabel", {
			Position = UDim2.fromOffset(0, 8), Size = UDim2.new(1, 0, 0, 56), BackgroundTransparency = 1,
			Text = self.WelcomeTitle, TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = 46, ZIndex = 3, Parent = c,
		})
		create("TextLabel", {
			Position = UDim2.fromOffset(0, 64), Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1,
			Text = self.WelcomeSub, TextColor3 = Theme.Accent, Font = Theme.FontBold, TextSize = 20, ZIndex = 3, Parent = c,
		})
		text = T.setupWelcomeText
		textY = 104
	else
		local logo = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 4), Size = UDim2.fromOffset(72, 72),
			BackgroundTransparency = 1, Parent = c,
		})
		glassLayer(logo, UDim.new(0.5, 0), { color = Theme.Accent, transparency = 0.3, rim = -0.1 })
		local h = create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(40, 40),
			BackgroundTransparency = 1, ZIndex = 3, Parent = logo,
		})
		stick(h, 12, 4, 11, 24, 45, Theme.Text)
		stick(h, 24, 4, 24, 20, -45, Theme.Text)
		local key = self.ToggleKey and self.ToggleKey.Name or "the toggle key"
		text = string.format(T.setupDoneText, key)
		textY = 90
	end
	create("TextLabel", {
		Position = UDim2.fromOffset(8, textY), Size = UDim2.new(1, -16, 0, 70), BackgroundTransparency = 1, Text = text,
		TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 13, TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 3, Parent = c,
	})
end

function RailUI:CloseSetup(silent)
	local S = self._setup
	if S and S.Overlay then S.Overlay:Destroy() end
	self._setup = nil
	if not silent then self:_applyBlur() end
end

function RailUI:FinishSetup()
	self.SetupDone = true
	self._setupPending = false
	self:_save()
	self:CloseSetup()
end

--// public api ---------------------------------------------------------------
function RailUI:AddFeature(def)
	assert(type(def) == "table" and def.Id and def.Name, "[RailUI] AddFeature needs Id and Name")
	local old = self.Features[def.Id]
	local f = setmetatable({
		Rail = self, Id = def.Id, Name = tostring(def.Name), Category = def.Category or "General",
		Tags = def.Tags or {}, Description = def.Description, Icon = def.Icon, Internal = def.Internal == true,
		Type = (def.Type == "toggle" or def.Type == "page") and def.Type or "button",
		Callback = def.Callback, State = def.Default == true, Elements = {},
	}, Feature)
	if not old then table.insert(self.FeatureOrder, f.Id) end
	self.Features[f.Id] = f
	self._sw["feat:" .. f.Id] = nil
	if def.Key then self.FeatureKeys[f.Id] = def.Key end

	-- first run (no save file): auto-pin the first 3 features
	if self._autoPin and not f.Internal and #self.Pinned < 3 and not self._autoSeen[f.Id] then
		self._autoSeen[f.Id] = true
		table.insert(self.Pinned, f.Id)
	end

	self:_monSyncAll()
	self:_refreshAll()
	return f
end

function RailUI:RemoveFeature(id)
	local f = self.Features[id]
	if not f then return self end
	for _, el in ipairs(f.Elements) do
		if el.Flag then
			self.Flags[el.Flag] = nil
			self._flagEls[el.Flag] = nil
		end
	end
	for _, w in ipairs(table.clone(self._fws)) do
		if w.Id == id then self:_closeWindow(w) end
	end
	self.Features[id] = nil
	self.FeatureKeys[id] = nil
	self._sw["feat:" .. id] = nil
	table.remove(self.FeatureOrder, table.find(self.FeatureOrder, id))
	if self._tab == id and self._popup == "tab" then self:_open(nil) end
	self:_refreshAll()
	return self
end

function RailUI:GetFeature(id)
	return self.Features[id]
end

function RailUI:SetFeature(id, state)
	local f = self.Features[id]
	if not f or f.Type ~= "toggle" or f.State == state then return end
	f.State = state
	fireCallback(f.Callback, state)
	self:_monSyncAll()
	self:_refreshAll()
end

-- toggle: switch, button: run, page: open its tab
function RailUI:Trigger(id)
	local f = self.Features[id]
	if not f then return end
	if f.Type == "toggle" then
		self:SetFeature(id, not f.State)
	elseif f.Type == "button" then
		fireCallback(f.Callback)
	else
		self:_open("tab", id)
	end
end

function RailUI:SetFeatureKey(id, key)
	if not self.Features[id] then return end
	self.FeatureKeys[id] = typeof(key) == "EnumItem" and key or nil
	self:_refreshPages()
end

function RailUI:OpenTab(name)
	self:_open("tab", name)
end

-- icon: "rbxassetid://..." | number | function(parent, color) that draws into a 20x20 frame
function RailUI:SetTabIcon(tab, icon)
	self._tabIcons[tab] = icon
	local chip = self._chips[tab]
	if chip then
		chip.btn:Destroy()
		self._chips[tab] = nil
	end
	self:_refreshTabs()
end

function RailUI:IsPinned(tab)
	return table.find(self.Pinned, tab) ~= nil
end

function RailUI:SetPinned(tab, pinned)
	self._autoPin = false
	local idx = table.find(self.Pinned, tab)
	if pinned and not idx then
		table.insert(self.Pinned, tab)
	elseif not pinned and idx then
		table.remove(self.Pinned, idx)
	else
		return
	end
	self:_save()
	self:_refreshAll()
end

-- "snap" (slide to the nearest edge) | "corner" (slide to the nearest corner) | "free" (stays where dropped) | "lock" (not movable)
function RailUI:SetDragMode(mode)
	if not MODE_KEYS[mode] or self.Mode == mode then return end
	self.Mode = mode
	self:_refreshHandle()
	if self._modeEl then self._modeEl:Set(self:_t()[MODE_KEYS[mode]], true) end
	if self._popup == "pos" then self:_refreshPos() end
	if isSnap(mode) and not self._dragging then
		-- snapping on switch: glide to the nearest edge / corner
		local fx, fy = self:_fracFromPos(self:_snapTarget(self._pos))
		self.Frac = { x = fx, y = fy }
		self:_moveTo(self:_posFromFrac(), 0.42)
	end
	self:_save()
end

-- hover grow/shrink duration of the search and the tab shortcuts, 0-1 s (0 = instant)
function RailUI:SetAnimTime(t)
	if type(t) ~= "number" then return end
	self.AnimTime = math.clamp(t, 0, 1)
	if self._animEl then self._animEl:Set(self.AnimTime, true) end
	if self._popup == "pos" then self:_refreshPos() end
	self:_save()
end

function RailUI:GetAnimTime()
	return self.AnimTime
end

-- size of the bar, 0.7-1.4 (popups keep their size)
function RailUI:SetBarScale(v)
	if type(v) ~= "number" then return end
	v = math.floor(math.clamp(v, 0.7, 1.4) / 0.05 + 0.5) * 0.05
	v = math.floor(v * 1000 + 0.5) / 1000
	self.BarScale = v
	self:_refreshScale()
	if self._scaleEl and math.abs((self._scaleEl.Value or 0) - v) > 1e-6 then self._scaleEl:Set(v, true) end
	self:_applyPosition(0)
	self:_saveSoon()
end

function RailUI:SetGlassButtons(on)
	on = on ~= false
	self.GlassButtons = on
	self:_styleButtons()
	if self._glassEl and self._glassEl.Value ~= on then self._glassEl:Set(on, true) end
	if self._popup == "pos" then self:_refreshPos() end
	self:_saveSoon()
end

function RailUI:GetBarScale()
	return self.BarScale
end

-- BlurEffect in the camera (games can see it); only while the main window is open or while the slider is previewed
function RailUI:_applyBlur()
	if self._destroyed then return end
	local active = self._mainOpen or self._setup ~= nil or os.clock() < (self._blurPreviewUntil or 0)
	local want = (active and self.BlurMode == "screen") and self.BlurSize or 0 -- "region" blur is done in _blurStep
	if want <= 0 then
		local b = self._blur
		if b then
			TweenService:Create(b, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = 0 }):Play()
			task.delay(0.35, function()
				if self._blur == b and b.Size <= 0.01 then
					b:Destroy()
					self._blur = nil
				end
			end)
		end
		return
	end
	if not self._blur or not self._blur.Parent then
		local ok, b = pcall(function()
			local blur = Instance.new("BlurEffect")
			blur.Name = HttpService:GenerateGUID(false):sub(1, 8)
			blur.Size = 0
			blur.Parent = workspace.CurrentCamera
			return blur
		end)
		if not ok then return end
		self._blur = b
	end
	TweenService:Create(self._blur, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		{ Size = want }):Play()
end

-- 0-24; preview = show the blur for a moment even if the main window is closed (slider in the grip menu)
function RailUI:SetBlur(v, preview)
	if type(v) ~= "number" then return end
	self.BlurSize = math.clamp(math.floor(v + 0.5), 0, 24)
	self._blurTouched = true -- the user chose a strength: it overrides the automatic default from now on
	if preview then
		self._blurPreviewUntil = os.clock() + 1.5
		task.delay(1.6, function()
			if not self._destroyed then self:_applyBlur() end
		end)
	end
	self:_applyBlur()
	self:_saveSoon()
end

-- region blur: invisible glass parts right in front of the camera (one per slice of every UI rectangle) + a
-- DepthOfField that only blurs what is nearer than ~1.6 studs. so only the pixels behind the UI get blurred.
local BLUR_DEPTH = 0.35 -- distance of the glass parts in front of the camera (studs)
local BLUR_STEPS = 5 -- slices per rounded corner

-- a rounded rectangle as a few plain rectangles (x, y, w, h in px relative to its top-left corner)
local function blurSlices(w, h, r)
	r = math.clamp(r, 0, math.min(w, h) / 2)
	if r < 2 then return { { 0, 0, w, h } } end
	local out = { { r, 0, w - 2 * r, h } }
	for k = 1, BLUR_STEPS do
		local x0, x1 = (k - 1) * r / BLUR_STEPS, k * r / BLUR_STEPS
		local cx = (x0 + x1) / 2
		local dy = r - math.sqrt(math.max(r * r - (r - cx) ^ 2, 0))
		table.insert(out, { x0, dy, x1 - x0, h - 2 * dy })
		table.insert(out, { w - x1, dy, x1 - x0, h - 2 * dy })
	end
	return out
end

local function newBlurPart()
	local p = Instance.new("Part")
	p.Name = HttpService:GenerateGUID(false):sub(1, 8)
	p.Anchored = true
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.CastShadow = false
	p.Locked = true
	p.Material = Enum.Material.Glass
	p.Transparency = 0.98
	p.Color = Color3.new(0, 0, 0)
	p.Size = Vector3.new(0.01, 0.01, 0.001)
	p.Parent = workspace.CurrentCamera
	return p
end

function RailUI:_unbindBlur()
	if self._blurBind then
		pcall(function() RunService:UnbindFromRenderStep(self._blurBind) end)
		self._blurBind = nil
	end
end

function RailUI:_blurClear()
	for frame, rec in pairs(self._blurRecs) do
		for _, p in ipairs(rec.parts) do pcall(function() p:Destroy() end) end
		self._blurRecs[frame] = nil
	end
	if self._dof then
		pcall(function() self._dof:Destroy() end)
		self._dof = nil
	end
end

-- every GuiObject up to the gui must be visible; CanvasGroups fade (GroupTransparency). nil = not shown
local function chainAlpha(f, gui)
	local a, o = 1, f
	while o and o ~= gui do
		if o:IsA("GuiObject") then
			if not o.Visible then return nil end
			if o:IsA("CanvasGroup") then a = a * (1 - o.GroupTransparency) end
		end
		o = o.Parent
	end
	return o == gui and a or nil
end

-- product of every UIScale from the frame up to (not including) stop: what a px radius really measures on screen
local function chainScale(f, stop)
	local k, o = 1, f
	while o and o ~= stop do
		local u = o:FindFirstChildOfClass("UIScale")
		if u then k = k * u.Scale end
		o = o.Parent
	end
	return k
end

-- the rectangles that get blurred: the bar, the main window, the feature windows and every registered glass panel.
-- the main window only counts while it is open: the moment it starts to close it drops out of the blur
-- (it used to stay in until its fade had finished, which looked like the blur lagging behind)
function RailUI:_blurTargets()
	local out = {}
	-- CanvasGroups fade with GroupTransparency: the blur fades with them
	local function alphaOf(f)
		return f:IsA("CanvasGroup") and (1 - f.GroupTransparency) or 1
	end
	if self.Bar and self.Bar.Visible then
		table.insert(out, { frame = self.Bar, radius = self.Bar.AbsoluteSize.Y / 2, alpha = 1 })
	end
	local M = self.Main
	if M and M.Frame.Visible and self._mainOpen then
		table.insert(out, {
			frame = M.Frame, radius = 24 * (M.Frame.AbsoluteSize.X / math.max(M.W, 1)), alpha = alphaOf(M.Frame),
		})
	end
	for _, w in ipairs(self._fws) do
		if not w.Closing and w.Frame.Visible then
			table.insert(out, {
				frame = w.Frame, radius = 22 * (w.Frame.AbsoluteSize.X / math.max(w.W, 1)), alpha = alphaOf(w.Frame),
			})
		end
	end
	for _, m in ipairs(self._mons) do
		if m.Frame and not m.Closing and m.Frame.Visible then
			table.insert(out, {
				frame = m.Frame, radius = 22 * (m.Frame.AbsoluteSize.X / math.max(m.W, 1)), alpha = alphaOf(m.Frame),
			})
		end
	end
	-- popups, confirm dialogs, toasts, setup card: registered by glassLayer(..., { blur = true })
	local gui = self.Gui
	if gui then
		for f, r in pairs(BLUR_PANELS) do
			if f.Parent and f:IsDescendantOf(gui) then
				local a = chainAlpha(f, gui)
				if a then
					local sz = f.AbsoluteSize
					local rad = r.Scale > 0 and r.Scale * math.min(sz.X, sz.Y) or r.Offset * chainScale(f, gui.Parent)
					table.insert(out, { frame = f, radius = rad, alpha = a })
				end
			end
		end
	end
	return out
end

-- gui space (AbsolutePosition, input.Position) and viewport space (ViewportPointToRay, GetMouseLocation) differ by the GUI inset
-- (topbar ~58 on the new top bar, plus safe insets). exact to the pixel, measured from a mouse event: both numbers describe the
-- same physical pixel, so their difference is the offset between the two spaces. two equal samples in a row are trusted
-- (a mouse event queued behind a newer one would give a one-off wrong sample).
function RailUI:_calSample(input)
	if input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
	local m = UserInputService:GetMouseLocation()
	local d = Vector2.new(m.X - input.Position.X, m.Y - input.Position.Y)
	if math.abs(d.X) > 300 or math.abs(d.Y) > 300 then return end
	local last = self._calLast
	self._calLast = d
	if last and (d - last).Magnitude < 0.5 then self._shiftCal = d end
end

-- fallback before the mouse moved: measured from the engine (same world point in viewport space minus in screen space),
-- then GuiService:GetGuiInset(). returns shift, source
function RailUI:_engineShift(cam)
	local shift
	local ok = pcall(function()
		local cf = cam.CFrame
		local p = cf.Position + cf.LookVector * 10
		local v = cam:WorldToViewportPoint(p)
		local sp = cam:WorldToScreenPoint(p)
		local m = Vector2.new(v.X - sp.X, v.Y - sp.Y)
		if m.Magnitude > 0.5 and m.Magnitude < 300 then shift = m end
	end)
	if ok and shift then return shift, "engine" end
	local okG, tl = pcall(function() return GuiService:GetGuiInset() end)
	if okG and typeof(tl) == "Vector2" then return tl, "gui inset" end
	return Vector2.zero, "none"
end

-- added to every blur rectangle: gui space -> viewport space
function RailUI:_viewportShift(cam)
	if not self.BlurAlign then
		self._shiftSource = "off"
		return Vector2.zero
	end
	local shift, src
	if self._shiftCal then
		shift, src = self._shiftCal, "mouse"
	else
		shift, src = self:_engineShift(cam)
	end
	self._shiftSource = src
	if self._shiftLogged ~= src then
		self._shiftLogged = src
		print("[RailUI] blur shift (px):", shift, "| source:", src)
	end
	return shift
end

function RailUI:_blurFrame(rec, pos, size, radius, cam)
	local key = math.floor(size.X) .. "x" .. math.floor(size.Y) .. "r" .. math.floor(radius)
	if rec.key ~= key then
		rec.key = key
		rec.slices = blurSlices(size.X, size.Y, radius)
		rec.cf = nil -- parts get rebuilt: force the update below
	end
	local slices = rec.slices
	while #rec.parts < #slices do table.insert(rec.parts, newBlurPart()) end
	while #rec.parts > #slices do
		local p = table.remove(rec.parts)
		pcall(function() p:Destroy() end)
	end
	local cf = cam.CFrame
	local fov, vps = cam.FieldOfView, cam.ViewportSize
	if rec.cf == cf and rec.pos == pos and rec.size == size and rec.fov == fov and rec.vps == vps and rec.dbg == self.BlurDebug then
		return -- nothing moved: the parts already sit right
	end
	rec.cf, rec.pos, rec.size, rec.fov, rec.vps, rec.dbg = cf, pos, size, fov, vps, self.BlurDebug
	local look, right, up = cf.LookVector, cf.RightVector, cf.UpVector
	local function plane(x, y) -- screen pixel -> point on the plane BLUR_DEPTH in front of the camera
		local ray = cam:ViewportPointToRay(x, y)
		return ray.Origin + ray.Direction * (BLUR_DEPTH / ray.Direction:Dot(look))
	end
	for i, sl in ipairs(slices) do
		local a = plane(pos.X + sl[1] - 0.5, pos.Y + sl[2] - 0.5)
		local b = plane(pos.X + sl[1] + sl[3] + 0.5, pos.Y + sl[2] + sl[4] + 0.5)
		local d = b - a
		local part = rec.parts[i]
		part.Transparency = self.BlurDebug and 0.55 or 0.98
		part.Color = self.BlurDebug and Color3.fromRGB(255, 40, 40) or Color3.new(0, 0, 0)
		part.Size = Vector3.new(math.max(math.abs(d:Dot(right)), 0.001), math.max(math.abs(d:Dot(up)), 0.001), 0.001)
		part.CFrame = CFrame.fromMatrix((a + b) / 2, right, up)
	end
end

-- every frame (bound right after the camera): keeps the glass parts on top of the UI rectangles.
-- BlurInset shrinks every rectangle on all sides: DepthOfField bleeds past the edge of the parts, so parts that
-- are exactly as big as the UI blur a ring around it. BlurOffX / BlurOffY only shift the whole thing.
function RailUI:_blurStep()
	if self._destroyed then return end
	if self.BlurMode ~= "region" or self.BlurSize <= 0 then
		if self._dof or next(self._blurRecs) then self:_blurClear() end
		return
	end
	local cam = workspace.CurrentCamera
	if not cam then return end
	if self._blurCam ~= cam then
		-- the camera got replaced (respawn / game script): parts and DepthOfField of the old one are gone
		self:_blurClear()
		self._blurCam = cam
	end
	if not self._dof or not self._dof.Parent then
		local ok, dof = pcall(function()
			local d = Instance.new("DepthOfFieldEffect")
			d.Name = HttpService:GenerateGUID(false):sub(1, 8)
			d.FarIntensity = 0
			d.FocusDistance = 51.6
			d.InFocusRadius = 50
			d.NearIntensity = 0
			d.Parent = cam
			return d
		end)
		if not ok then return end
		self._dof = dof
	end
	local base = math.clamp(self.BlurSize / 24, 0, 1)
	local maxA = 0
	local vp = cam.ViewportSize
	local used = {}
	local ins = self.BlurInset
	local off = Vector2.new(self.BlurOffX + ins, self.BlurOffY + ins) + self:_viewportShift(cam)
	for _, t in ipairs(self:_blurTargets()) do
		local f = t.frame
		local pos = f.AbsolutePosition + off
		local size = f.AbsoluteSize - Vector2.new(ins * 2, ins * 2)
		local radius = math.max(t.radius - ins, 0)
		if t.alpha > 0.03 and size.X > 2 and size.Y > 2 and pos.Y + size.Y > 0 and pos.Y < vp.Y and pos.X + size.X > 0 and pos.X < vp.X then
			used[f] = true
			maxA = math.max(maxA, t.alpha)
			local rec = self._blurRecs[f]
			if not rec then
				rec = { parts = {}, key = "" }
				self._blurRecs[f] = rec
			end
			self:_blurFrame(rec, pos, size, radius, cam)
		end
	end
	self._dof.NearIntensity = base * maxA -- fades out together with the UI
	for f, rec in pairs(self._blurRecs) do
		if not used[f] then
			for _, p in ipairs(rec.parts) do pcall(function() p:Destroy() end) end
			self._blurRecs[f] = nil
		end
	end
end

-- both bindings (end of the frame + behind _syncBar) go through here
function RailUI:_blurTick()
	local ok, err = pcall(self._blurStep, self)
	if not ok and not self._blurWarned then
		self._blurWarned = true
		warn("[RailUI] blur error: " .. tostring(err))
	end
end

-- console report of the whole alignment chain
function RailUI:BlurDiag()
	local L = {}
	local function add(...)
		local t = table.pack(...)
		for i = 1, t.n do t[i] = tostring(t[i]) end
		table.insert(L, table.concat(t, " "))
	end
	local cam = workspace.CurrentCamera
	add("[RailUI] blur diag v" .. RailUI.Version)
	add("mode:", self.BlurMode, "| size:", self.BlurSize, "| align:", self.BlurAlign, "| inset:", self.BlurInset,
		"| offset:", self.BlurOffX, self.BlurOffY, "| debug:", self.BlurDebug)
	if not cam then
		add("no camera")
	else
		add("camera:", cam:GetFullName(), "| viewport:", cam.ViewportSize, "| fov:", cam.FieldOfView, "| blur camera ok:", self._blurCam == cam)
		local eng, engSrc = self:_engineShift(cam)
		local okG, gi = pcall(function() return GuiService:GetGuiInset() end)
		add("shift sources: mouse =", self._shiftCal or "not measured yet (move the mouse)", "| engine/gui inset =", eng, "(" .. engSrc .. ")",
			"| GuiService inset =", okG and gi or "?")
		local used = self:_viewportShift(cam)
		add("shift used:", used, "| source:", self._shiftSource)
		if self._shiftCal and (self._shiftCal - eng).Magnitude > 1 then
			add("note: mouse measurement and engine measurement disagree, the mouse one is used (exact)")
		end
	end
	local gui = self.Gui
	if gui then
		add("gui:", gui:GetFullName(), "| IgnoreGuiInset:", gui.IgnoreGuiInset, "| ScreenInsets:", gui.ScreenInsets,
			"| AbsolutePosition:", gui.AbsolutePosition, "| AbsoluteSize:", gui.AbsoluteSize)
	end
	local d = self._dof
	if d then
		add("DepthOfField: parent =", d.Parent and d.Parent.Name or "nil", "| NearIntensity:", string.format("%.2f", d.NearIntensity),
			"| FocusDistance:", d.FocusDistance, "| InFocusRadius:", d.InFocusRadius)
	else
		add("DepthOfField: none (mode not 'region', size 0 or no camera)")
	end
	local lvl = nil
	pcall(function() lvl = UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value end)
	add("graphics quality level:", lvl or "?", "(DepthOfField needs 8+ or Automatic 0)")
	local parts = 0
	for _, rec in pairs(self._blurRecs) do parts = parts + #rec.parts end
	local targets = cam and self:_blurTargets() or {}
	add("targets:", #targets, "| glass parts:", parts)
	local shift = (cam and self.BlurAlign) and ((self._shiftCal) or self:_engineShift(cam)) or Vector2.zero
	for _, t in ipairs(targets) do
		local f = t.frame
		local rec = self._blurRecs[f]
		add(" -", f.Name, "| gui pos:", f.AbsolutePosition, "| size:", f.AbsoluteSize, "| viewport pos:", f.AbsolutePosition + shift,
			"| radius:", string.format("%.1f", t.radius), "| alpha:", string.format("%.2f", t.alpha), "| parts:", rec and #rec.parts or 0)
	end
	if self.BlurMode ~= "region" then
		add("region blur is not active: switch Blur mode to 'Behind the UI'")
	elseif self.BlurSize <= 0 then
		add("blur size is 0")
	end
	add("check: Blur debug (red plates) -> plates on the UI? yes + no blur = graphics level / DepthOfField, no = send me this report")
	print(table.concat(L, "\n"))
	self:Notify({ Title = "Blur diagnose", Content = #targets .. " target(s), " .. parts .. " part(s), shift source: " .. tostring(self._shiftSource) .. ". Report in the console (F9).", Type = "info" })
	return L
end

function RailUI:SetBlurMode(mode)
	if not BLUR_LABELS[mode] then return end
	self.BlurMode = mode
	self._blurTouched = true -- the user chose a mode: it overrides the automatic default from now on
	if mode ~= "region" then self:_blurClear() end
	self:_applyBlur() -- screen mode: BlurEffect while the main UI is open; the other modes remove it
	if self._blurModeEl and self._blurModeEl.Value ~= BLUR_LABELS[mode] then
		self._blurModeEl:Set(BLUR_LABELS[mode], true)
	end
	if self._popup == "pos" then self:_refreshPos() end
	self:_saveSoon()
end

-- cfg: accent (Color3), glass (Color3), glassTransparency (0-0.9). Colors are baked into the frames -> rebuild
function RailUI:SetTheme(cfg, noRebuild)
	if type(cfg) ~= "table" then return end
	if typeof(cfg.accent) == "Color3" then Theme.Accent = cfg.accent end
	if typeof(cfg.glass) == "Color3" then Theme.Glass = cfg.glass end
	if type(cfg.glassTransparency) == "number" then
		Theme.GlassTransparency = math.clamp(cfg.glassTransparency, 0, 0.9)
	end
	self:_save()
	if not noRebuild then self:_rebuild() end
end

function RailUI:ResetTheme()
	self:SetTheme({
		accent = DEFAULT_THEME.Accent, glass = DEFAULT_THEME.Glass, glassTransparency = DEFAULT_THEME.GlassTransparency,
	})
end

-- destroys and rebuilds the UI (features, flags, pins, positions stay); reopens the popup / main window / feature windows
function RailUI:_rebuild()
	if self._destroyed or self._rebuilding then return end
	self._rebuilding = true
	local popup, tab = self._popup, self._tab
	local mainOpen, mainFeature = self._mainOpen, self._mainFeature
	local setupStep = self._setup and self._setup.step
	local setupSteps = self._setup and self._setup.steps
	local fwSnap = self:_fwSnapshot()

	-- everything that has to look untouched afterwards: scroll positions, main window spot, search text
	local keep = {}
	local mainState
	local M = self.Main
	if M then
		keep["main.content"] = M.Content.CanvasPosition
		keep["main.list"] = M.List.CanvasPosition
		keep["main.grid"] = M.Grid.CanvasPosition
		local sc = self:_screen()
		mainState = { left = sc.X / 2 + M.Rest.X.Offset - M.W / 2, y = M.Rest.Y.Offset, search = M.Search.Text }
	end
	for name, p in pairs(self.Popups) do keep["popup." .. name] = p.Scroll.CanvasPosition end
	for _, w in ipairs(self._fws) do if w.Scroll then keep["win." .. w.Id] = w.Scroll.CanvasPosition end end
	if self._setup then keep.setup = self._setup.Scroll.CanvasPosition end
	self._keepScroll = keep

	for _, w in ipairs(self._fws) do self:_fwKill(w) end
	self._fws = {}
	for _, c in ipairs(self._conns) do c:Disconnect() end
	table.clear(self._conns)
	self:_unbindBlur()
	if self._moveTween then
		self._moveTween:Cancel()
		self._moveTween = nil
	end
	for _, m in ipairs(self._mons) do self:_monKill(m) end
	self.Gui:Destroy()
	self.Main = nil
	self._setup = nil
	self._chips = {}
	self._toasts = {}
	self._popup, self._tab = nil, nil
	self._mainOpen = false
	self._plusOpenState, self._searchOpenState = nil, nil
	self._plusHover, self._searchHover, self._searchFocus = false, false, false
	self._drag, self._dragging, self._listening = nil, false, nil
	self._sliderActive = false
	self._effScale = nil
	self._barHidden = false -- the new bar starts in place, OpenMain hides it again
	self._noIntro = true -- no slide-in / open animation while everything is put back
	self:_build()
	if popup then self:_open(popup, tab) end
	if mainOpen then self:OpenMain(mainFeature, true) end
	if mainState then
		if not self.Main then self:_buildMain() end
		local Mn, sc = self.Main, self:_screen()
		Mn.Rest = UDim2.new(0.5, mainState.left + Mn.W / 2 - sc.X / 2, 0.5, mainState.y)
		Mn.Frame.Position = Mn.Rest
		Mn.Search.Text = mainState.search
	end
	self:_fwRestore(fwSnap)
	self:_monRestore()
	self._noIntro = false
	self._rebuilding = false
	if setupStep then self:OpenSetup(setupStep, true, setupSteps) end
	task.delay(1, function() self._keepScroll = nil end)
end

function RailUI:GetDragMode()
	return self.Mode
end

function RailUI:SetLanguage(lang)
	if not STRINGS[lang] then return end
	self.Language = lang
	self._searchOpenState = nil -- re-apply the placeholder
	self._plusOpenState = nil
	self:_save()
	self:_refreshAll()
end

function RailUI:OnHome(fn)
	table.insert(self._homeCbs, fn)
	return self
end

function RailUI:OnUnload(fn)
	table.insert(self._unloadCbs, fn)
	return self
end

function RailUI:Connect(signal, fn)
	local c = signal:Connect(fn)
	table.insert(self._conns, c)
	return c
end

function RailUI:RequestUnload()
	self:_open(nil)
	local T = self:_t()
	self:Confirm(T.unloadTitle, T.unloadText, T.unload, function() self:Destroy() end)
end

function RailUI:Destroy()
	if self._destroyed then return end
	self._destroyed = true
	for _, id in ipairs(self.FeatureOrder) do
		local f = self.Features[id]
		if f and f.Type == "toggle" and f.State and f.Callback then
			f.State = false
			pcall(f.Callback, false)
		end
	end
	for _, cb in ipairs(self._unloadCbs) do pcall(cb, self) end
	self._mainOpen = false
	self:_ovSet({}) -- UI that a menu covered comes back
	self:_applyRobloxUI() -- give the Roblox UI back
	for _, m in ipairs(self._mons) do
		self:_monKill(m)
		m:_dropSession()
	end
	for _, w in ipairs(self._fws) do self:_fwKill(w) end
	self._fws = {}
	for _, c in ipairs(self._conns) do c:Disconnect() end
	table.clear(self._conns)
	self:_unbindBlur()
	if self._moveTween then self._moveTween:Cancel() end
	local env = getEnv()
	if env.__RailUI == self then env.__RailUI = nil end
	if self._blur then self._blur:Destroy() end
	self:_blurClear()
	self.Gui:Destroy()
end

--// monitor windows ---------------------------------------------------------------------------------
-- a monitor is a glass window that SHOWS something (an image fetched from GitHub, a map, live values) instead of
-- holding controls. it is bound to a toggle: on = visible, off = hidden. it docks next to the toggle that controls it
-- (right of it, left if there is no room). if it would cover the bar it moves up or down, whichever side has room.
-- header: 6-dot grip (drag = move, tap = menu with the same options as the bar), title, X. resize: grip bottom right.
-- once you drag it, it stays where you dropped it (the menu has "Dock to toggle" to bring it back).
local MON_HEAD, MON_MIN_W, MON_MIN_H = 40, 180, 120
local FULL_PAD = 5 -- full screen: distance between the glass frame and the content
local MON_GAP, MON_EDGE = 10, 6
local MON_FIT_NAMES = { "Fit", "Fill", "Stretch" }
local MON_FIT_SCALE = { Fit = Enum.ScaleType.Fit, Fill = Enum.ScaleType.Crop, Stretch = Enum.ScaleType.Stretch }
local MON_CACHE_DIR = "RailHub/cache"
local MON_RANK = { bar = 1, popup = 2, fw = 3, main = 4 } -- which toggle surface wins when several are on screen

local Monitor = {}
Monitor.__index = Monitor

--// image loading (http -> RailHub/cache -> getcustomasset) -------------------------------------------
local function monHash(s)
	local h = 5381
	for i = 1, #s do h = (h * 33 + s:byte(i)) % 4294967296 end
	return string.format("%08x", h)
end

local function monAssetFn()
	if typeof(getcustomasset) == "function" then return getcustomasset end
	if typeof(getsynasset) == "function" then return getsynasset end
	return nil
end

local function monHttpGet(url)
	local req = (typeof(request) == "function" and request) or (typeof(http_request) == "function" and http_request)
		or (typeof(syn) == "table" and typeof(syn.request) == "function" and syn.request) or nil
	if req then
		local ok, res = pcall(req, { Url = url, Method = "GET" })
		if not ok then return nil, tostring(res) end
		if type(res) == "table" then
			if (res.Success == true or res.StatusCode == 200) and type(res.Body) == "string" and #res.Body > 0 then
				return res.Body
			end
			return nil, "HTTP " .. tostring(res.StatusCode or "?")
		end
	end
	local ok, body = pcall(function() return game:HttpGet(url) end)
	if ok and type(body) == "string" and #body > 0 then return body end
	return nil, ok and "empty response" or tostring(body)
end

local function monImageExt(body)
	if body:sub(1, 4) == "\137PNG" then return "png" end
	if body:sub(1, 3) == "\255\216\255" then return "jpg" end
	return nil
end

-- pixel size of a PNG / JPG from its header (Vector2) or nil
local function monImageDims(d)
	if type(d) ~= "string" then return nil end
	local function u32(i)
		local a, b, c, e = d:byte(i, i + 3)
		return a and ((a * 256 + b) * 256 + c) * 256 + e
	end
	local function u16(i)
		local a, b = d:byte(i, i + 1)
		return a and (a * 256 + b)
	end
	if d:sub(1, 4) == "\137PNG" then
		local w, h = u32(17), u32(21)
		if w and h and w > 0 and h > 0 then return Vector2.new(w, h) end
	elseif d:sub(1, 3) == "\255\216\255" then
		local pos, n = 3, #d
		while pos < n do
			if d:byte(pos) ~= 0xFF then
				pos = pos + 1
			else
				local mk = d:byte(pos + 1)
				if mk == 0xFF then
					pos = pos + 1
				elseif mk == 0xD8 or mk == 0x01 or (mk >= 0xD0 and mk <= 0xD7) or mk == 0 then
					pos = pos + 2
				elseif (mk >= 0xC0 and mk <= 0xCF) and mk ~= 0xC4 and mk ~= 0xC8 and mk ~= 0xCC then
					local h, w = u16(pos + 5), u16(pos + 7)
					if w and h and w > 0 and h > 0 then return Vector2.new(w, h) end
					return nil
				else
					local len = u16(pos + 2)
					if not len or len < 2 then return nil end
					pos = pos + 2 + len
				end
			end
		end
	end
	return nil
end

local function monEnsureDir()
	pcall(function()
		if typeof(isfolder) ~= "function" or typeof(makefolder) ~= "function" then return end
		if not isfolder("RailHub") then makefolder("RailHub") end
		if not isfolder(MON_CACHE_DIR) then makefolder(MON_CACHE_DIR) end
	end)
end

-- content id for an ImageLabel, or nil + reason. http(s) links are downloaded once and cached; force = download again
function RailUI:_monResolve(m, src, force)
	m.ImgSize = nil
	if type(src) == "number" then return "rbxassetid://" .. src end
	src = tostring(src)
	if src:match("^%d+$") then return "rbxassetid://" .. src end
	if src:match("^rbxasset") or src:match("^rbxthumb") then return src end
	if not src:match("^https?://") then return nil, "unsupported image source" end
	local asset = monAssetFn()
	if not asset or typeof(writefile) ~= "function" or typeof(isfile) ~= "function" then
		return nil, "this executor has no writefile / getcustomasset"
	end
	monEnsureDir()
	local base = MON_CACHE_DIR .. "/m_" .. monHash(src)
	if not force then
		for _, ext in ipairs({ "png", "jpg" }) do
			local path = base .. "." .. ext
			local okF, has = pcall(isfile, path)
			if okF and has then
				local ok, id = pcall(asset, path)
				if ok and id and id ~= "" then
					if typeof(readfile) == "function" then
						local okR, data = pcall(readfile, path)
						if okR then m.ImgSize = monImageDims(data) end
					end
					return id
				end
			end
		end
	end
	local body, err = monHttpGet(src)
	if not body then return nil, err or "download failed" end
	local ext = monImageExt(body)
	if not ext then return nil, "not a PNG / JPG file (check the link)" end
	m.ImgSize = monImageDims(body)
	local path = base .. "." .. ext
	local okW, errW = pcall(writefile, path, body)
	if not okW then return nil, "writefile failed: " .. tostring(errW) end
	if force then
		-- fresh copy under a new name: the engine keeps showing the old texture for an unchanged path
		m.ReloadN = (m.ReloadN or 0) + 1
		local copy = base .. "_r" .. m.ReloadN .. "." .. ext
		if pcall(writefile, copy, body) then
			path = copy
			m:_dropSession()
			m.SessionFile = copy
		end
	end
	local ok, id = pcall(asset, path)
	if not ok or not id or id == "" then return nil, "getcustomasset failed" end
	return id
end

--// Monitor object ---------------------------------------------------------------------------------------
function Monitor:_dropSession()
	if self.SessionFile and typeof(delfile) == "function" then pcall(delfile, self.SessionFile) end
	self.SessionFile = nil
end

function Monitor:_status(kind, text)
	local s = self.Status
	self.StatusKind = kind
	if not s then return end
	if kind == nil then
		s.Visible = false
		return
	end
	s.Visible = true
	s.Text = text or ""
	s.TextColor3 = kind == "error" and Theme.Danger or Theme.SubText
end

function Monitor:_load(force)
	local rail = self.Rail
	if not self.ImageSrc then return end
	self.LoadToken = (self.LoadToken or 0) + 1
	local token = self.LoadToken
	self:_status("loading", "Loading…")
	task.spawn(function()
		local id, err = rail:_monResolve(self, self.ImageSrc, force)
		if token ~= self.LoadToken or rail._destroyed then return end
		if not id then
			self.Content = nil
			self:_status("error", (err or "Couldn't load the image") .. "\nClick to retry")
			return
		end
		self.Content = id
		self:_showImage(token)
		if not self.ImgSize then -- rbxassetid / number: no file to read, try an EditableImage
			pcall(function()
				local ei = game:GetService("AssetService"):CreateEditableImageAsync(Content.fromUri(id))
				local sz = ei.Size
				ei:Destroy()
				if token == self.LoadToken and sz.X > 0 and sz.Y > 0 then self.ImgSize = Vector2.new(sz.X, sz.Y) end
			end)
		end
	end)
end

function Monitor:_showImage(token)
	local img = self.Img
	if not img or not self.Content then return end
	token = token or self.LoadToken
	img.Image = self.Content
	img.Visible = true
	if img.IsLoaded then
		self:_status(nil)
		return
	end
	self:_status("loading", "Loading…")
	task.spawn(function()
		local t0 = os.clock()
		while token == self.LoadToken and self.Img == img and not img.IsLoaded and os.clock() - t0 < 12 do
			task.wait(0.1)
		end
		if token == self.LoadToken and self.Img == img then self:_status(nil) end
	end)
end

function Monitor:Show()
	self.Dismissed = false
	self.Rail:_monShow(self)
end

function Monitor:Hide()
	self.Rail:_monHide(self)
end

function Monitor:Toggle()
	if self.WantShown then self:Hide() else self:Show() end
end

function Monitor:IsVisible()
	return self.WantShown == true
end

function Monitor:SetTitle(text)
	self.Name = tostring(text)
	if self.Title then self.Title.Text = self.Name end
end

-- http(s) link (GitHub raw), rbxassetid or number
function Monitor:SetImage(src)
	self.ImageSrc = src
	self.Content = nil
	self.ImgSize = nil
	if self.Frame then
		if src then
			self:_load(false)
		elseif self.Img then
			self.Img.Visible = false
		end
	end
end

function Monitor:Reload()
	if self.Frame and self.ImageSrc then self:_load(true) end
end

function Monitor:SetFit(fit)
	if not MON_FIT_SCALE[fit] then return end
	self.Fit = fit
	if self.Img and not self.Full then self.Img.ScaleType = MON_FIT_SCALE[fit] end
	if self.FitEl and self.FitEl.Value ~= fit then self.FitEl:Set(fit, true) end
	self.Rail:_monStore(self)
	self.Rail:_saveSoon()
end

function Monitor:SetSize(w, h)
	local base = self.FullPrev -- in full screen the normal size is the one that counts (the box adapts again by itself)
	local nw = math.max(tonumber(w) or (base and base.w or self.W), MON_MIN_W)
	local nh = math.max(tonumber(h) or (base and base.h or self.H), MON_MIN_H)
	if base then
		self.FullPrev = { w = nw, h = nh }
	else
		self.W, self.H = nw, nh
		if self.Frame then self.Frame.Size = UDim2.fromOffset(self.W, self.H) end
	end
	self.Rail:_monStore(self)
	self.Rail:_saveSoon()
end

function Monitor:SetMode(mode)
	if not MODE_KEYS[mode] or self.Mode == mode then return end
	local rail = self.Rail
	self.Mode = mode
	rail:_monRefreshHandle(self)
	if self.ModeEl then self.ModeEl:Set(rail:_t()[MODE_KEYS[mode]], true) end
	if isSnap(mode) and not self.Docked and self.Frame and self.Cur then
		local x0, x1, y0, y1 = rail:_monRange(self)
		local target = snapPoint(mode, self.Cur, x0, x1, y0, y1)
		rail:_monSetFrac(self, target)
		rail:_monMoveTo(self, target, 0.42, true)
	end
	rail:_monStore(self)
	rail:_saveSoon()
end

function Monitor:GetMode()
	return self.Mode
end

-- back to the toggle that controls it
function Monitor:Dock()
	self.Docked = true
	self.Rail:_monStore(self)
	self.Rail:_saveSoon()
end

-- the Frame you draw into (custom monitors: Build(body, monitor) gets it too); nil while the monitor is hidden
function Monitor:GetBody()
	return self.Body
end

-- signal connection that is cleaned up when the monitor hides / the UI rebuilds (use it inside Build)
function Monitor:Connect(signal, fn)
	local c = signal:Connect(fn)
	table.insert(self.Conns, c)
	return c
end

--// toggle surfaces: where a monitor can dock ------------------------------------------------------------
-- key: "feat:<featureId>" (master switch of a feature) or a toggle element. obj: the row / tile / chip that holds the switch
function RailUI:_regAnchor(key, obj)
	local list = self._anchors[key]
	if not list then
		list = {}
		self._anchors[key] = list
	end
	for i = #list, 1, -1 do
		if not list[i]:IsDescendantOf(self.Gui) then table.remove(list, i) end
	end
	table.insert(list, obj)
	obj.InputBegan:Connect(function(input)
		if not isPress(input) then return end
		local _, cont = self:_surfaceOf(obj)
		self._lastSurface[key] = cont -- the panel the toggle was used in: the monitor docks there (panels outlive re-renders)
	end)
end

-- which panel does this object belong to: "bar" | "popup" | "main" | "fw"
function RailUI:_surfaceOf(obj)
	local cur, M = obj, self.Main
	while cur and cur ~= self.Gui do
		if cur == self.Bar then return "bar", cur end
		if M and cur == M.Frame then return "main", cur end
		if cur.Name == "Popup" then return "popup", cur end
		if cur.Name == "FeatureWindow" then return "fw", cur end
		cur = cur.Parent
	end
	return nil, nil
end

function RailUI:_anchorShown(obj, surf, cont)
	if not self.Gui or not obj:IsDescendantOf(self.Gui) then return false end
	if surf == "bar" and self._barHidden then return false end
	if surf == "main" and not self._mainOpen then return false end
	if surf == "fw" then
		for _, w in ipairs(self._fws) do
			if w.Frame == cont and w.Closing then return false end
		end
	end
	local cur = obj
	while cur and cur ~= self.Gui do
		if cur:IsA("GuiObject") and not cur.Visible then return false end
		cur = cur.Parent
	end
	return obj.AbsoluteSize.X > 0 and obj.AbsoluteSize.Y > 0
end

-- best visible toggle surface of this monitor: the panel it was last used in, then bar > popup > feature window > main window
function RailUI:_monAnchor(m)
	local list = m.Key and self._anchors[m.Key]
	if not list then return nil end
	local pref = self._lastSurface[m.Key]
	local best, bestRank, bestSurf, bestCont
	for i = #list, 1, -1 do
		local obj = list[i]
		local surf, cont = self:_surfaceOf(obj)
		-- the sidebar entry of a feature is not its toggle: the monitor follows the toggle on the open page
		if surf == "main" and self.Main and self.Main.List and obj:IsDescendantOf(self.Main.List) then surf = nil end
		if surf and self:_anchorShown(obj, surf, cont) then
			local rank = MON_RANK[surf]
			if pref and cont == pref then rank = 0 end
			if not best or rank < bestRank then best, bestRank, bestSurf, bestCont = obj, rank, surf, cont end
		end
	end
	return best, bestSurf, bestCont
end

local function monGuiOrigin(gui)
	local ok, o = pcall(function() return gui.AbsolutePosition end)
	return ok and o or Vector2.new(0, 0)
end

local function monRect(obj, origin)
	local p, s = obj.AbsolutePosition, obj.AbsoluteSize
	return { x = p.X - origin.X, y = p.Y - origin.Y, w = s.X, h = s.Y }
end

local function monOverlap(x, y, w, h, r)
	return x < r.x + r.w and x + w > r.x and y < r.y + r.h and y + h > r.y
end

-- left edge of the monitor next to something spanning l..r: its side of the screen first, the other side if there is no room
local function monSideX(l, r, W, scX)
	local roomR = scX - MON_EDGE - (r + MON_GAP)
	local roomL = (l - MON_GAP) - MON_EDGE
	local okR, okL = roomR >= W, roomL >= W
	local useRight
	if okR and okL then
		useRight = (l + r) / 2 < scX / 2
	elseif okR then
		useRight = true
	elseif okL then
		useRight = false
	else
		useRight = roomR >= roomL
	end
	return useRight and (r + MON_GAP) or (l - MON_GAP - W)
end

-- top edge of the monitor so it does not cover the bar: below if there is room (and the bar is in the upper half), else above
local function monClearBar(x, y, W, H, bar, scY)
	if not monOverlap(x, y, W, H, bar) then return y end
	local roomBelow = scY - MON_EDGE - (bar.y + bar.h + MON_GAP)
	local roomAbove = bar.y - MON_GAP - MON_EDGE
	local okB, okA = roomBelow >= H, roomAbove >= H
	local below
	if okB and okA then
		below = (bar.y + bar.h / 2) < scY / 2
	elseif okB then
		below = true
	elseif okA then
		below = false
	else
		below = roomBelow >= roomAbove
	end
	return below and (bar.y + bar.h + MON_GAP) or (bar.y - MON_GAP - H)
end

-- where a docked monitor wants to be (top-left, gui pixels); nil = nothing to dock to
function RailUI:_monDockTarget(m)
	local sc = self:_screen()
	local origin = monGuiOrigin(self.Gui)
	local W, H = m.W, m.H
	local a, surf, cont = self:_monAnchor(m)
	local barRect = (self.Bar and not self._barHidden) and monRect(self.Bar, origin) or nil
	local x, y
	if a then
		local ar, cr = monRect(a, origin), monRect(cont, origin)
		if surf == "bar" then
			-- beside the shortcut (its collapsed size: hovering grows it, the monitor must not wobble), then clear of the bar
			ar.w = ar.h
			x = monSideX(ar.x, ar.x + ar.w, W, sc.X)
			y = monClearBar(x, ar.y, W, H, cr, sc.Y)
		else
			-- a row in a popup / window: beside that panel, level with the row. the main window and its attached feature
			-- window count as one block (the monitor goes beside both, never onto the feature window)
			local gl, gr = cr.x, cr.x + cr.w
			local aw = self:_fwAttached()
			if aw and self.Main and (surf == "main" or cont == aw.Frame) then
				local mr, wr = monRect(self.Main.Frame, origin), monRect(aw.Frame, origin)
				gl, gr = math.min(mr.x, wr.x), math.max(mr.x + mr.w, wr.x + wr.w)
			end
			x = monSideX(gl, gr, W, sc.X)
			y = math.clamp(ar.y, MON_EDGE, math.max(sc.Y - H - MON_EDGE, MON_EDGE))
			if barRect then y = monClearBar(x, y, W, H, barRect, sc.Y) end
		end
	elseif barRect then
		-- no toggle surface on screen (manual monitor): under / over the bar, on the bar's side
		local left = (barRect.x + barRect.w / 2) < sc.X / 2
		x = left and barRect.x or (barRect.x + barRect.w - W)
		y = monClearBar(x, barRect.y, W, H, barRect, sc.Y)
	else
		return m.LastDock
	end
	x = math.clamp(x, MON_EDGE, math.max(sc.X - W - MON_EDGE, MON_EDGE))
	y = math.clamp(y, MON_EDGE, math.max(sc.Y - H - MON_EDGE, MON_EDGE))
	m.LastDock = Vector2.new(x, y)
	return m.LastDock
end

--// position helpers (free placement is stored as a fraction of the free travel range, like the bar) -------------
function RailUI:_monRange(m)
	local s = self:_screen()
	return MARGIN, math.max(s.X - m.W - MARGIN, MARGIN), MARGIN, math.max(s.Y - m.H - MARGIN, MARGIN)
end

function RailUI:_monFreePos(m)
	local x0, x1, y0, y1 = self:_monRange(m)
	return Vector2.new(x0 + (x1 - x0) * m.Frac.x, y0 + (y1 - y0) * m.Frac.y)
end

function RailUI:_monSetFrac(m, p)
	local x0, x1, y0, y1 = self:_monRange(m)
	m.Frac = {
		x = x1 > x0 and math.clamp((p.X - x0) / (x1 - x0), 0, 1) or 0.5,
		y = y1 > y0 and math.clamp((p.Y - y0) / (y1 - y0), 0, 1) or 0.5,
	}
end

function RailUI:_monLocked(m)
	return m.Mode == "lock" or self.WindowsLocked
end

function RailUI:_monStore(m)
	self.MonState[m.Id] = {
		x = m.Frac.x, y = m.Frac.y, w = m.FullPrev and m.FullPrev.w or m.W, h = m.FullPrev and m.FullPrev.h or m.H, mode = m.Mode, docked = m.Docked, fit = m.Fit,
	}
end

-- dur: nil = glide (or instant when it keeps moving, e.g. while the bar is dragged), 0 = instant
function RailUI:_monMoveTo(m, target, dur, force)
	local f = m.Frame
	if not f then return end
	target = Vector2.new(math.floor(target.X + 0.5), math.floor(target.Y + 0.5))
	if not force and m.Cur and m.Cur == target then return end
	local now = os.clock()
	local fast = (now - (m.LastMove or 0)) < 0.15
	m.LastMove = now
	m.Cur = target
	if m.PosTween then
		m.PosTween:Cancel()
		m.PosTween = nil
	end
	local pos = UDim2.fromOffset(target.X, target.Y)
	local d = dur
	if d == nil then d = (fast or self._noIntro) and 0 or 0.3 end
	if d > 0 then
		m.PosTween = tweenEx(f, { Position = pos }, d)
	else
		f.Position = pos
	end
end

-- main window adapts to the docked monitors (see v0.18.0): sideways first, narrower if needed, else the monitor is hidden
function RailUI:_mainAdapt()
	local M = self.Main
	if not M then return end
	local sc = self:_screen()
	if not self._mainOpen then
		for _, m in ipairs(self._mons) do m.NoRoom = false end
		if (M.Squeeze or 0) > 0 and not M.Frame.Visible then -- closed: the window gets its width back
			local left = sc.X / 2 + M.Rest.X.Offset - M.W / 2
			M.W = M.W + M.Squeeze
			M.Squeeze = 0
			left = math.clamp(left, 6, math.max(sc.X - 6 - M.W, 6))
			M.Rest = UDim2.new(0.5, left + M.W / 2 - sc.X / 2, 0.5, M.Rest.Y.Offset)
			M.Frame.Size = UDim2.fromOffset(M.W, M.H)
			M.Frame.Position = M.Rest
			self:_layoutMain()
		end
		return
	end
	if M.Dragging or M.Resizing then return end
	local aw = self:_fwAttached()
	local awW = aw and (aw.W + 10) or 0
	local fullW = M.W + (M.Squeeze or 0)
	local minW = (self.TabView == 3 or M.Narrow) and math.min(gridWidth(2), fullW) or math.min(460, fullW)
	local avail = sc.X - 12
	-- monitors that dock to the main window (or to its attached feature window)
	local need = 0
	for _, m in ipairs(self._mons) do
		m.NoRoom = false
		if m.Frame and not m.Closing and m.Key then
			local _, surf, cont = self:_monAnchor(m)
			if surf == "main" or (surf == "fw" and aw and cont == aw.Frame) then
				local n = m.W + MON_GAP
				if minW + awW + n > avail then m.NoRoom = true else need = math.max(need, n) end
			end
		end
	end
	local squeeze = 0
	if need > 0 and fullW + awW + need > avail then squeeze = fullW + awW + need - avail end
	local newW = fullW - squeeze
	local left = sc.X / 2 + M.Rest.X.Offset - M.W / 2
	local gl = (aw and aw.Side == -1) and (left - awW) or left -- left edge of main + attached window
	local gw = newW + awW
	local hi = math.max(sc.X - 6 - gw, 6)
	if need > 0 then
		local rHi = hi - need -- monitor on the right: the block has to end before it
		local lLo = 6 + need -- monitor on the left
		local okR = gl >= 6 and gl <= rHi
		local okL = gl >= lLo and gl <= hi
		if not okR and not okL then
			local c1 = rHi >= 6 and math.clamp(gl, 6, rHi) or nil
			local c2 = lLo <= hi and math.clamp(gl, lLo, hi) or nil
			if c1 and c2 then gl = math.abs(c1 - gl) <= math.abs(c2 - gl) and c1 or c2 else gl = c1 or c2 or gl end
		end
	else
		gl = math.clamp(gl, 6, hi)
	end
	local mainLeft = (aw and aw.Side == -1) and (gl + awW) or gl
	local widthChanged = math.abs(newW - M.W) >= 0.5
	if not widthChanged and math.abs(mainLeft - left) < 0.5 and squeeze == (M.Squeeze or 0) then return end
	M.Squeeze = squeeze
	M.W = newW
	M.Rest = UDim2.new(0.5, mainLeft + newW / 2 - sc.X / 2, 0.5, M.Rest.Y.Offset)
	tweenEx(M.Frame, { Size = UDim2.fromOffset(newW, M.H), Position = M.Rest }, 0.34)
	if widthChanged then
		self:_layoutMain()
		self:_refreshMain()
	end
	self:_placeAttached(0.34)
end

-- full screen: the content fills the monitor (same size, same spot), the header UI is hidden, only the button stays
function RailUI:_monSetFull(m, on)
	local U = m.UI
	if not m.Frame or not U or m.Closing or (m.Full == true) == on then return end
	if self._monMenu == m then self:_monMenuClose() end
	if m.Drag then
		m.Drag = nil
		self:_monHideGhost(m)
	end
	m.Resize = nil
	m.Full = on
	if on then
		m.FullPrev = { w = m.W, h = m.H }
	elseif m.FullPrev then
		m.W, m.H = m.FullPrev.w, m.FullPrev.h
		m.FullPrev = nil
		tweenEx(m.Frame, { Size = UDim2.fromOffset(m.W, m.H) }, 0.25)
	end
	for _, k in ipairs({ "Header", "Handle", "Title", "Close", "Line", "Grip" }) do
		if U[k] then U[k].Visible = not on end
	end
	U.Body.Position = on and UDim2.fromOffset(FULL_PAD, FULL_PAD) or UDim2.fromOffset(8, MON_HEAD + 6)
	U.Body.Size = on and UDim2.new(1, -2 * FULL_PAD, 1, -2 * FULL_PAD) or UDim2.new(1, -16, 1, -(MON_HEAD + 14))
	U.Body.BackgroundTransparency = on and 1 or Theme.InsetTransparency
	local bst = U.Body:FindFirstChildOfClass("UIStroke")
	if bst then bst.Enabled = not on end
	if m.Img then m.Img.ScaleType = on and Enum.ScaleType.Crop or MON_FIT_SCALE[m.Fit] end -- no bars, even without a known size
	U.FS.Position = on and UDim2.new(1, -(FULL_PAD + 10), 0, FULL_PAD + 10) or UDim2.new(1, -8, 0, MON_HEAD + 10)
	for _, c in ipairs(U.FSIcon:GetChildren()) do c:Destroy() end
	if on then Icons.FullscreenExit(U.FSIcon, Theme.Text) else Icons.Fullscreen(U.FSIcon, Theme.Text) end
	if on then self:_monFullFit(m) end
end

-- full screen: the box takes the aspect ratio of the shown image (bigger side stays, the other shrinks)
function RailUI:_monFullFit(m)
	local base, sz = m.FullPrev, m.ImgSize
	if not (m.Full and base and m.Frame) then return end
	local w, h = base.w, base.h
	if sz and sz.X > 0 and sz.Y > 0 and m.Img and m.Img.Visible and m.Content then
		local ar = sz.X / sz.Y
		local bw, bh = w - 2 * FULL_PAD, h - 2 * FULL_PAD -- the body has FULL_PAD on every side in full screen
		if bw / bh > ar then
			w = math.max(math.floor(bh * ar + 0.5) + 2 * FULL_PAD, MON_MIN_W)
		else
			h = math.max(math.floor(bw / ar + 0.5) + 2 * FULL_PAD, MON_MIN_H)
		end
	end
	if math.abs(w - m.W) < 0.5 and math.abs(h - m.H) < 0.5 then return end
	m.W, m.H = w, h
	tweenEx(m.Frame, { Size = UDim2.fromOffset(w, h) }, 0.25)
end

-- Escape: leaves the full screen of a monitor. true when there was one
function RailUI:_monExitFull()
	for _, m in ipairs(self._mons) do
		if m.Full and m.Frame and not m.Closing then
			self:_monSetFull(m, false)
			return true
		end
	end
	return false
end

-- is the toggle of this monitor on screen in the main window (list view: the open page, features-only: tile / feature window)?
function RailUI:_monInMain(m)
	if not self._mainOpen or not m.Key then return false end
	local a, surf = self:_monAnchor(m)
	return a ~= nil and (surf == "main" or surf == "fw")
end

-- within 60 px of the main window (or its attached feature window), or overlapping it? (72 px to come back: no flicker)
function RailUI:_monNearMain(m)
	local M = self.Main
	if not M or not m.Frame then return false end
	local sc = self:_screen()
	local pad = m.NearGated and 72 or 60
	local cur = m.Cur or Vector2.new(m.Frame.Position.X.Offset, m.Frame.Position.Y.Offset)
	local rects = {
		{ x = sc.X / 2 + M.Rest.X.Offset - M.W / 2, y = sc.Y / 2 + M.Rest.Y.Offset - M.H / 2, w = M.W, h = M.H },
	}
	local aw = self:_fwAttached()
	if aw and aw.Home then
		table.insert(rects, { x = aw.Home.X, y = aw.Home.Y, w = aw.W, h = aw.Frame.Size.Y.Offset })
	end
	for _, r in ipairs(rects) do
		if monOverlap(cur.X, cur.Y, m.W, m.H, { x = r.x - pad, y = r.y - pad, w = r.w + 2 * pad, h = r.h + 2 * pad }) then
			m.NearGated = true
			return true
		end
	end
	m.NearGated = false
	return false
end

-- is the monitor hidden right now? (not the toggle: the monitor comes back by itself)
-- main open: a monitor beside its toggle is shown; any other monitor is hidden while it is close to / over the main window
function RailUI:_monGate(m)
	if m.NoRoom then return true end
	if not self._mainOpen then
		m.NearGated = false
		return false
	end
	if self:_monInMain(m) then
		m.NearGated = false
		return false
	end
	return self:_monNearMain(m)
end

function RailUI:_monSetGated(m, on)
	if not m.Frame or m.Closing or (m.Gated == true) == on then return end
	m.Gated = on
	m.GateTok = (m.GateTok or 0) + 1
	local tok = m.GateTok
	if on then
		if self._monMenu == m then self:_monMenuClose() end
		tweenEx(m.Frame, { GroupTransparency = 1 }, 0.15)
		task.delay(0.17, function()
			if m.Gated and m.GateTok == tok and m.Frame and not m.Closing then m.Frame.Visible = false end
		end)
	else
		m.Frame.Visible = true
		tweenEx(m.Frame, { GroupTransparency = 0 }, 0.18)
	end
end

function RailUI:_monTick()
	if self._destroyed or #self._mons == 0 then return end
	self:_mainAdapt()
	for _, m in ipairs(self._mons) do
		if m.Frame and not m.Closing then
			if m.Full then self:_monFullFit(m) end -- new image / reload: adapt again
			local gate = self:_monGate(m)
			local was = m.Gated == true
			self:_monSetGated(m, gate)
			if not gate and not m.Drag and not m.Resize then
				-- main open + its toggle on screen there: beside the toggle (also a free placed monitor);
				-- otherwise where it belongs: its dock, or its free spot
				local target
				if m.Docked or self:_monInMain(m) then target = self:_monDockTarget(m) end
				if not target and not m.Docked then target = self:_monFreePos(m) end
				if target then
					if was then self:_monMoveTo(m, target, 0, true) else self:_monMoveTo(m, target) end -- back from hidden: no glide
				end
			end
			if m.MenuOpen then self:_monPlaceMenu(m) end
		end
	end
end

--// snap preview for a dragged monitor ---------------------------------------------------------------------------
function RailUI:_monShowGhost(m, target)
	local g = m.Ghost
	if not g then return end
	m.GhostToken = (m.GhostToken or 0) + 1
	m.GhostTarget = target
	g.Size = UDim2.fromOffset(m.W, m.H)
	g.Position = UDim2.fromOffset(target.X, target.Y)
	g.Visible = true
	tween(g, { BackgroundTransparency = 0.86 }, 0.18)
	tween(g:FindFirstChildOfClass("UIStroke"), { Transparency = 0.35 }, 0.18)
end

function RailUI:_monUpdateGhost(m, target)
	local g = m.Ghost
	if not g or m.GhostTarget == target then return end
	m.GhostTarget = target
	TweenService:Create(g, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		{ Position = UDim2.fromOffset(target.X, target.Y) }):Play()
end

function RailUI:_monHideGhost(m)
	local g = m.Ghost
	if not g then return end
	m.GhostTarget = nil
	tween(g, { BackgroundTransparency = 1 }, 0.18)
	tween(g:FindFirstChildOfClass("UIStroke"), { Transparency = 1 }, 0.18)
	local token = (m.GhostToken or 0) + 1
	m.GhostToken = token
	task.delay(0.22, function()
		if m.GhostToken == token and m.Ghost == g and not self._destroyed then g.Visible = false end
	end)
end

function RailUI:_monDragStart(m)
	if m.PosTween then
		m.PosTween:Cancel()
		m.PosTween = nil
	end
	if self._monMenu == m then self:_monMenuClose() end
	local p = Vector2.new(m.Frame.Position.X.Offset, m.Frame.Position.Y.Offset)
	m.Cur = p
	if isSnap(m.Mode) then
		local x0, x1, y0, y1 = self:_monRange(m)
		self:_monShowGhost(m, snapPoint(m.Mode, p, x0, x1, y0, y1))
	end
end

function RailUI:_monDragEnd(m)
	local x0, x1, y0, y1 = self:_monRange(m)
	local target = m.Cur
	local snap = isSnap(m.Mode)
	if snap then
		target = snapPoint(m.Mode, m.Cur, x0, x1, y0, y1)
		self:_monHideGhost(m)
	end
	m.Docked = false -- dropped by hand: stays there until "Dock to toggle"
	self:_monSetFrac(m, target)
	self:_monStore(m)
	self:_saveSoon()
	self:_monMoveTo(m, target, snap and 0.42 or 0, true)
end

--// menu (only what fits a monitor: window mode, dock, lock, image fit / reload) ----------------------------------
function RailUI:_monRefreshHandle(m)
	local h = m.HandleIcon
	if not h or not h.Parent then return end
	for _, c in ipairs(h:GetChildren()) do c:Destroy() end
	if self:_monLocked(m) then Icons.Lock(h, Theme.SubText) else Icons.Grip(h, Theme.SubText) end
end

function RailUI:_refreshMonMenu()
	local m = self._monMenu
	if not m or not m.Menu then return end
	-- this monitor's own entries (window mode, dock, image fit / reload) + the drag lock; nothing of the bar's settings
	local els = table.clone(m.MenuFeat.Elements)
	if self._lockEl then table.insert(els, self._lockEl) end
	m.Menu.Header.Text = m.Name:upper()
	m.Menu.Header.Visible = true
	self:_renderPage(m.Menu.Scroll, { Id = "rail.mon." .. m.Id, Elements = els }, { width = 318, bare = true, key = "popup.mon" })
	m.Menu.Resize()
end

function RailUI:_monPlaceMenu(m)
	local mf, f = m.Menu and m.Menu.Frame, m.Frame
	if not mf or not f then return end
	local sc = self:_screen()
	local a = { x = f.Position.X.Offset, y = f.Position.Y.Offset, w = f.Size.X.Offset, h = f.Size.Y.Offset }
	local pw, ph = 330, mf.Size.Y.Offset
	local key = string.format("%.0f|%.0f|%.0f|%.0f|%.0f|%.0f|%.0f", a.x, a.y, a.w, a.h, ph, sc.X, sc.Y)
	if key == m.MenuKey then return end -- cached: called every frame while the menu is open
	m.MenuKey = key
	local c = self:_menuChoose(a, pw, ph, m)
	mf.AnchorPoint = Vector2.new(0, 0)
	mf.Position = UDim2.fromOffset(c.x, c.y)
	self:_ovSet(c.hit)
end

function RailUI:_monMenuOpen(m)
	if not m.Menu or self._monMenu == m then return end
	self:_open(nil)
	if self._monMenu then self:_monMenuClose() end
	self._monMenu = m
	m.MenuOpen = true
	m.Backdrop.Visible = true
	m.Menu.Frame.Visible = true
	self:_refreshMonMenu()
	m.MenuKey = nil
	self:_monPlaceMenu(m)
	m.Menu.Scale.Scale = 0.94
	tween(m.Menu.Scale, { Scale = 1 }, 0.18)
end

function RailUI:_monMenuClose()
	local m = self._monMenu
	if not m then return end
	self._monMenu = nil
	m.MenuOpen = false
	m.MenuKey = nil
	if m.Backdrop then m.Backdrop.Visible = false end
	if m.Menu then m.Menu.Frame.Visible = false end
	self:_ovSet({}) -- covered UI comes back
end

--// building / showing / hiding ------------------------------------------------------------------------------------
function RailUI:_monBuild(m, instant)
	if m.Frame or self._destroyed or not self.Gui then return end
	instant = instant or self._noIntro
	local frame = create("CanvasGroup", {
		Name = "Monitor", Size = UDim2.fromOffset(m.W, m.H), BackgroundTransparency = 1,
		GroupTransparency = instant and 0 or 1, ZIndex = 5, Parent = self.Gui,
	})
	m.Frame = frame
	m.Closing = false
	m.Gated, m.NoRoom, m.Full, m.NearGated = false, false, false, false
	glassLayer(frame, 22, { transparency = Theme.GlassTransparency - 0.17 })
	m.Scale = create("UIScale", { Scale = instant and 1 or 0.92, Parent = frame })

	-- header: grip (6 dots) | title | X. dragging the title area moves it too
	local header = create("TextButton", {
		Name = "Header", Size = UDim2.new(1, 0, 0, MON_HEAD), BackgroundTransparency = 1, Text = "",
		AutoButtonColor = false, ZIndex = 2, Parent = frame,
	})
	local handle = create("TextButton", {
		Name = "Handle", Position = UDim2.fromOffset(8, (MON_HEAD - 36) / 2), Size = UDim2.fromOffset(22, 36),
		AutoButtonColor = false, Text = "", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1,
		BorderSizePixel = 0, ZIndex = 3, Parent = frame,
	}, { corner(11) })
	m.HandleIcon = iconHolder(handle)
	interactive(handle, 1, 0.88, 0.94)
	self:_monRefreshHandle(m)
	m.Title = create("TextLabel", {
		Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -(38 + 44), 0, MON_HEAD), BackgroundTransparency = 1,
		Text = m.Name, TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3, Parent = frame,
	})
	local closeBtn = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0, MON_HEAD / 2), Size = UDim2.fromOffset(28, 28),
		AutoButtonColor = false, Text = "", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1,
		BorderSizePixel = 0, ZIndex = 3, Parent = frame,
	}, { corner(UDim.new(1, 0)) })
	Icons.Close(iconHolder(closeBtn), Theme.Text)
	interactive(closeBtn, 1, 0.88, 0.92)
	closeBtn.Activated:Connect(function()
		m.Dismissed = true -- stays closed until its toggle is switched on again
		self:_monHide(m)
	end)
	local line = create("Frame", {
		Position = UDim2.fromOffset(12, MON_HEAD), Size = UDim2.new(1, -24, 0, 1), BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 2, Parent = frame,
	})

	-- body
	local body = create("Frame", {
		Name = "Body", Position = UDim2.fromOffset(8, MON_HEAD + 6), Size = UDim2.new(1, -16, 1, -(MON_HEAD + 14)),
		BackgroundColor3 = Theme.Inset, BackgroundTransparency = Theme.InsetTransparency, BorderSizePixel = 0,
		ClipsDescendants = true, ZIndex = 2, Parent = frame,
	}, { corner(14), stroke(0.93) })
	m.Body = body
	m.Img = create("ImageLabel", {
		Name = "Image", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = "", Visible = false,
		ScaleType = MON_FIT_SCALE[m.Fit], ZIndex = 2, Parent = body,
	}, { corner(14) })
	m.Status = create("TextButton", {
		Name = "Status", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
		TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 13, TextWrapped = true, Visible = false, ZIndex = 4,
		Parent = body,
	}, { create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }) })
	m.Status.Activated:Connect(function()
		if m.StatusKind == "error" then m:Reload() end
	end)

	-- resize grip (bottom right): width + height, the top-left corner stays
	local grip = create("TextButton", {
		Name = "Resize", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -6, 1, -6), Size = UDim2.fromOffset(24, 24),
		BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 6, Parent = frame,
	})
	Icons.ResizeGrip(iconHolder(grip), Theme.SubText)
	interactive(grip, 1, 1, 0.9)
	grip.InputBegan:Connect(function(input)
		if not isPress(input) or m.Resize or m.Drag then return end
		if m.PosTween then
			m.PosTween:Cancel()
			m.PosTween = nil
		end
		local p = frame.Position
		m.Cur = Vector2.new(p.X.Offset, p.Y.Offset)
		m.Resize = {
			input = input, start = Vector2.new(input.Position.X, input.Position.Y), w = m.W, h = m.H,
			px = p.X.Offset, py = p.Y.Offset,
		}
	end)

	-- full screen button: right below the X (in full screen: top right corner of the screen)
	local fsBtn = create("TextButton", {
		Name = "Fullscreen", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, MON_HEAD + 10),
		Size = UDim2.fromOffset(28, 28), AutoButtonColor = false, Text = "", BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 0.55, BorderSizePixel = 0, ZIndex = 7, Parent = frame,
	}, { corner(UDim.new(1, 0)), stroke(0.85) })
	local fsHolder = iconHolder(fsBtn)
	Icons.Fullscreen(fsHolder, Theme.Text)
	interactive(fsBtn, 0.55, 0.35, 0.92)
	fsBtn.Activated:Connect(function() self:_monSetFull(m, not m.Full) end)
	m.UI = {
		Header = header, Handle = handle, Title = m.Title, Close = closeBtn, Line = line, Grip = grip, Body = body,
		FS = fsBtn, FSIcon = fsHolder,
	}

	-- snap preview, click-away layer and menu live outside the CanvasGroup
	m.Ghost = create("Frame", {
		Name = "MonSnapPreview", Size = UDim2.fromOffset(m.W, m.H), BackgroundColor3 = Theme.Accent,
		BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 4, Parent = self.Gui,
	}, {
		corner(22),
		create("UIStroke", { Color = Theme.Accent, Thickness = 2, Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }),
	})
	m.Backdrop = create("TextButton", {
		Name = "MonBackdrop", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
		Visible = false, ZIndex = 48, Parent = self.Gui,
	})
	m.Backdrop.Activated:Connect(function() self:_monMenuClose() end)
	m.Menu = self:_makePopup(self.Gui, 1)
	m.Menu.Frame.ZIndex = 50
	m.Menu.OnResize = function()
		if self._monMenu == m then
			m.MenuKey = nil
			self:_monPlaceMenu(m)
		end
	end

	-- drag: grip (tap = menu) or the title area
	local function beginDrag(input, withMenu)
		if not isPress(input) or m.Drag or m.Resize or self._dialog then return end
		local p = frame.Position
		m.Drag = {
			input = input, start = Vector2.new(input.Position.X, input.Position.Y),
			origin = Vector2.new(p.X.Offset, p.Y.Offset), moved = false, menu = withMenu,
		}
	end
	handle.InputBegan:Connect(function(input) beginDrag(input, true) end)
	header.InputBegan:Connect(function(input) beginDrag(input, false) end)

	table.insert(m.Conns, UserInputService.InputChanged:Connect(function(input)
		local d = m.Drag
		if d then
			if input ~= d.input and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
			local delta = Vector2.new(input.Position.X, input.Position.Y) - d.start
			if not d.moved then
				if self:_monLocked(m) or delta.Magnitude < 6 then return end
				d.moved = true
				self:_monDragStart(m)
			end
			local x0, x1, y0, y1 = self:_monRange(m)
			local p = Vector2.new(math.clamp(d.origin.X + delta.X, x0, x1), math.clamp(d.origin.Y + delta.Y, y0, y1))
			m.Cur = p
			frame.Position = UDim2.fromOffset(p.X, p.Y)
			if isSnap(m.Mode) then self:_monUpdateGhost(m, snapPoint(m.Mode, p, x0, x1, y0, y1)) end
			return
		end
		local rs = m.Resize
		if rs then
			if input ~= rs.input and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
			local dv = Vector2.new(input.Position.X, input.Position.Y) - rs.start
			local sc = self:_screen()
			local nw = math.floor(math.clamp(rs.w + dv.X, MON_MIN_W, math.max(sc.X - rs.px - MON_EDGE, MON_MIN_W)))
			local nh = math.floor(math.clamp(rs.h + dv.Y, MON_MIN_H, math.max(sc.Y - rs.py - MON_EDGE, MON_MIN_H)))
			m.W, m.H = nw, nh
			frame.Size = UDim2.fromOffset(nw, nh)
		end
	end))
	table.insert(m.Conns, UserInputService.InputEnded:Connect(function(input)
		local function same(x)
			return x ~= nil and (input == x
				or (input.UserInputType == Enum.UserInputType.MouseButton1 and x.UserInputType == Enum.UserInputType.MouseButton1))
		end
		local d = m.Drag
		if d and same(d.input) then
			m.Drag = nil
			if d.moved then
				self:_monDragEnd(m)
			elseif d.menu then
				if self._monMenu == m then self:_monMenuClose() else self:_monMenuOpen(m) end
			end
		end
		local rs = m.Resize
		if rs and same(rs.input) then
			m.Resize = nil
			self:_monStore(m)
			self:_saveSoon()
		end
	end))

	-- content
	if m.ImageSrc then
		if m.Content then m:_showImage() else m:_load(false) end
	elseif not m.Def.Build then
		m:_status("empty", "Nothing to show")
	end
	if m.Def.Build then
		task.spawn(function()
			local ok, err = pcall(m.Def.Build, body, m)
			if not ok then
				warn("[RailUI] monitor '" .. m.Id .. "' Build error: " .. tostring(err))
				m:_status("error", "Build error: " .. tostring(err))
			end
		end)
	end

	-- first placement is instant (the toggle surface may still re-render, the tick corrects it)
	local target = (m.Docked and self:_monDockTarget(m)) or self:_monFreePos(m)
	m.Cur = Vector2.new(math.floor(target.X + 0.5), math.floor(target.Y + 0.5))
	m.LastMove = os.clock()
	frame.Position = UDim2.fromOffset(m.Cur.X, m.Cur.Y)
	if not instant then
		tweenEx(frame, { GroupTransparency = 0 }, 0.22)
		tweenEx(m.Scale, { Scale = 1 }, 0.4, Enum.EasingStyle.Back)
	end
end

-- no animation, keeps the definition (rebuild / destroy)
function RailUI:_monKill(m)
	for _, c in ipairs(m.Conns) do c:Disconnect() end
	m.Conns = {}
	if self._monMenu == m then
		self._monMenu = nil
		self:_ovSet({})
	end
	m.MenuOpen = false
	if m.PosTween then
		m.PosTween:Cancel()
		m.PosTween = nil
	end
	for _, k in ipairs({ "Frame", "Ghost", "Backdrop" }) do
		if m[k] then pcall(function() m[k]:Destroy() end) end
		m[k] = nil
	end
	if m.Menu then pcall(function() m.Menu.Frame:Destroy() end) end
	m.Menu, m.Body, m.Img, m.Status, m.Title, m.HandleIcon, m.Scale = nil, nil, nil, nil, nil, nil, nil
	if m.FullPrev then
		m.W, m.H = m.FullPrev.w, m.FullPrev.h
		m.FullPrev = nil
	end
	m.Drag, m.Resize, m.Closing = nil, nil, false
end

function RailUI:_monShow(m, instant)
	if self._destroyed or m.Removed then return end
	local was = m.WantShown
	m.WantShown = true
	if m.Frame and m.Closing then
		m.Closing = false
		m.Token += 1 -- cancels the pending destroy
		tweenEx(m.Frame, { GroupTransparency = 0 }, 0.18)
		tweenEx(m.Scale, { Scale = 1 }, 0.3, Enum.EasingStyle.Back)
	elseif not m.Frame then
		self:_monBuild(m, instant)
	end
	if not was and m.Def.OnShow then fireCallback(m.Def.OnShow, m) end
end

function RailUI:_monHide(m)
	local was = m.WantShown
	m.WantShown = false
	if was and m.Def.OnHide then fireCallback(m.Def.OnHide, m) end
	local f = m.Frame
	if not f or m.Closing then return end
	m.Closing = true
	if self._monMenu == m then self:_monMenuClose() end
	if m.Drag then
		m.Drag = nil
		self:_monHideGhost(m)
	end
	m.Resize = nil
	m.Token += 1
	local t = m.Token
	tweenEx(f, { GroupTransparency = 1 }, 0.18)
	if m.Scale then tweenEx(m.Scale, { Scale = 0.94 }, 0.2) end
	task.delay(0.22, function()
		if m.Token == t and m.Closing and not self._destroyed then self:_monKill(m) end
	end)
end

-- after a rebuild: bring back what was open
function RailUI:_monRestore()
	for _, m in ipairs(self._mons) do
		if m.WantShown and not m.Frame then self:_monBuild(m, true) end
	end
end

--// toggle binding ------------------------------------------------------------------------------------------------
function RailUI:_monSyncOne(m)
	if m.Removed or self._destroyed then return end
	local want
	if m.Binding == "feature" then
		local f = self.Features[m.FeatureId]
		if f then want = f.State == true end
	elseif m.Binding == "element" then
		want = m.Toggle.Value == true
	end
	if want == nil then return end
	if want and not m.LastWant then m.Dismissed = false end -- switched on again: a closed monitor opens again
	m.LastWant = want
	if want and not m.Dismissed then self:_monShow(m) else self:_monHide(m) end
end

function RailUI:_monSyncAll()
	for _, m in ipairs(self._mons) do
		if m.Binding then self:_monSyncOne(m) end
	end
end

--// public api ------------------------------------------------------------------------------------------------------
--[[
    rail:AddMonitor({
        Id = "map", Name = "Map",
        Feature = "esp",                  -- id (or handle) of the toggle feature that controls it: on = open, off = closed
        -- Toggle = someToggleElement,    -- or bind it to one specific toggle element (feature:AddToggle) instead
        Image = "https://raw.githubusercontent.com/user/repo/refs/heads/main/map.png",   -- PNG / JPG link, rbxassetid or number
        Build = function(body, mon) end,  -- custom content: draw into `body` (use mon:Connect(signal, fn) for loops)
        Size = Vector2.new(340, 220),     -- start size (the user can resize, it is saved)
        Fit = "Fit",                      -- "Fit" | "Fill" | "Stretch" (also in the monitor's menu)
        Visible = false,                  -- manual monitors (no Feature / Toggle): start open
        OnShow = function(mon) end, OnHide = function(mon) end,
    })
    mon:Show() mon:Hide() mon:Toggle() mon:IsVisible() mon:SetImage(url) mon:Reload() mon:SetTitle("...")
    mon:SetSize(w, h) mon:SetMode("snap" | "corner" | "free" | "lock") mon:Dock() mon:GetBody()
    rail:GetMonitor(id)  rail:RemoveMonitor(id)
]]
function RailUI:AddMonitor(def)
	assert(type(def) == "table" and def.Id, "[RailUI] AddMonitor needs an Id")
	local id = tostring(def.Id)
	if self:GetMonitor(id) then self:RemoveMonitor(id) end
	local st = type(self.MonState[id]) == "table" and self.MonState[id] or {}
	local size = typeof(def.Size) == "Vector2" and def.Size or Vector2.new(340, 220)
	local m = setmetatable({
		Rail = self, Id = id, Name = tostring(def.Name or id), Def = def, Conns = {},
		ImageSrc = def.Image,
		W = math.max(tonumber(st.w) or size.X, MON_MIN_W), H = math.max(tonumber(st.h) or size.Y, MON_MIN_H),
		Mode = MODE_KEYS[st.mode] and st.mode or "snap",
		Docked = st.docked ~= false,
		Frac = { x = math.clamp(tonumber(st.x) or 0.5, 0, 1), y = math.clamp(tonumber(st.y) or 0.5, 0, 1) },
		Fit = MON_FIT_SCALE[st.fit] and st.fit or (MON_FIT_SCALE[def.Fit] and def.Fit or "Fit"),
		WantShown = false, Token = 0, LoadToken = 0,
	}, Monitor)

	if type(def.Toggle) == "table" and def.Toggle.Kind == "toggle" then
		m.Binding, m.Toggle, m.Key = "element", def.Toggle, def.Toggle
		local prev = def.Toggle.OnChange
		def.Toggle.OnChange = function(v)
			if prev then fireCallback(prev, v) end
			self:_monSyncOne(m)
		end
	elseif def.Feature ~= nil then
		local fid = tostring(type(def.Feature) == "table" and def.Feature.Id or def.Feature)
		m.Binding, m.FeatureId, m.Key = "feature", fid, "feat:" .. fid
	end

	-- the menu: this monitor's own entries, then the bar's options (see _refreshMonMenu)
	local T = self:_t()
	local feat = setmetatable({
		Rail = self, Id = "rail.mon." .. id, Name = m.Name, Category = "Rail UI", Tags = {}, Internal = true,
		Type = "page", State = false, Elements = {},
	}, Feature)
	m.MenuFeat = feat
	local modeNames, modeOrder = modeLabels(T), MODE_ORDER
	m.ModeEl = feat:AddDropdown({
		Name = T.windowMode, Options = modeNames, Default = T[MODE_KEYS[m.Mode]],
		Callback = function(label)
			for i, n in ipairs(modeNames) do
				if n == label then m:SetMode(modeOrder[i]) end
			end
		end,
	})
	if m.Binding then
		feat:AddButton({ Name = "Dock to toggle", ButtonText = "DOCK", Callback = function() m:Dock() end })
	end
	if def.Image ~= nil then
		m.FitEl = feat:AddDropdown({
			Name = "Image fit", Options = MON_FIT_NAMES, Default = m.Fit,
			Callback = function(v)
				if v then m:SetFit(v) end
			end,
		})
		feat:AddButton({ Name = "Reload image", ButtonText = "RELOAD", Callback = function() m:Reload() end })
	end

	table.insert(self._mons, m)
	if m.Binding then
		self:_monSyncOne(m)
	elseif def.Visible == true then
		m:Show()
	end
	return m
end

function RailUI:GetMonitor(id)
	for _, m in ipairs(self._mons) do
		if m.Id == id and not m.Removed then return m end
	end
	return nil
end

function RailUI:RemoveMonitor(id)
	for i, m in ipairs(self._mons) do
		if m.Id == id then
			m.Removed = true
			m.WantShown = false
			self:_monKill(m)
			m:_dropSession()
			table.remove(self._mons, i)
			break
		end
	end
	return self
end

return RailUI
