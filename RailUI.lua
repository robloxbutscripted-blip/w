--[[
    RailUI v0.30.2 - liquid glass bar + main window for Universal Rail Hub (executor build)

    v0.30.2: blur behind the UI fits better
      - DepthOfField smears a plate edge further to the sides than up / down: "Blur inset" (9 px, top / bottom) and "Blur inset sides" (+4 px at full
        strength, left / right) are measured so that the soft edge ends at the border of the UI. saved insets of older versions are replaced once
      - "Blur inset over sky" (default 0): more inset on a side with open sky behind it (3 rays per side, nothing hit within 3000 studs)
      - "No sun glare" (default off): a panel the sun sits behind is left out of the blur for that moment (the blurred sun turns into a white glare)
      - rounded corners of the blur: 9 slices instead of 5
      - monitors: Grid and the arrangement "Below bar" are on by default. picking no arrangement is saved as "none"

    v0.30.1: whatever darkens the screen (tutorial, assistant, question) now does it up to the real edges, beside the camera notch as well

    v0.30.0: everything opens again where you left it, tutorials
      - the main window remembers how far every list, page, tile view, status and column of the monitors tab was scrolled. closing it, another view, another
        page, a search or another theme does not lose the place any more. in the lists it is the row that counts: a longer "Last used" moves nothing
      - the window that was open beside the main window comes back with it
      - rail:KeepScroll(scroll, key) does the same for a scroll frame of your own (custom windows). call it again after its content was rebuilt
      - rail:StartTour(true): a short tutorial, it points at the real buttons of the bar and of the main window. rail:AutoTour() shows it once. "Show tutorial"
        is in the settings, too
      - rail:ShowTour({ Id = "mine", Steps = { { Title =, Text =, Anchor = function() return button end, Main = true, Hint = "tap" } } }) for your own

    v0.29.0: the bar has a row of its own in the grid, the gap can be set, the header of a monitor lies in its window
      - the row of the bar is exactly as high as the bar and has its own columns, the fields below (above) it begin one gap away from it. beside the bar and
        the buttons of Roblox it is the same gap. a monitor dragged into this row gets one field high, dragged out it has its size again
      - rail:SetMonitorGap(px), "Gap" in the monitors tab: 0 to 24 px, 10 = like before. everyone keeps his fields
      - rail:SetMonitorInside(on), "Buttons inside the window", on by default: without "content only" the six dots, the title and the buttons are on the upper
        edge inside the window, the content begins below them. nothing opens outside of the window any more. off: like before, above or below the window
      - status monitors show their picture in every size from two fields up, the rows are below it

    v0.28.0: a grid for the monitors, a text field keeps what you type
      - rail:SetMonitorGrid(true), "Grid" in the monitors tab and in the menu of every monitor: like widgets on a home screen. all monitors move onto fields
        of about 50 x 50 px with 10 px between them and get whole fields as their size. only the content counts, header and frame come on top
      - drag one: the outline shows its fields, the others make room. pull its corner: field by field. arrangements and S / M / L work in the grid, too
      - the bar or a button comes in the way, one more monitor is switched on: they make room and are back afterwards
      - a locked monitor keeps its place and its size, the others go around it
      - off: everyone stays exactly where he is and can be moved and sized freely again
      - in the grid the header lies above or below the content, where nothing is. no room on both sides: a tap on the monitor shows it for a moment
      - text fields: a page is never drawn again while the cursor is in one of its fields (it was after 2 s, the text was gone). the feature searches
        clear themselves 3 s after you have left them, not while you are still typing
      - a free monitor keeps its upper left corner when you pull the lower right one. it slid aside as soon as you let go

    v0.27.5: the search of the main window does not jump any more
      - it moves together with the edge of the window when that gets wider or narrower (features <-> monitors, other view, status column, feature window).
        it had its final width at once while the window was still on its way

    v0.27.4: settings of a monitor beside the monitors tab
      - "Settings" of a monitor opens the page of its feature as a window right or left of the main window, in every view. the monitors tab stays open.
        tapped again: closes it, another monitor: the window shows that page
      - content only: a short tap on the monitor shows the round button that leads back, too (it took a long press)

    v0.27.3: icons only = the same page, a smaller window
      - the page in the middle is as wide in the icons-only view as in the view with names: the window is narrower by what the sidebar saves (116 px).
        with an open status column it goes down to 623 px instead of 739, without one to 344 instead of 460
      - the column is open or folded in both views alike: changing the view only folds it where the screen is too small for the view with names

    v0.27.2: resizing together with the status column
      - the width of the status column is worked out fresh with every change of the window: after a page with a status the
        features-only view could not get narrower than page + column any more, and jumped there as soon as it was pulled
      - the window follows the finger with an open column, too. too narrow for page + column: the column folds, wide enough
        again: it opens. a column folded with the arrows stays folded
      - only the height was pulled: the width stays. a pull starts where the window is seen, also while it still moves
      - the tiles of the features-only view follow the width while it is pulled, not only when it is let go
      - the monitors tab has its own width (saved: mainMonW), it no longer changes the width of the feature pages
      - a monitor docked to the window no longer squeezes the page to nothing beside the open column

    v0.27.1: monitors come to rest
      - soft edges of the lists in monitors are really soft: what is in the list fades out itself, no dark strip lies on it any more. no CanvasGroup, the
        text stays sharp. RailUI.SoftEdges(scroll) for lists of the host
      - many monitors on a small screen: moving one no longer sends all the others through the screen and back. it is worked out first whether there is
        room for everyone, and whoever stands well stays. the jump button or the top bar of Roblox being gone for a moment moves nobody
      - tab "Monitors": the pictures of the arrangements stay while the page is refreshed and are only drawn again when they really look different,
        and they get their new width while you resize the window (they were cut off at the right edge)

    v0.19.18: monitor screen edge
      - only the outer frame goes up to the screen edge, the content keeps the frame's width (8 px) as a margin, also in full screen

    v0.19.17: monitor header flips, content reaches the screen edge
      - after letting go, the header (6 dots / title / X) goes to the top or the bottom of the content, whichever overlaps less
      - the content can be dragged to the screen edges (frame and header may leave the screen while dragging)

    v0.19.16: sliders, Roblox menu, auto blur
      - no page rebuild while a slider is dragged (a callback that set another element destroyed the slider mid-drag)
      - RobloxGui (holds the Roblox menu) is never hidden; hiding pauses while the menu is open
      - "Auto" blur no longer guesses from the frame rate: graphics level Automatic counts as high

    v0.19.15: automatic blur, no default shortcuts
      - Blur mode "Auto" (default): device + graphics level decide between "Behind the UI" and "Full screen", also while running
      - nothing is pinned to the bar on a first run; older save files lose their pins once

    v0.19.14: monitor placement follows the content
      - only the content box keeps clear of the bar / Roblox buttons (drag, snap, lock, dock to bar). the header and frame may
        overlap them, so full screen shows the content exactly where it was dragged and toggling never moves it

    v0.19.13: monitor look
      - no black inset box any more: a monitor is the same glass as the bar (accent / tint / transparency apply), in
        full screen the glass is fitted to the content

    v0.19.12: monitor full screen + lock to bar
      - full screen only hides the header (6 dots / title / X / line), the glass frame and the resize grip. the content keeps
        exactly its size and image fit (the box no longer grows or takes the image's aspect ratio)
      - 6-dot menu of a monitor: "Lock to bar" keeps it beside / above / below the bar, "Position at bar" picks the side
        (Auto = where the most space is). API: mon:SetBarLock(on), mon:SetBarSide("Auto"|"Above"|"Below"|"Left"|"Right")

    v0.27.0: second tab in the main window (right of the view button) with everything about the monitors: a list to switch them on and off, the screen in
      small (drag = move, white dot = size, onto another one = change places), small / medium / large / own size, content only, what they do while the menu
      is open, 19 arrangements drawn with your monitors (one tap), your own arrangements, undo. rail:OpenMonitors(), rail:SetMonitorLayout("right"),
      rail:AddMonitorEntry({ ... }) for monitors that are made later
      an arrangement stays: whoever is switched on later joins in, the bar moves: they make room. a monitor that you drag out of it is on its own
      while the menu is open one rule counts for all monitors: all of them beside it if there is room, otherwise all of them go away until it is closed
      nothing but content: the monitor uses the space up to the edge, its round button hides after a moment (hold the monitor: it is back, pull it: move),
      and it stays like that after a restart. AddMonitor({ Sizes, OnTouch })
      the main window may be as high as the screen (6 px left above and below)
      no room for all: they come down together, large > medium > small. a free monitor beside the bar only steps aside while the search makes the bar
      wide, then it is back at its place. RailUI.Upper(text): capital letters with umlauts and Cyrillic, used for all headings
    v0.26.0: several monitors: everyone that is locked / docked to the bar (or to its toggle) gets a place of its own. the first one stands where it
      would stand alone, the next ones beside it, in line, with their header on the free side. no room for all: they get smaller until it fits and grow
      back later (the chosen size is kept). the same spot of the bar always gives the same picture. a dragged monitor shows where it will land and
      snaps to its neighbours. rail:ArrangeMonitors() docks all of them to the bar
      the menu opens: what hangs on the bar steps aside, without room it goes away together with the bar. AddMonitor({ Page = featureId }): stays in
      view while its own page is open. mon:SetMenuMode("Auto" | "Stay" | "Hide")
      text in monitors is sharp in every size (they only sit in a CanvasGroup while they fade)
      the background blur goes away together with the UI (rail:SetVisible(false), Photo Mode)
      every search field has an x that clears it: RailUI.ClearButton(field, box, { ... }) for your own ones. the feature searches (bar, main window)
      clear themselves 3 seconds after you have left them and the results (rail.SearchKeep = seconds, false = never), they also find the
      LookupKey of a feature (its English name), "anti fling" finds "Anti-Fling", small and big letters are the same in every alphabet
      AddDropdown({ Empty = "Automatic" }): text while nothing is picked. AddTextbox({ Search = true }): with an x
    v0.25.4: a free monitor treats everything that lies on it like the edge of the screen: it slides out by the shortest way and turns its header to
      the free side. bar, other monitors, windows and the Roblox buttons count, more with rail:AddObstacle(guiObject). while you drag it waits
    v0.25.3: one touch moves one thing: what lies on top. a monitor that is not docked stays where it is, whatever the bar or the main window does.
      "Hide Roblox UI" is on by default on phones and tablets only. the bar opens into the window edge by edge: first the width, then the height,
      quick start and a long soft landing, no overshoot
    v0.25.2: rail:SetMorph(on), rail:SetMorphSpeed(1): off = the window fades in like before. a feature window that is moving to the other side of the
      main window cannot be pressed or dragged until it has arrived
    v0.25.1: the bar turns into the main window (and back): one shape on the way, moved by a spring, can be turned around at any moment
    v0.25.0: dragging glides (bar, main window, feature windows, monitors); a feature window never lies on the main window anymore (offsets are
      whole pixels, the window took the wrong side because of half a pixel); features-only view: box layout, size and centered text
      (rail:SetTiles({ Layout = "beside", Size = 1.2, Center = false })); new home and search sign
    v0.24.0: real icons: the icon font every Roblox client brings for its own menus (nothing is downloaded). for your own features:
      AddFeature({ Icon = RailUI.Glyph.wrap("music-note") }). RailUI.Icons = the icons of the library. the old drawings stay as replacement
      for a client without that font
    v0.23.4: AddMonitor({ MinSize = Vector2.new(132, 84) }): how small this monitor may get. very low ones have the full screen button in
      the header, so it never lies on the resize corner
      "Hide Roblox UI while the menu is open" leaves the other windows and buttons of the hub alone: one that was switched off in the
      menu came back when the menu was closed
    v0.23.3: windows of entries that have no page: favorite star behind the name, like on a page. a long name gets a little smaller
      before it is cut off
    v0.23.2: "Auto" blur: phones and tablets (iOS too) always get the full screen blur, their clients do not render DepthOfField.
      Settings -> "Blur mode" says which one is used right now and why. the full screen blur survives a replaced camera
      windows of entries that have no page (AddFeature({ Window = id })): Pin button in the header like every other window.
      long words for "Pin" (German, Russian) no longer stick out of the button: a pin icon instead
    v0.23.1: page header: no room for name, star and pin switch in one row (narrow window, long name, long word for "Pin")
      = the pin switch gets its own row below, the star no longer lies on the word
    v0.23.0: custom windows: one that was opened while the main window was closed docks beside it as soon as the main window
      opens (it used to lie on top) and goes back to the middle when it closes; a window the user dragged stays where it is.
      small screens: the window gets narrower than its MinWidth instead of covering the main window. rotation / other
      screen size: main window and docked window are fitted again
    v0.22.0: every slider: the value stands in a text box (type your own value), a round x resets it to the default.
      AddSlider({ Reset = value of the x (default: Default), Free = { min, max } = typed values may go beyond the track })
    v0.21.3: monitors: Release = function(body, mon), called right before the body is destroyed
    v0.21.2: option list of a dropdown with search has soft edges like every other scroll frame,
      the lists end above the resize grip in the corner
    v0.21.1: dropdowns: Search = true (search field, options scroll in a box), Format = function(option) return text, small end
      (what the user sees; the value stays the option itself)
    v0.21.0: order, tree, favorites
      - AddFeature: Sort = number (position everywhere), Parent = any key + Short = "name" (indented under the entry above it
        in the names view), Window = custom window id (tapping the entry / tile / pin opens that window), LookupKey
      - the dot on an entry / tile is a switch: ring = off, filled = on. it does not open the page
      - star (page heading, tiles) = favorite. Favorites and Last used (4) are groups at the top; last used only changes
        when the main window opens. rail:SetFavorite(id, on), rail:IsFavorite(id), rail:MigrateId(old, new)
    v0.20.4: features-only view: every status (AddStatus) is a tile of its own, right behind the feature it belongs to. it
      opens in its own window (attach / drag away / collapse like a feature window) and keeps updating after main closed
    v0.20.3: the arrows of the status column have straight arms and a sharp tip
    v0.20.2: status column: two arrows in the middle of the right edge open / fold it (no round button any more).
      - they and their strip are only there when the open feature has a status. right = opens, left = folds
      - the main window has no width bars any more (the arrows sit there), the corner grip does width + height
    v0.20.1: the status column extends the window to the side (open / folded), see below. no more growing the saved size
    v0.20.0: status column + width grips
      - rail:AddStatus({ Category = "Combat" or Features = { ids }, Title, Preview = function(box, ctx) end, Rows = function()
        return { { "Name", true / false / "text" / number, Color3? }, { Section = "Teams" }, ... } end })
        the main window (icons / icons + names view) gets a third column on the right while a feature of that status is
        open: title, a preview box (ctx:Connect(signal, fn) runs only while the column is on screen) and live rows
        (re-read 4x per second, redrawn only when something changed). booleans show On / Off, a Color3 shows a swatch
      - the column EXTENDS the window to the side: the page keeps its width, the window gets wider by the column
        (the left edge stays, it only moves left when the right side would leave the screen). the size the user chose
        (corner / width grip) is never changed by it
      - two modes: open and folded (a thin strip with a double arrow). open by itself when the screen has room for
        window + column, folded when the window would have to get narrower for it. the arrows fold / opens
        it by hand (kept for the session; opening it without room makes the page narrower, never the saved size)
      - rail:SetStatusPanel(false) turns the column off (saved), rail:GetStatusPanel()
      - custom windows: AddWindow({ ..., ResizeWidth = true, MinWidth = 300 }) adds two bars (width only) on the side away
        from the main window. an attached window grows only into the free room next to the main window. the width is saved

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
RailUI.Version = "0.30.2"
RailUI.Tour = true -- 0.30.0: rail:StartTour(), rail:ShowTour(def), rail:KeepScroll(scroll, key)
RailUI.MonitorGrid = true -- 0.28.0: rail:SetMonitorGrid(on)
RailUI.MonitorGap = true -- 0.29.0: rail:SetMonitorGap(px), rail:SetMonitorInside(on)
RailUI.MonitorPack = true -- 0.26.0: several monitors at the bar never lie on each other
RailUI.IconFont = true -- 0.24.0: RailUI.Glyph, RailUI.Icons
RailUI.MonitorMinSize = true -- 0.23.4: AddMonitor({ MinSize = Vector2 })
RailUI.StatusPanel = true -- 0.20.0: rail:AddStatus (status column in the main window); the hub checks these two
RailUI.WidthGrip = true -- 0.20.0: width grip on the right edge of the main window / custom windows (ResizeWidth)
RailUI.WindowDock = true -- 0.23.0: custom windows always end up beside the main window (opened before it, small screens, rotation)
RailUI.SliderBox = true -- 0.22.0: sliders with a value box (typing) and a round x (reset); AddSlider({ Reset = 5, Free = { min, max } })
RailUI.MonitorRelease = true -- 0.21.3: AddMonitor({ Release = function(body, mon) end })
RailUI.DropdownFade = true -- 0.21.2: soft edges in the option list of a dropdown with search
RailUI.DropdownSearch = true -- 0.21.1: AddDropdown({ Search = true, Format = function(option) return text, smallText end })
RailUI.Tree = true -- 0.21.0: Sort / Parent / Short / Window on features, favorites, last used, quick switches
RailUI.StatusTiles = true -- 0.20.4: status tile + window in the features-only view
RailUI.StatusArrows = 2 -- 0.20.3: pointed double arrow on the right edge instead of the round fold button
RailUI.StatusFold = true -- 0.20.1: status column extends the window to the side, open / folded
RailUI.MonitorBarLock = true -- the hub checks these two to reject an older Gist build
RailUI.MonitorGlass = true
RailUI.MonitorOverlap = true
RailUI.AutoBlur = true
RailUI.SliderHold = true
RailUI.HeaderFlip = true
RailUI.MonitorEdge = true
RailUI.CustomHeader = true -- custom windows support FullBleed / Header
RailUI.CustomMinHeight = true -- custom windows support MinHeight
RailUI.AntiFlicker = 2 -- hub checks this: in-place label updates, no page rebuild per SetText

local MARGIN = 12 -- distance to the screen edge when snapped
local FW_HEAD = 44 -- feature window: header height
local TAB_WIDE, TAB_TWO, TAB_WANT = 620, 430, 700 -- monitors tab: window width for three columns, for two, the width it takes if the screen has room for it
local MAIN_MIN = 460 -- narrowest main window without a feature window or a status column (view with names)
local SIDE_ICONS, SIDE_NAMES = 52, 168 -- sidebar: icons only, icons + names
local SIDE_CUT = SIDE_NAMES - SIDE_ICONS -- the window is that much narrower in the icons-only view: the page keeps its width
local STATUS_W, STATUS_GAP, STATUS_FOLD = 232, 17, 30 -- status column: width, gap + line before it, edge strip with the arrows (always there)
local FW_RATIO = 3 -- main window : feature window width (3 = 3:1, 4 = 4:1)
local FW_MIN_W, FW_MAX_W = 250, 320 -- the feature window never gets narrower / wider than this

-- features-only grid, proportional: a tile keeps (about) its size, a wider window shows MORE columns instead of bigger tiles
local GRID_GAP, GRID_PAD = 8, 42 -- gap, window width the tiles do not use (12 + 12 + 10 + 8)
local GRID_MIN = 298 -- narrowest main window in this view
local TILE = { w = 124, h = 86, k = 1, beside = false, center = true } -- ideal size; k = size, beside = name next to the icon (rail:SetTiles)
local function gridCols(w) -- window width -> columns
	return math.max(math.floor((w - GRID_PAD + GRID_GAP) / (TILE.w + GRID_GAP) + 0.5), 1)
end
local function gridWidth(cols) -- columns -> window width that fits them exactly
	return cols * TILE.w + (cols - 1) * GRID_GAP + GRID_PAD
end
local FW_MIN_H = 140
-- blur modes (Settings -> "Blur mode"); the strength is the "Background blur" slider
local BLUR_ORDER = { "auto", "screen", "region", "off" }
local BLUR_LABELS = {
	auto = "Auto (device + graphics)",
	screen = "Full screen (main UI open)",
	region = "Behind the UI (PC only)",
	off = "Off",
}
local BLUR_DEFAULT_SIZE = 16 -- blur strength on a fresh install (0-24)
-- 0.30.2 measured with the red plates at strength 24: DepthOfField smears a plate edge ~14 px up / down and ~20 px
-- to the sides (screen px, ~1.5 per UI px). insets = half of that, so the soft edge ends at the border of the UI
local BLUR_DEFAULT_INSET = 9 -- px, see RailUI.BlurInset (was 4)
local BLUR_DEFAULT_INSET_X = 4 -- px at full strength on top of BlurInset for left + right, see RailUI.BlurInsetX
local BLUR_DEFAULT_INSET_FAR = 0 -- px at full strength over open sky, see RailUI.BlurInsetFar (off: rarely needed)
local BLUR_INSET_VER = 3 -- saved insets of an older version are replaced by the new defaults once

local function getEnv()
	local ok, env = pcall(function() return getgenv and getgenv() end)
	return (ok and env) or _G
end

-- saved graphics level 1-10, 0 = Automatic, nil = not readable
local function graphicsLevel()
	local ok, lvl = pcall(function()
		return UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
	end)
	return (ok and type(lvl) == "number") and lvl or nil
end

-- does this client render the blur behind the UI (glass parts + DepthOfField)? only the PC clients do.
-- iOS, Android, consoles and Linux ignore DepthOfField on every graphics level: the glass parts would cost frames and blur nothing
local DOF_PLATFORMS = { Windows = true, UWP = true, OSX = true }
local NO_PLATFORM = { None = true, [""] = true }
local function isPhone() -- phone or tablet. a PC with a touch screen is a PC
	local ok, name = pcall(function() return UserInputService:GetPlatform().Name end)
	if ok and type(name) == "string" and not NO_PLATFORM[name] then return name == "IOS" or name == "Android" end
	return UserInputService.TouchEnabled and not (UserInputService.KeyboardEnabled and UserInputService.MouseEnabled)
end
local function rendersDof()
	local ok, name = pcall(function() return UserInputService:GetPlatform().Name end)
	if ok and type(name) == "string" and not NO_PLATFORM[name] then return DOF_PLATFORMS[name] == true end
	-- the executor does not tell the platform: a touch screen without a mouse or keyboard is a phone or tablet
	return not (UserInputService.TouchEnabled and not (UserInputService.KeyboardEnabled and UserInputService.MouseEnabled))
end

-- "Auto" blur: behind the UI where it is rendered (PC, graphics level 8+), everything else gets the full screen BlurEffect
local function autoBlurMode(highGfx, mobile)
	if mobile or not rendersDof() then return "screen" end
	return highGfx and "region" or "screen"
end

--// theme ------------------------------------------------------------------
local Theme = {
	Glass = Color3.fromRGB(0, 0, 0),
	GlassTransparency = 0.30,
	Item = Color3.new(0, 0, 0), -- white tint on glass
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
		favorites = "Favorites", recent = "Last used", addShortcut = "Add shortcut", pinned = "Pinned", pin = "Pin", general = "General", run = "RUN",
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
		morph = "Bar to menu", morphSpeed = "Menu speed", tileLayout = "Box layout", tileAbove = "Icon above name", tileBeside = "Icon next to name", tileSize = "Box size", tileCenter = "Centered text", settings = "Settings", secInterface = "Interface", secTheme = "Theme", secHub = "Hub",
		monitors = "Monitors", monPlaces = "Arrangements", monMine = "My arrangements", monSet = "Mine %d", monEvery = "All monitors", monPage = "SETTINGS", monContent = "Content only",
		monUndo = "Undo", monSave = "Save", monAllOff = "ALL OFF", monBack = "BACK ON", monNone = "Nothing is on. Tap a monitor in the list.",
		monMore = "Every status can be here, too: tap the screen beside its name.", monShow = "Show on the screen",
		monHelp = "Drag = move, white dot = size, onto another one = swap", monLater = "It is there as soon as you close the menu.",
		monGrid = "Grid", monGap = "Gap", monInside = "Buttons inside the window", monHelpGrid = "Drag = move, white dot = size, the others make room",
		sizeS = "Small", sizeM = "Medium", sizeL = "Large", sizeOwn = "Own", menuBeside = "Auto", menuGone = "Hide", menuStays = "Stay",
		lay_bar = "At the bar", lay_below = "Below bar", lay_leftOf = "Left of bar", lay_rightOf = "Right of bar", lay_above = "Above bar", lay_right = "Right column",
		lay_left = "Left column", lay_both = "Both sides", lay_top = "Top row", lay_middle = "Top middle", lay_bottom = "Bottom row", lay_corners = "Corners",
		lay_angleRight = "Angle right", lay_angleLeft = "Angle left", lay_compact = "Compact", lay_big = "Big + small", lay_half = "Half screen", lay_full = "Full screen", lay_free = "As it is",
		monLock = "Lock to bar", monSide = "Position at bar", monDockBar = "Dock to bar", monDockToggle = "Dock to toggle", monDock = "DOCK",
		monAll = "Arrange all monitors", monArrange = "ARRANGE", monMenu = "While the menu is open", menuAuto = "Automatic", menuStay = "Stays", menuHide = "Hidden", monFit = "Image fit", monReload = "Reload image", monReloadGo = "RELOAD",
		sideAuto = "Auto", sideAbove = "Above", sideBelow = "Below", sideLeft = "Left", sideRight = "Right",
		runSetup = "Run setup", start = "START", resetTheme = "Reset theme", reset = "RESET",
	},
}
-- other languages: add STRINGS.xx = { ... }, missing keys fall back to English
STRINGS.de = {
	search = "Suchen…", noResults = "Keine Ergebnisse", pinHeader = "SHORTCUTS HINZUFÜGEN",
	favorites = "Favoriten", recent = "Zuletzt benutzt", addShortcut = "Shortcut hinzufügen", pinned = "Angeheftet", pin = "Anheften", general = "Allgemein", run = "START",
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
	morph = "Leiste zu Menü", morphSpeed = "Menü-Tempo", tileLayout = "Box-Aufbau", tileAbove = "Icon über dem Namen", tileBeside = "Icon neben dem Namen", tileSize = "Box-Größe", tileCenter = "Text zentriert", settings = "Einstellungen", secInterface = "Oberfläche", secTheme = "Design", secHub = "Hub",
	monitors = "Monitore", monPlaces = "Anordnungen", monMine = "Meine Anordnungen", monSet = "Eigene %d", monEvery = "Alle Monitore", monPage = "EINSTELLUNGEN", monContent = "Nur Inhalt",
	monUndo = "Rückgängig", monSave = "Speichern", monAllOff = "ALLE AUS", monBack = "WIEDER AN", monNone = "Nichts ist an. Tippe links einen Monitor an.",
	monMore = "Auch jeder Status kann hier rein: Tippe neben seinem Namen auf den Bildschirm.", monShow = "Auf dem Bildschirm zeigen",
	monHelp = "Ziehen = verschieben, weißer Punkt = Größe, auf einen anderen = tauschen", monLater = "Ist da, sobald du das Menü schließt.",
	monGrid = "Raster", monGap = "Abstand", monInside = "Leiste im Fenster", monHelpGrid = "Ziehen = verschieben, weißer Punkt = Größe, die anderen machen Platz",
	sizeS = "Klein", sizeM = "Mittel", sizeL = "Groß", sizeOwn = "Eigene", menuBeside = "Auto", menuGone = "Weg", menuStays = "Bleibt",
	lay_bar = "An der Leiste", lay_below = "Unter Leiste", lay_leftOf = "Links davon", lay_rightOf = "Rechts davon", lay_above = "Über Leiste", lay_right = "Rechte Spalte",
	lay_left = "Linke Spalte", lay_both = "Beide Seiten", lay_top = "Obere Reihe", lay_middle = "Oben Mitte", lay_bottom = "Untere Reihe", lay_corners = "Ecken",
	lay_angleRight = "Winkel rechts", lay_angleLeft = "Winkel links", lay_compact = "Kompakt", lay_big = "Groß + klein", lay_half = "Halbes Bild", lay_full = "Ganzes Bild", lay_free = "So wie jetzt",
	monLock = "An Leiste fixieren", monSide = "Seite der Leiste", monDockBar = "An Leiste andocken", monDockToggle = "An Schalter andocken", monDock = "ANDOCKEN",
	monAll = "Alle Monitore anordnen", monArrange = "ANORDNEN", monMenu = "Bei offenem Menü", menuAuto = "Automatisch", menuStay = "Bleibt da", menuHide = "Ausgeblendet", monFit = "Bildanpassung", monReload = "Bild neu laden", monReloadGo = "LADEN",
	sideAuto = "Auto", sideAbove = "Oben", sideBelow = "Unten", sideLeft = "Links", sideRight = "Rechts",
	runSetup = "Einrichtung starten", start = "START", resetTheme = "Design zurücksetzen", reset = "ZURÜCK",
}
STRINGS.ru = {
	search = "Поиск…", noResults = "Ничего не найдено", pinHeader = "ДОБАВИТЬ ЯРЛЫКИ",
	favorites = "Избранное", recent = "Недавние", addShortcut = "Добавить ярлык", pinned = "Закреплено", pin = "Закрепить", general = "Общее", run = "ПУСК",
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
	morph = "Панель в меню", morphSpeed = "Темп меню", tileLayout = "Вид блоков", tileAbove = "Иконка над именем", tileBeside = "Иконка рядом с именем", tileSize = "Размер блоков", tileCenter = "Текст по центру", settings = "Настройки", secInterface = "Интерфейс", secTheme = "Тема", secHub = "Хаб",
	monitors = "Мониторы", monPlaces = "Расстановка", monMine = "Мои расстановки", monSet = "Моя %d", monEvery = "Все мониторы", monPage = "НАСТРОЙКИ", monContent = "Только содержимое",
	monUndo = "Отменить", monSave = "Сохранить", monAllOff = "ВЫКЛ.", monBack = "ВЕРНУТЬ", monNone = "Ничего не включено. Нажмите на монитор слева.",
	monMore = "Здесь может быть и любой статус: нажмите на экран рядом с его названием.", monShow = "Показать на экране",
	monHelp = "Тянуть = двигать, белая точка = размер, на другой = поменять", monLater = "Появится, когда закроете меню.",
	monGrid = "Сетка", monGap = "Отступ", monInside = "Кнопки внутри окна", monHelpGrid = "Тянуть = двигать, белая точка = размер, остальные уступают место",
	sizeS = "Мал.", sizeM = "Средн.", sizeL = "Больш.", sizeOwn = "Свой", menuBeside = "Авто", menuGone = "Скрыть", menuStays = "Оставить",
	lay_bar = "У панели", lay_below = "Под панелью", lay_leftOf = "Левее панели", lay_rightOf = "Правее панели", lay_above = "Над панелью", lay_right = "Справа",
	lay_left = "Слева", lay_both = "По бокам", lay_top = "Сверху", lay_middle = "Сверху центр", lay_bottom = "Снизу", lay_corners = "По углам",
	lay_angleRight = "Угол справа", lay_angleLeft = "Угол слева", lay_compact = "Компактно", lay_big = "Большой + малые", lay_half = "Пол-экрана", lay_full = "Весь экран", lay_free = "Как сейчас",
	monLock = "Закрепить у панели", monSide = "Сторона панели", monDockBar = "Поставить к панели", monDockToggle = "Поставить к кнопке", monDock = "ПОСТАВИТЬ",
	monAll = "Расставить все мониторы", monArrange = "РАССТАВИТЬ", monMenu = "При открытом меню", menuAuto = "Авто", menuStay = "Остаётся", menuHide = "Скрыт", monFit = "Вписывание", monReload = "Загрузить заново", monReloadGo = "ЗАГРУЗИТЬ",
	sideAuto = "Авто", sideAbove = "Сверху", sideBelow = "Снизу", sideLeft = "Слева", sideRight = "Справа",
	runSetup = "Запустить настройку", start = "СТАРТ", resetTheme = "Сбросить тему", reset = "СБРОС",
}
-- the tutorial (tour.lua)
for lang, add in pairs({
	en = {
		tourShow = "Show tutorial", tourDone = "Done", tourOf = "%d of %d",
		tourDots = "Six dots", tourDotsText = "Drag here to move the bar. Tap to open its settings.",
		tourLock = "Lock", tourLockText = "The bar is locked. Tap to open its settings, there you can unlock it.",
		tourStatus = "Status", tourStatusText = "The double arrow shows and hides the status of the feature.",
		tourHome = "Home", tourHomeText = "Opens the main window with all features.",
		tourSearch = "Search", tourSearchText = "Type the name of a feature and tap it to switch it on or off. The arrow beside it opens its page.",
		tourPlus = "Plus", tourPlusText = "Puts features on the bar. Tap one there to open its switch and settings.",
		tourQuit = "Quit", tourQuitText = "Ends the whole hub. It asks you first.",
		tourViews = "Views and monitors", tourViewsText = "The left button changes the view: icons, list or tiles. The right one puts monitors on your screen.",
		tourView = "Views", tourViewText = "Changes the view: icons, list or tiles.",
		tourRow = "Features", tourRow1 = "Tap an icon to open the page of the feature. The arrow on a heading folds the group.",
		tourRow2 = "Tap a row to open its page. The small circle switches the feature at once. The arrow on a heading folds the group.",
		tourRow3 = "Tap a tile to open the feature beside the window. The small circle switches it at once. The arrow on a heading folds the group.",
		tourStar = "Star and Pin", tourStarText = "The star puts a feature at the top of the list. Pin puts it on the bar.",
		tourStar3 = "Star", tourStar3Text = "Puts a feature at the top.",
		tourWindow = "Window", tourWindowText = "Drag the upper edge to move it, the lower right corner to resize it. X takes you back to the bar.",
		tourKeyText = "%s hides and shows everything.",
	},
	de = {
		tourShow = "Tutorial zeigen", tourDone = "Fertig", tourOf = "%d von %d",
		tourDots = "Sechs Punkte", tourDotsText = "Hier ziehen verschiebt die Leiste. Antippen öffnet ihre Einstellungen.",
		tourLock = "Schloss", tourLockText = "Die Leiste ist gesperrt. Antippen öffnet ihre Einstellungen, dort kannst du sie entsperren.",
		tourStatus = "Status", tourStatusText = "Der Doppelpfeil zeigt den Status der Funktion und blendet ihn wieder aus.",
		tourHome = "Haus", tourHomeText = "Öffnet das Hauptfenster mit allen Funktionen.",
		tourSearch = "Suche", tourSearchText = "Gib den Namen einer Funktion ein und tippe sie an, um sie ein- oder auszuschalten. Der Pfeil daneben öffnet ihre Seite.",
		tourPlus = "Plus", tourPlusText = "Legt Funktionen auf die Leiste. Antippen öffnet dort Schalter und Einstellungen.",
		tourQuit = "Beenden", tourQuitText = "Beendet den ganzen Hub. Er fragt vorher nach.",
		tourViews = "Ansicht und Monitore", tourViewsText = "Der linke Knopf wechselt die Ansicht: Icons, Liste oder Kacheln. Der rechte bringt Monitore auf deinen Bildschirm.",
		tourView = "Ansicht", tourViewText = "Wechselt die Ansicht: Icons, Liste oder Kacheln.",
		tourRow = "Funktionen", tourRow1 = "Tippe ein Icon an, um die Seite der Funktion zu öffnen. Der Pfeil an einer Überschrift klappt die Gruppe zu.",
		tourRow2 = "Tippe eine Zeile an, um ihre Seite zu öffnen. Der kleine Kreis schaltet die Funktion sofort. Der Pfeil an einer Überschrift klappt die Gruppe zu.",
		tourRow3 = "Tippe eine Kachel an, um die Funktion neben dem Fenster zu öffnen. Der kleine Kreis schaltet sie sofort. Der Pfeil an einer Überschrift klappt die Gruppe zu.",
		tourStar = "Stern und Anheften", tourStarText = "Der Stern holt eine Funktion ganz nach oben in die Liste. Anheften legt sie auf die Leiste.",
		tourStar3 = "Stern", tourStar3Text = "Holt eine Funktion ganz nach oben.",
		tourWindow = "Fenster", tourWindowText = "Zieh am oberen Rand, um es zu verschieben, und an der Ecke unten rechts für die Größe. Das X bringt dich zurück zur Leiste.",
		tourKeyText = "%s blendet alles aus und wieder ein.",
	},
	ru = {
		tourShow = "Показать обучение", tourDone = "Готово", tourOf = "%d из %d",
		tourDots = "Шесть точек", tourDotsText = "Потяни здесь, чтобы передвинуть панель. Нажатие открывает её настройки.",
		tourLock = "Замок", tourLockText = "Панель закреплена. Нажатие открывает её настройки, там её можно разблокировать.",
		tourStatus = "Статус", tourStatusText = "Двойная стрелка показывает и скрывает статус функции.",
		tourHome = "Дом", tourHomeText = "Открывает главное окно со всеми функциями.",
		tourSearch = "Поиск", tourSearchText = "Введи название функции и нажми на неё, чтобы включить или выключить. Стрелка рядом открывает её страницу.",
		tourPlus = "Плюс", tourPlusText = "Кладёт функции на панель. Нажатие там открывает переключатель и настройки.",
		tourQuit = "Выход", tourQuitText = "Закрывает весь хаб. Сначала он спросит.",
		tourViews = "Вид и мониторы", tourViewsText = "Левая кнопка меняет вид: иконки, список или плитки. Правая выводит мониторы на экран.",
		tourView = "Вид", tourViewText = "Меняет вид: иконки, список или плитки.",
		tourRow = "Функции", tourRow1 = "Нажми на иконку, чтобы открыть страницу функции. Стрелка у заголовка сворачивает группу.",
		tourRow2 = "Нажми на строку, чтобы открыть страницу. Маленький круг сразу переключает функцию. Стрелка у заголовка сворачивает группу.",
		tourRow3 = "Нажми на плитку, чтобы открыть функцию рядом с окном. Маленький круг сразу переключает её. Стрелка у заголовка сворачивает группу.",
		tourStar = "Звезда и закрепление", tourStarText = "Звезда поднимает функцию в начало списка. Закрепление кладёт её на панель.",
		tourStar3 = "Звезда", tourStar3Text = "Поднимает функцию в самое начало.",
		tourWindow = "Окно", tourWindowText = "Тяни за верхний край, чтобы передвинуть, и за правый нижний угол, чтобы изменить размер. X возвращает к панели.",
		tourKeyText = "%s скрывает и показывает всё.",
	},
}) do
	for k, v in pairs(add) do STRINGS[lang][k] = v end
end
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

-- capital letters, umlauts and Cyrillic too (string.upper only knows A-Z)
do
	local big = { ["ä"] = "Ä", ["ö"] = "Ö", ["ü"] = "Ü", ["ё"] = "Ё" }
	local lo, up = "абвгдежзийклмнопрстуфхцчшщъыьэюя", "АБВГДЕЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ"
	for i = 1, #lo, 2 do big[lo:sub(i, i + 1)] = up:sub(i, i + 1) end
	function RailUI.Upper(text)
		return (string.upper(tostring(text)):gsub("[\195\208\209][\128-\191]", big))
	end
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

local function fold(s) -- lower case, also for letters outside of ASCII (string.lower leaves them alone). "anti fling" finds "Anti-Fling"
	return (tostring(s):lower():gsub("%-", " "):gsub("[\195\208][\128-\191]", function(c)
		local a, b = c:byte(1, 2)
		if a == 195 then return b >= 128 and b <= 158 and b ~= 151 and string.char(195, b + 32) or c end -- Ä Ö Ü ...
		if b == 129 then return "\209\145" end -- Ё
		if b >= 144 and b <= 159 then return string.char(208, b + 32) end -- А - П
		if b >= 160 and b <= 175 then return string.char(209, b - 32) end -- Р - Я
		return c
	end))
end
local function matchScore(f, q)
	if q == "" then return 2 end
	q = fold(q)
	local name, key = fold(f.Name), type(f.LookupKey) == "string" and fold(f.LookupKey) or "" -- LookupKey: the English name, it works in every language
	if name:sub(1, #q) == q or key:sub(1, #q) == q then return 1 end
	if name:find(q, 1, true) or key:find(q, 1, true) then return 2 end
	local hay = fold(f.Category or "")
	for _, tag in ipairs(f.Tags) do hay = hay .. " " .. fold(tag) end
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
		-- AbsoluteContentSize is in pixels of the screen, CanvasSize is not: a window that is just opening or closing is smaller
		local top = scroll
		while top and top.Parent and not top.Parent:IsA("ScreenGui") do top = top.Parent end
		local u = top and top:IsA("CanvasGroup") and top:FindFirstChildOfClass("UIScale")
		scroll.CanvasSize = UDim2.fromOffset(0, math.ceil(layout.AbsoluteContentSize.Y / math.max(u and u.Scale or 1, 0.01) - 0.01) + extra)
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
		local y1 = math.clamp(top, e, 1 - 6 * e) -- a little room between the limits: rounding must not turn them around
		local y2 = math.clamp(top + f, y1 + e, 1 - 4 * e)
		local y4 = math.clamp(bot, y2 + 2 * e, 1 - e)
		local y3 = math.clamp(bot - f, y2 + 0.5 * e, y4 - 0.5 * e)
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

-- the same without a CanvasGroup, for lists in monitors: there is only glass behind them, so nothing can be painted over their edges, and a CanvasGroup
-- makes text blurry on phones. instead everything that lies in an edge fades out itself, with a gradient of its own.
-- returns a function to call after the content of the list has changed
function RailUI.SoftEdges(scroll, height)
	height = height or 26
	local grads = setmetatable({}, { __mode = "k" }) -- object -> { g = its gradient, key = how it is now }
	local faded = setmetatable({}, { __mode = "k" }) -- rows with something faded in them
	local top, bottom, above, below = 0, 0, 0, 0
	local function clear(y) -- how clear it is at this height of the screen: slow at both ends, so no line shows
		local c = 0
		if above > 0 then c = 1 - math.clamp((y - top) / above, 0, 1) end
		if below > 0 then c = math.max(c, 1 - math.clamp((bottom - y) / below, 0, 1)) end
		return c * c * (3 - 2 * c)
	end
	local function set(o, y, h, off)
		local e = grads[o]
		if off then
			if e and e.key then
				e.key, e.g.Enabled = nil, false
			end
			return
		end
		if h < 0.5 then return end
		local flat = h < 5 or o:IsA("GuiObject") and math.abs(o.AbsoluteRotation) > 0.5 -- tiny or turned: the same all over
		local at = { 0, 1 }
		if not flat then
			for i = 0, 4 do
				for _, edge in ipairs({ above > 0 and top + above * i / 4 or false, below > 0 and bottom - below * i / 4 or false }) do
					local t = edge and (edge - y) / h or 0
					if t > 0.004 and t < 0.996 then at[#at + 1] = t end
				end
			end
			table.sort(at)
		end
		local keys, key, last, any = {}, {}, -1, false
		for _, t in ipairs(at) do
			if t - last > 0.002 or t == 1 then
				if t == 1 and #keys > 1 and t - last <= 0.002 then
					keys[#keys], key[#key] = nil, nil
				end
				local c = math.floor(clear(flat and y + h / 2 or y + t * h) * 200 + 0.5) / 200
				any = any or c > 0
				keys[#keys + 1] = NumberSequenceKeypoint.new(t, c)
				key[#key + 1] = string.format("%.3f:%.3f", t, c)
				last = t
			end
		end
		if not any then return set(o, y, h, true) end
		if not e then
			e = { g = create("UIGradient", { Name = "SoftEdge", Rotation = 90, Enabled = false, Parent = o }) }
			grads[o] = e
		end
		key = table.concat(key, " ")
		if e.key ~= key then
			e.key, e.g.Transparency, e.g.Enabled = key, NumberSequence.new(keys), true
		end
	end
	local function each(o, off)
		if o.Name == "__mq" then return end -- the moving copy of a long text: has a gradient already, follows SoftClear of its label
		if not off and not o.Visible then return end
		local y, h = o.AbsolutePosition.Y, o.AbsoluteSize.Y
		local own = grads[o]
		local other = o:FindFirstChildOfClass("UIGradient")
		if not other or own and (other == own.g or own.g.Parent == o) then set(o, y, h, off) end
		if o:IsA("TextLabel") or o:IsA("TextButton") then
			local c = not off and math.floor(clear(y + h / 2) * 50 + 0.5) / 50 or 0
			local v = c > 0 and c or nil
			if o:GetAttribute("SoftClear") ~= v then o:SetAttribute("SoftClear", v) end
		end
		for _, c in ipairs(o:GetChildren()) do
			if c:IsA("GuiObject") then
				each(c, off)
			elseif c:IsA("UIStroke") then
				set(c, y, h, off)
			end
		end
	end
	local function update()
		if not scroll.Parent then return end
		local h = scroll.AbsoluteSize.Y
		if h < 8 then return end
		top = scroll.AbsolutePosition.Y
		bottom = top + h
		local most = math.min(height, h / 4)
		local over = scroll.CanvasPosition.Y
		local under = math.max(scroll.CanvasSize.Y.Offset - scroll.AbsoluteWindowSize.Y, 0) - over
		above = over < 1 and 0 or math.min(over * 2, most) -- the more is hidden there, the higher it gets
		below = under < 1 and 0 or math.min(under * 2, most)
		for _, row in ipairs(scroll:GetChildren()) do
			if row:IsA("GuiObject") and row.Visible then
				local y0 = row.AbsolutePosition.Y
				local y1 = y0 + row.AbsoluteSize.Y
				if y1 > top and y0 < bottom then
					if above > 0 and y0 < top + above or below > 0 and y1 > bottom - below then
						faded[row] = true
						each(row, false)
					elseif faded[row] then
						faded[row] = nil
						each(row, true)
					end
				end
			end
		end
	end
	local waiting = false
	local function soon() -- now, and once more when the new places are final
		update()
		if waiting then return end
		waiting = true
		task.delay(0, function()
			waiting = false
			update()
		end)
	end
	for _, p in ipairs({ "CanvasPosition", "CanvasSize", "AbsoluteSize" }) do scroll:GetPropertyChangedSignal(p):Connect(soon) end
	soon()
	return soon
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

--// drawn icons (pure frames, no asset ids): what a client without the icon font sees, see "real icons" below --------------------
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
-- pushpin, slightly tilted
function Icons.Pin(p, c)
	p.Rotation = 40
	stick(p, 9, 2, 10, 2.8, 0, c)
	stick(p, 5.5, 6, 10, 6.4, 0, c)
	stick(p, 13, 2, 10, 10.4, 0, c)
	stick(p, 1.8, 7, 10, 14.4, 0, c)
end
-- two short bars: height-only grip (bottom center of a feature window)
function Icons.ResizeBar(p, c)
	stick(p, 16, 2, 10, 7.5, 0, c)
	stick(p, 16, 2, 10, 12.5, 0, c)
end
function Icons.ResizeBarV(p, c) -- two vertical bars: width grip
	stick(p, 2, 16, 7.5, 10, 0, c)
	stick(p, 2, 16, 12.5, 10, 0, c)
end

-- five-pointed star, 20 x 20. filled: the inside is closed with bars
function Icons.Star(p, c, filled)
	local pts = {}
	for i = 0, 9 do
		local r = i % 2 == 0 and 7.6 or 3.3
		local a = math.rad(-90 + i * 36)
		pts[i + 1] = { 10 + r * math.cos(a), 10.6 + r * math.sin(a) }
	end
	for i = 1, 10 do
		local a, b = pts[i], pts[i % 10 + 1]
		local dx, dy = b[1] - a[1], b[2] - a[2]
		stick(p, math.sqrt(dx * dx + dy * dy) + 1, 1.6, (a[1] + b[1]) / 2, (a[2] + b[2]) / 2, math.deg(math.atan2(dy, dx)), c)
	end
	if filled then
		for i = 1, 9, 2 do -- tips
			local a = pts[i]
			local dx, dy = 10 - a[1], 10.6 - a[2]
			stick(p, 6, 2.6, a[1] + dx * 0.55, a[2] + dy * 0.55, math.deg(math.atan2(dy, dx)), c)
		end
		dot(p, 10, 10.6, 7, c)
	end
end

-- double arrow like the character "》", a bit more pointed: straight thin arms that meet in a sharp tip.
-- dir 1 = pointing right, -1 = left. p is 20 x 32
function Icons.EdgeArrows(p, c, dir)
	local HALF, DEPTH, GAP, TH = 13, 9.5, 6.5, 1.8 -- half height, tip depth, distance between the two, line thickness
	local len = math.sqrt(HALF * HALF + DEPTH * DEPTH)
	local miter = TH / 2 * (DEPTH / HALF) -- both arms run on into the tip: no notch on the outside
	local ux, uy = DEPTH / len, HALF / len
	for _, off in ipairs({ -GAP / 2, GAP / 2 }) do
		for _, side in ipairs({ -1, 1 }) do -- upper / lower arm
			local mx = off + (ux * miter) / 2 -- center of the arm (tip at off + DEPTH / 2)
			local my = side * (HALF / 2 - (uy * miter) / 2)
			stick(p, len + miter, TH, 10 + dir * mx, 16 + my, math.deg(math.atan2(-side * uy, dir * ux)), c)
		end
	end
end

local function iconHolder(parent)
	return create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, Parent = parent,
	})
end

-- search fields: a round x at the right end while something is typed. one touch empties the field and puts the keyboard away.
-- field: what the x is put on, box: the TextBox. o: Position, ZIndex of the x, Clear = function() end (called afterwards)
function RailUI.ClearButton(field, box, o)
	o = o or {}
	local pad = box:FindFirstChildOfClass("UIPadding")
	local rest = pad and pad.PaddingRight
	local btn = create("TextButton", {
		Name = "ClearSearch", AnchorPoint = Vector2.new(1, 0.5), Position = o.Position or UDim2.new(1, -1, 0.5, 0), Size = UDim2.fromOffset(30, 30),
		BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = o.ZIndex or box.ZIndex + 1, Visible = false, Parent = field,
	})
	local disc = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(18, 18), BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.8, BorderSizePixel = 0, Parent = btn,
	}, { corner(UDim.new(1, 0)) })
	local cross = iconHolder(disc)
	create("UIScale", { Scale = 0.5, Parent = cross })
	Icons.Close(cross, Theme.Text)
	btn.MouseEnter:Connect(function() tween(disc, { BackgroundTransparency = 0.65 }) end)
	btn.MouseLeave:Connect(function() tween(disc, { BackgroundTransparency = 0.8 }) end)
	local function show()
		local on = box.Text ~= ""
		if btn.Visible == on then return end
		btn.Visible = on
		if pad then pad.PaddingRight = on and UDim.new(0, 32) or rest end -- the text ends before it
	end
	show()
	box:GetPropertyChangedSignal("Text"):Connect(show)
	btn.InputBegan:Connect(function(input) -- the touch itself, not its end: the window moves back down as soon as the keyboard is gone
		if not isPress(input) then return end
		if box:IsFocused() then box:ReleaseFocus() end -- first: the keyboard hands in its text when it closes
		box.Text = ""
		if o.Clear then o.Clear() end
	end)
	return btn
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

function TabIcons.Status(p, c) -- pulse line
	stick(p, 4.5, 2, 3.6, 10.5, 0, c)
	stick(p, 7, 2, 6.8, 7.6, -63, c)
	stick(p, 11.5, 2, 10.2, 10, 68, c)
	stick(p, 5.5, 2, 13.2, 12.8, -63, c)
	stick(p, 4, 2, 16.2, 10.5, 0, c)
end
--// real icons ---------------------------------------------------------------------------------------------------------------
-- every Roblox client brings the icon font of its own menus ("BuilderIcons"): nothing is downloaded, no asset ids. a label whose text
-- is the NAME of an icon shows that icon. every name is measured once; where a client does not have the font or that icon, the drawing
-- made of frames (above) takes its place.
--   RailUI.Glyph.put(holder, name, color, draw, filled, fill): icon into a holder of 20 x 20. draw(holder, color) = the replacement,
--     filled = the solid version, fill = as big as the holder instead of 20 px
--   RailUI.Glyph.wrap(name, draw, filled): the same as a drawing function (holder, color)
--   RailUI.Glyph.fade(holder, transparency) / .paint(holder, color): font icon or drawing, both work
local Glyph = { faces = nil, known = {}, exact = true } -- faces: { regular, filled }, nil = still looking, false = no icon font here
RailUI.Glyph = Glyph
do
	local FILES = {
		"rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json", -- part of the client
		"rbxassetid://130261411116703", -- the copy the Roblox menus fall back to
	}
	local waiting, asked = {}, {} -- waiting: holder -> what it shows as soon as that is known
	-- an icon is exactly as wide as the font is high. letters that form no icon are invisible (width 0), any other font is much wider
	local function one(text, face)
		local ok, w = pcall(function()
			local p = Instance.new("GetTextBoundsParams")
			p.Text, p.Font, p.Size, p.Width = text, face, 40, 4000
			return TextService:GetTextBoundsAsync(p).X / 40
		end)
		return ok and math.abs(w - 1) < 0.2
	end
	local PICTURES = { -- PNG 96 x 96, white
		["house"] = "iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAQAAABIkb+zAAACoUlEQVR42u2c33WDIBSHf8npAqzACnQEV8gKWcGMkI5gR6AjxBHiCGYEHYE+9KUq4Y/hAj29N09JMd7PwCeHKz0Y/O04ggEY4KV4I/xuBQUBYMaAgewshuIlTWcm8zsm0xlJcS6K9FvzLNr6AYS5GVfcjKgZQJq78cU9bVdKmb4yowmJ0agaAZrVsHXFZE6pzntINJVocbV82mMAoNBY/nbBRz0a7axXufH8Ol0dXUgYbe3ncjW8Rxon0XjnbknMLtiXnUThHR3Z1VQpAHvPvkbfpV9y0v70z1ZB+lM5WbHb3AA+77g7XkIn0XnHPfSTOYnSO/GTvh1OovZOfDdUlAB7vEPspBzeIXVSHu8QOimXd8iclM87RE7K6x0CJ+X2TnIn5fdOYieV8E5SJ8UNq5Fmde0VJz37mluORamoi6djANos3nG9dOhYsP+IWVY1dzhJhgF0Gb3jdlLAYLYdOGX1TsxdaAoBUCvqcun/ICxjc2c+Wuoqy8XBvmgFqV/VdpS/RiYW74biRbDekV0AQG0huMzKABXXiQUayIB2D/SYawMQ6HCKaP+JSxqIY6Ka/BiVPnDGfev0UgACtx3yldAplJ0CoNuZiLQWBrMDiMjOs+xIojxAU/DoJBaSq7lT701ZPT26CIBYTb0unvbXBYDgqQQDMAADMAADMAADMAADMAADMAADMAADMEAlAHPV+c6xAKp4yk0swLA6vCmcvnKXfW0AS0pdEKGBXl3/IWRt9AtnLMsXg6OqpVbvWviqOWHtxebqA1/bZrZdTBJjpQP4HY8QjT68K8xl4mObPhDzxFTZ0LEP/enK0hfxj122lSQ/uR54i93YnD95z0bqkL2UP1vLhbPMJAE8gqchIe3nsK3sB/6/EgzAAAzAAP8a4BvjYUlbcxyL/gAAAABJRU5ErkJggg==",
		["magnifying-glass"] = "iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAQAAABIkb+zAAADH0lEQVR42u2c4XXjIAyAlbxbgI7ACqzACl7BK9AR0hGygjtCPII9QjKCPQL9cdd3zwbbICSMW4t/TYL5EBKKpPRi4dhyhRPgBDgBToATIEH+EM6lQIIAAAEAIwCM0MOrfAAJGjQokAuvv6CFHlo2FIsfwta2s6HytMYKC9QD+0FlG4uRxqr9ASRy8f8h5H4Awt4shdypjlPswXlaKnnSHKZLRDht4Lb6+rfbHP+5UgkKxOon3uEjnxdqVvbybquFIyFsZe8remvyHCFhH4sL0EEz6MUNeKRZQ9jyuwVDlCTeq0tBCHnTw/tQhbw/Oq8WGAF8u3ZLOrc3SlvYeoNxHjUEnvp1ixiceQ0HgPIsnyYU8N0oihpAOA8ZCIMA6WjhiTHmmLM6EAdiykG4UQK4x0eTB8PaeYakA2hIPU+olhsqAOX4fWAaXZoOQvdfsQGoNB0s+Z950ACMY75ZIh3ApJpWpEOdSp0O0NGGvJE66FIBJLv73HKnERr3Zea0k9fhlhbGWYosKbWoZpPnkM+VLYwG0DsAtFgA35f66Z/eZurlEQHDdF14DchZpmHMooH5cyQeYGoBfbY8eY8z46tHmVMflEvGlVUcosAxUlVoBMW0v1EDZDUy5E4QOFKU5svRgODRgNwJ4IUH6LFhVXKNEwXwA0OJOb3Osv8ae31eKSNDMoA2DaDfAaCiBGidSjz//gtsCOm3gekENTtAPVv+K7XIZ7KltZjSKoK6lpg7sZUztag5Uos/ILl7+PS6a1ocGbqKs8Bx+BITd5FPe3ouxJHKrJa/zMpX6K5yFbrztRowAiw1e2jkyV/uczS5221im/e2Ox3NERueEhEoWs6GzZazIaIZ0Byr6Q88c8a1Au7edmnStFBC42sSQhmtxwkI+Zu/ZeCNH4hQTvs9EoHiK/l6b+7fvt6QKw+FEONGt3/LoRJ/gmIQTtWWNaK1UBpANEJ5AJEIJQJEIZQJEIFQKoAfoT4SgB9BhnRslSIf8L5RCCm+Uu9DKPwi2zpI8kg28D3qNSOmjIX4REIFAJ++yOpy/l+JE+AEOAFOgF8N8AXQageGw17/TwAAAABJRU5ErkJggg==",
	}
	local files, seen = {}, {} -- seen: this picture really appeared once
	local function picture(name)
		if not PICTURES[name] then return nil end
		if files[name] == nil then
			files[name] = false
			pcall(function()
				local abc, out, bits, n = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", {}, 0, 0
				for c in PICTURES[name]:gmatch("[%w%+/]") do
					bits, n = bits * 64 + abc:find(c, 1, true) - 1, n + 6
					if n >= 8 then
						n -= 8
						local v = math.floor(bits / 2 ^ n)
						out[#out + 1] = string.char(v)
						bits -= v * 2 ^ n
					end
				end
				if not isfolder("RailHub") then makefolder("RailHub") end
				if not isfolder("RailHub/icons") then makefolder("RailHub/icons") end
				local path = "RailHub/icons/" .. name .. "_1.png"
				writefile(path, table.concat(out))
				files[name] = getcustomasset(path) or false
			end)
		end
		return files[name] or nil
	end
	local function place(holder, q)
		waiting[holder] = nil
		local file = picture(q.name)
		if file then
			local img = create("ImageLabel", {
				Name = "__im", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = q.fill and UDim2.fromScale(1, 1) or UDim2.fromOffset(20, 20),
				BackgroundTransparency = 1, BorderSizePixel = 0, Image = file, ImageColor3 = q.color, ScaleType = Enum.ScaleType.Fit, ZIndex = holder.ZIndex, Parent = holder,
			})
			if seen[q.name] or img.IsLoaded then
				seen[q.name] = true
				return
			end
			task.spawn(function() -- until it is there: the sign of the font below
				local t0 = os.clock()
				while img.Parent and not img.IsLoaded and os.clock() - t0 < 10 do task.wait(0.05) end
				if not img.Parent then return end
				if not img.IsLoaded then
					files[q.name] = false
					img:Destroy()
					return
				end
				seen[q.name] = true
				for _, d in ipairs(holder:GetChildren()) do
					if d ~= img and d:IsA("GuiObject") then d:Destroy() end
				end
			end)
		end
		if Glyph.faces and Glyph.known[q.key] then
			create("TextLabel", {
				Name = "__ic", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = q.fill and UDim2.fromScale(1, 1) or UDim2.fromOffset(20, 20),
				BackgroundTransparency = 1, BorderSizePixel = 0, Text = q.name, TextColor3 = q.color, TextSize = 20, TextScaled = q.fill == true,
				FontFace = Glyph.faces[q.filled and 2 or 1], AutoLocalize = false, ZIndex = holder.ZIndex, Parent = holder,
			})
		elseif q.draw then
			q.draw(holder, q.color)
			if q.late then -- the caller is long gone: above what is behind it
				for _, d in ipairs(holder:GetDescendants()) do
					if d:IsA("GuiObject") then d.ZIndex = holder.ZIndex end
				end
			end
		end
	end
	local settle
	function settle()
		local list = {}
		for holder, q in pairs(waiting) do table.insert(list, { holder, q }) end
		for _, e in ipairs(list) do
			local holder, q = e[1], e[2]
			if waiting[holder] ~= q then -- drawn anew in the meantime
			elseif Glyph.faces == false or Glyph.known[q.key] ~= nil then
				pcall(place, holder, q)
			elseif Glyph.faces and not asked[q.key] then
				local key = q.key
				asked[key] = true
				local function answer(good)
					if Glyph.known[key] ~= nil then return end
					Glyph.known[key] = good
					settle()
				end
				task.spawn(function() answer(not Glyph.exact or one(q.name, Glyph.faces[q.filled and 2 or 1])) end)
				if Glyph.known[key] == nil then task.delay(4, answer, false) end -- no answer: the drawing
			end
		end
	end
	function Glyph.put(holder, name, color, draw, filled, fill)
		local q = { name = name, color = color, draw = draw, filled = filled, fill = fill, key = filled and name .. "*" or name }
		if Glyph.faces == false or Glyph.known[q.key] ~= nil then return place(holder, q) end
		waiting[holder] = q
		if Glyph.faces then settle() end -- the font is loaded: the answer comes at once
		q.late = true
	end
	function Glyph.wrap(name, draw, filled)
		return function(p, c) Glyph.put(p, name, c, draw, filled) end
	end
	local function each(holder, value, image, label, frame, line)
		for _, d in ipairs(holder:GetDescendants()) do
			if d.Name == "__im" then d[image] = value elseif d.Name == "__ic" then label(d) elseif d:IsA("UIStroke") then line(d) elseif d:IsA("GuiObject") then frame(d) end
		end
	end
	function Glyph.paint(holder, color)
		if waiting[holder] then waiting[holder].color = color end
		each(holder, color, "ImageColor3", function(l) l.TextColor3 = color end, function(f) f.BackgroundColor3 = color end, function(s) s.Color = color end)
	end
	function Glyph.fade(holder, t) -- drawings made of filled frames
		each(holder, t, "ImageTransparency", function(l) l.TextTransparency = t end, function(f) f.BackgroundTransparency = t end, function(s) s.Transparency = t end)
	end
	task.spawn(function()
		for _, file in ipairs(FILES) do
			local faces, answer
			task.spawn(function()
				pcall(function()
					local got = { Font.new(file, Enum.FontWeight.Regular, Enum.FontStyle.Normal), Font.new(file, Enum.FontWeight.Bold, Enum.FontStyle.Normal) }
					if one("x", got[1]) then faces = got end -- only in this font an x is as wide as it is high
				end)
				answer = true
			end)
			local t0 = os.clock()
			while not answer and os.clock() - t0 < 4 do task.wait() end
			if faces then
				Glyph.exact = one("crosshairs", faces[1]) -- false = this client measures letter by letter: then no name can be checked
				Glyph.faces = faces
				break
			end
		end
		Glyph.faces = Glyph.faces or false
		settle()
	end)

	function Icons.Monitors(p, c) -- a screen on a stand
		create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, -2), Size = UDim2.fromOffset(17, 11), BackgroundTransparency = 1, Parent = p,
		}, { corner(2), create("UIStroke", { Color = c, Thickness = 1.6 }) })
		stick(p, 10, 15, 2, 3, 0, c)
		stick(p, 10, 17, 8, 1.7, 0, c)
	end
	function Icons.Undo(p, c) -- small cross of the reset button in a slider
		stick(p, 10, 2, 10, 10, 45, c)
		stick(p, 10, 2, 10, 10, -45, c)
	end
	for k, name in pairs({
		Home = "house", Search = "magnifying-glass", Plus = "plus-large", Close = "x", Grip = "six-dots-two-column-grid", Lock = "lock-closed",
		ChevronRight = "chevron-small-right", ChevronDown = "chevron-small-down", ChevronUp = "chevron-small-up",
		ChevronLeft = "chevron-small-left", ViewIcons = "three-dots-vertical", ViewList = "list-bulleted", Fullscreen = "frame-expanded",
		FullscreenExit = "frame-collapsed", Pin = "pin", Undo = "x-small", Monitors = "computer-monitor",
	}) do Icons[k] = Glyph.wrap(name, Icons[k]) end
	for k, name in pairs({
		Move = "double-chevron-large-right", Eye = "eye", Crosshair = "crosshairs", Dots = "three-dots-horizontal", Grid = "four-squares-grid",
		Person = "person", Sliders = "three-sliders-horizontal", Status = "chart-line",
	}) do TabIcons[k] = Glyph.wrap(name, TabIcons[k]) end
	local star = Icons.Star
	function Icons.Star(p, c, filled)
		Glyph.put(p, "star", c, function(h, col) star(h, col, filled) end, filled)
	end
	RailUI.Icons = Icons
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
	self._autoPin = false -- nothing is pinned until the user does it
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
	self.MonLayout = "below" -- the arrangement of all monitors (id from RailUI.MonitorLayouts), nil = each on its own. saved. default: below the bar
	self.MonGrid = true -- the contents of all monitors lie on a grid (SetMonitorGrid), saved. default: on
	self.MonGap = 10 -- px between them (SetMonitorGap), saved
	self.MonInside = true -- their header lies in the window (SetMonitorInside), saved
	self.MonOrder = {} -- ids in the order in which an arrangement fills its places, saved
	self.MonSets = {} -- your own arrangements { { Name, Shot } }, saved
	self.MonBase = nil -- what you picked for all monitors: a new one starts like that (same fields as in MonState), saved
	self.MonStatus = {} -- statuses that are monitors, saved
	self._monDefs = {} -- AddMonitorEntry
	self._monUndo = {}
	self.MainTab = "features" -- "features" | "monitors": what the main window shows
	self._monMenu = nil -- monitor whose menu is open
	self._anchors = {} -- toggle surfaces by key ("feat:<id>" or a toggle element): where a monitor docks
	self._lastSurface = {} -- key -> panel (bar / main window / feature window / popup) the toggle was last used in
	self.MonState = {} -- saved monitor state by id (position, size, mode, fit)
	self.WindowsLocked = false -- dragging of all feature windows is off
	self.MorphOn, self.MorphSpeed = true, 1 -- the bar turns into the main window
	self.TileLayout, self.TileSize, self.TileCenter = "above", 1, true -- boxes of the features-only view
	self:SetTiles({})
	self.FWHeight = nil -- chosen feature window height (nil = same as the main window)
	self.HideRobloxUI = isPhone() -- hide the Roblox UI (incl. top bar) while the main window is open: there is no room for both on a phone
	self._hideChoice = nil -- what the user picked himself (nil = automatic)
	self._rbx = nil -- what we hid (restored when the main window closes)
	self._keepScroll = nil -- scroll positions that survive a rebuild
	self._spots = {} -- where you were: "page:fly", "list", "grid", ... -> { y = px, id = first row in sight, off = px }
	self._holds = {} -- scroll frame -> it is being brought to its place right now
	self._fingers = {} -- finger / mouse button that is down -> where it came down
	self._kept = {} -- scroll frame of a custom window -> { key } (KeepScroll)
	self._attLast = nil -- the window that was open beside the main window when that was closed
	self.Tours = {} -- tutorials that were seen (id -> true), saved
	self._tour = nil
	self._barHidden = false -- the bar slid away (main window is open)
	self.SearchKeep = 3 -- seconds after you have left them: then the feature searches are empty and narrow again (false = never)
	-- "screen" (full screen, only while the main UI is open) | "region" (only behind the UI, needs DepthOfField) | "off"
	-- on by default: phones and tablets use "screen" (DepthOfField is not rendered there), PC "region".
	-- a choice the user made (saved as blurTouched) overrides this in _load
	local lvl = graphicsLevel()
	self._gfxHigh = not lvl or lvl == 0 or lvl >= 8 -- 0 = Automatic counts as high
	self.BlurAuto = true
	self.BlurMode = autoBlurMode(self._gfxHigh)
	self._blurTouched = false
	self._dof = nil -- DepthOfField of the region blur
	self._blurCam = nil -- camera the blur parts / DepthOfField hang in
	self._blurRecs = {} -- frame -> glass parts that blur the area behind it
	self.BlurOffX, self.BlurOffY = 0, 0 -- fine adjustment of the region blur (px)
	self.BlurInset = BLUR_DEFAULT_INSET -- px the blur parts are smaller than the UI on every side (DepthOfField bleeds)
	-- 0.30.2: DepthOfField bleeds much further to the sides than up / down (measured: ~0 px vertical, ~7 px horizontal at
	-- strength 24), so left + right get this much more inset, scaled with the blur strength
	self.BlurInsetX = BLUR_DEFAULT_INSET_X
	-- 0.30.2: the in-focus range of DepthOfField ends at ~101 studs (FocusDistance + InFocusRadius are at their max).
	-- sky and far scenery lie behind it and the near blur bleeds much further over them, so a side of a panel that
	-- has far background right next to it gets this much more inset (measured per side with rays, see _blurFarSides)
	self.BlurInsetFar = BLUR_DEFAULT_INSET_FAR
	self.BlurSunGuard = false -- 0.30.2: no blur behind the sun (see sunOnScreen), saved. off unless switched on
	self.BlurAlign = true -- add the measured GUI inset to the 3D side (see _viewportShift)
	self.BlurDebug = false -- show the blur parts as red plates
	self._toasts = {}
	self.Autoload = nil -- config name for LoadAutoConfig()
	self.ToggleKey = Enum.KeyCode.RightShift -- shows/hides the whole UI
	self._saveQueued = false
	self.BarScale = 1 -- size of the bar (0.7-1.4)
	self.MainSize = nil -- main window size (Vector2), saved
	self.MonTabW = nil -- width of the main window in the monitors tab (the user resized it there), saved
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
	self._statusDefs = {} -- AddStatus definitions
	self.StatusOn = true -- status column in the main window (SetStatusPanel), saved
	self.Favorites = {} -- feature ids, in the order they were added (saved)
	self.Recent = {} -- last used feature ids, newest first (saved)
	self._recentShown = {}
	self.CustomW = {} -- custom window id -> width the user dragged (ResizeWidth), saved

	self:_load()
	if opts.Language and STRINGS[opts.Language] and (opts.ForceLanguage or not self.SetupDone) then self.Language = opts.Language end
	if opts.Mode and MODE_KEYS[opts.Mode] then self.Mode = opts.Mode end
	self:_build()
	env.__RailUI = self
	self._noTour = opts.Setup == false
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
		-- saves from before 0.19.15 hold the automatically pinned shortcuts: dropped once
		if data.noAutoPin == true and type(data.pinnedFeatures) == "table" then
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
		if type(data.morph) == "boolean" then self.MorphOn = data.morph end
		if type(data.morphSpeed) == "number" then self.MorphSpeed = math.clamp(data.morphSpeed, 0.25, 2) end
		self:SetTiles({ Layout = data.tileLayout, Size = data.tileSize, Center = data.tileCenter })
		if type(data.windowsLocked) == "boolean" then self.WindowsLocked = data.windowsLocked end
		-- before 0.25.3 "true" was saved for everybody, so only "false" was a choice
		if type(data.hideRoblox) == "boolean" then self._hideChoice = data.hideRoblox elseif data.hideRobloxUI == false then self._hideChoice = false end
		if self._hideChoice ~= nil then self.HideRobloxUI = self._hideChoice end
		if type(data.fwHeight) == "number" and data.fwHeight >= FW_MIN_H then self.FWHeight = data.fwHeight end
		if data.setupDone == true then self.SetupDone = true end
		if type(data.tours) == "table" then
			for k, v in pairs(data.tours) do if type(k) == "string" and v == true then self.Tours[k] = true end end
		end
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
		end
		-- a fixed blur mode only if it was picked in "Blur mode" ("off" from older saves stays off)
		local fixed = data.blurAuto == false or (data.blurAuto == nil and data.blurTouched == true and data.blurMode == "off")
		if fixed and (data.blurMode == "screen" or data.blurMode == "region" or data.blurMode == "off") then
			self.BlurAuto, self.BlurMode = false, data.blurMode
		end
		-- offsets from before v0.15.4 were tuned to hide the inset error: only trust ones saved after the fix
		if data.blurAlignVer == 2 then
			if type(data.blurOffX) == "number" then self.BlurOffX = math.clamp(data.blurOffX, -200, 200) end
			if type(data.blurOffY) == "number" then self.BlurOffY = math.clamp(data.blurOffY, -200, 200) end
		end
		if type(data.blurAlign) == "boolean" then self.BlurAlign = data.blurAlign end
		if type(data.blurSunGuard) == "boolean" then self.BlurSunGuard = data.blurSunGuard end
		if data.blurInsetVer == BLUR_INSET_VER then
			if type(data.blurInset) == "number" then self.BlurInset = math.clamp(data.blurInset, 0, 24) end
			if type(data.blurInsetX) == "number" then self.BlurInsetX = math.clamp(data.blurInsetX, 0, 32) end
			if type(data.blurInsetFar) == "number" then self.BlurInsetFar = math.clamp(data.blurInsetFar, 0, 40) end
		end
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
		if type(data.mainMonW) == "number" and data.mainMonW > 0 then self.MonTabW = data.mainMonW end
		if type(data.monitors) == "table" then self.MonState = data.monitors end
		-- "none" = the user picked no arrangement on purpose (nil would vanish from the JSON and bring the default back)
		if data.monLayout == "none" then self.MonLayout = nil elseif type(data.monLayout) == "string" and RailUI._layById[data.monLayout] then self.MonLayout = data.monLayout end
		if data.monGrid ~= nil then self.MonGrid = data.monGrid == true end
		if type(data.monGap) == "number" then self.MonGap = math.clamp(math.floor(data.monGap + 0.5), 0, 24) end
		self.MonInside = data.monInside ~= false
		if not self.MonGrid then -- fields without a grid: an older version was here in between and does not know them
			for _, st in pairs(self.MonState) do if type(st) == "table" then st.cell, st.guest = nil, nil end end
		end
		if type(data.monOrder) == "table" then self.MonOrder = data.monOrder end
		if type(data.monSets) == "table" then self.MonSets = data.monSets end
		if type(data.monBase) == "table" then self.MonBase = data.monBase end
		self.MonKnown = data.monKnown == true
		if type(data.monStatus) == "table" then self.MonStatus = data.monStatus end
		for key, name in pairs({ favorites = "Favorites", recent = "Recent" }) do
			if type(data[key]) == "table" then
				for _, id in ipairs(data[key]) do
					if type(id) == "string" and not table.find(self[name], id) then table.insert(self[name], id) end
				end
			end
		end
		if type(data.statusPanel) == "boolean" then self.StatusOn = data.statusPanel end
		if type(data.customW) == "table" then
			for k, v in pairs(data.customW) do
				if type(k) == "string" and type(v) == "number" and v >= 200 then self.CustomW[k] = v end
			end
		end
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
			pinnedFeatures = self.Pinned, noAutoPin = true, blurAuto = self.BlurAuto, language = self.Language, autoload = self.Autoload or "",
			toggleKey = self.ToggleKey and self.ToggleKey.Name or "none",
			barScale = self.BarScale, glassButtons = self.GlassButtons, mainW = self.MainSize and self.MainSize.X or 0,
			mainH = self.MainSize and self.MainSize.Y or 0, mainNarrowW = self.MainNarrowW or 0, mainMonW = self.MonTabW or 0, windowsLocked = self.WindowsLocked,
			morph = self.MorphOn, morphSpeed = self.MorphSpeed, tileLayout = self.TileLayout, tileSize = self.TileSize, tileCenter = self.TileCenter,
			hideRoblox = self._hideChoice, fwHeight = self.FWHeight or 0,
			tabView = self.TabView, collapsedCats = self.CatCollapsed, blur = self.BlurSize, blurMode = self.BlurMode, blurTouched = self._blurTouched,
			blurOffX = self.BlurOffX, blurOffY = self.BlurOffY, blurInset = self.BlurInset, blurInsetX = self.BlurInsetX, blurInsetFar = self.BlurInsetFar, blurInsetVer = BLUR_INSET_VER, blurAlign = self.BlurAlign, blurSunGuard = self.BlurSunGuard,
			blurAlignVer = 2, setupDone = self.SetupDone, tours = self.Tours, monitors = self.MonState,
			monLayout = self.MonLayout or "none", monGrid = self.MonGrid, monGap = self.MonGap, monInside = self.MonInside, monOrder = self.MonOrder, monSets = self.MonSets, monBase = self.MonBase, monKnown = self.MonKnown, monStatus = self.MonStatus,
			favorites = self.Favorites, recent = self.Recent,
			statusPanel = self.StatusOn, customW = self.CustomW,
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
-- a dragged window glides after the finger: touches arrive unevenly, the frames do not. to = where it belongs, slow = a longer way (changes the side),
-- with = frame it sticks to: then only the distance between both glides, so the gap between them never wobbles.
-- whoever else sets the position in the meantime (tween, rotation, keyboard) wins
function RailUI:_glideTo(f, to, slow, with)
	local list = self._glides
	if not list then
		list = {}
		self._glides = list
	end
	local e = list[f]
	if not e or f.Position ~= e.set or e.with ~= with then
		e = { set = f.Position, with = with, x = f.Position.X.Offset, y = f.Position.Y.Offset }
		if with then e.x, e.y = e.x - with.Position.X.Offset, e.y - with.Position.Y.Offset end
		list[f] = e
	end
	local goal = with and list[with] and list[with].to or with and with.Position
	e.to, e.tx, e.ty = to, to.X.Offset - (goal and goal.X.Offset or 0), to.Y.Offset - (goal and goal.Y.Offset or 0)
	if slow then e.slow = os.clock() + 0.45 end
	if self._glideConn then return end
	local function step(o, e2, dt)
		local base = e2.with and e2.with.Position
		if not o.Parent or o.Position ~= e2.set then
			list[o] = nil
			return
		end
		local k = 1 - math.exp(-math.min(dt, 0.1) * ((e2.slow or 0) > os.clock() and 13 or 32))
		e2.x, e2.y = e2.x + (e2.tx - e2.x) * k, e2.y + (e2.ty - e2.y) * k
		local there = math.abs(e2.tx - e2.x) < 0.4 and math.abs(e2.ty - e2.y) < 0.4
		if there then e2.x, e2.y = e2.tx, e2.ty end
		o.Position = UDim2.new(e2.to.X.Scale, math.floor(e2.x + 0.5) + (base and base.X.Offset or 0), e2.to.Y.Scale, math.floor(e2.y + 0.5) + (base and base.Y.Offset or 0))
		e2.set = o.Position
		if there and not (e2.with and list[e2.with]) then list[o] = nil end
	end
	self._glideConn = RunService.RenderStepped:Connect(function(dt)
		if not self._destroyed then
			for _, second in ipairs({ false, true }) do
				for o, e2 in pairs(table.clone(list)) do
					if (e2.with ~= nil) == second then step(o, e2, dt) end
				end
			end
		end
		if self._destroyed or next(list) == nil then
			self._glideConn:Disconnect()
			self._glideConn = nil
		end
	end)
end
function RailUI:_glideStop(f)
	if self._glides then self._glides[f] = nil end
end
-- size and position of the main window apart: grabbing it stops only the way
function RailUI:_mainTween(props, dur)
	local M = self.Main
	if M.Morph then return end -- on its way out of the bar: it looks where the window belongs in every frame
	if M.PosTween then M.PosTween:Cancel() end
	self:_glideStop(M.Frame)
	if props.Size then
		if M.SizeTween then M.SizeTween:Cancel() end
		M.SizeTween = tweenEx(M.Frame, { Size = props.Size }, dur)
		M.SizeFrom, M.SizeDur = os.clock(), dur
	end
	M.PosTween = tweenEx(M.Frame, { Position = props.Position }, dur)
end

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
	local function addRail(f, owner, seen) -- seen: the part that shows
		if f and f.Parent and f.Visible and not (f:IsA("CanvasGroup") and f.GroupTransparency > 0.9) then
			local p, s = (seen or f).AbsolutePosition, (seen or f).AbsoluteSize
			table.insert(out, { x = p.X, y = p.Y, w = s.X, h = s.Y, obj = f, owner = owner })
		end
	end
	if exclude ~= "bar" then addRail(self.Bar, "bar") end
	if self.Main and self._mainOpen then addRail(self.Main.Frame, "main") end
	for _, w in ipairs(self._fws) do
		if not w.Closing then addRail(w.Frame, w) end
	end
	for _, m in ipairs(self._mons) do
		if m ~= exclude and m.Frame and not m.Closing and not m.Gated then addRail(m.Frame, m, (self:_monSeen(m))) end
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
	self._barTrip = { at = os.clock(), dur = duration or 0 } -- what hangs on the bar takes as long as the bar itself
	if self._moveTween then
		self._moveTween:Cancel()
		self._moveTween = nil
	end
	self:_glideStop(self.Bar)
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
		if not self._barHidden then self:_monTick() end -- the monitors start in the same moment
	end
	self:_applySide()
end

-- the bar slides out of the screen while the main window is open (and comes back when it closes)
function RailUI:_setBarHidden(on, instant)
	on = on == true
	if self._barHidden == on or not self.Bar then return end
	self._barHidden = on
	if on then self:_open(nil) end
	self:_moveTo(self._pos, (self._noIntro or instant) and 0 or 0.4)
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

-- a touch reaches everything that lies under the finger. only the one on top may be moved by it
function RailUI:_onTop(frame, input)
	if self._tour then return false end -- the tutorial lies on top of everything
	local x, y = input.Position.X, input.Position.Y
	local kids = self.Gui:GetChildren()
	local at = table.find(kids, frame)
	if not at then return true end
	local solid = { [self.Bar] = not self._barHidden }
	if self.Main then solid[self.Main.Frame] = self._mainOpen end
	for _, w in ipairs(self._fws) do solid[w.Frame] = not w.Closing end
	local seen = {}
	for _, m in ipairs(self._mons) do
		if m.Frame then solid[m.Frame], seen[m.Frame] = not m.Closing and not m.Gated, (self:_monSeen(m)) end
	end
	for i, o in ipairs(kids) do
		if o ~= frame and solid[o] and o.Visible and (o.ZIndex > frame.ZIndex or o.ZIndex == frame.ZIndex and i > at) then
			local r = seen[o] or o
			local p, s = r.AbsolutePosition, r.AbsoluteSize
			if x >= p.X and x <= p.X + s.X and y >= p.Y and y <= p.Y + s.Y then return false end
		end
	end
	return true
end

function RailUI:_bindDrag(handle)
	handle.InputBegan:Connect(function(input)
		if not isPress(input) or self._dialog or self._drag or not self:_onTop(self.Bar, input) then return end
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
		self:_glideTo(self.Bar, UDim2.fromOffset(p.X, p.Y))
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
	table.insert(self._conns, gui:GetPropertyChangedSignal("Enabled"):Connect(function() self:_applyBlur() end)) -- Photo Mode, hidden with a key: the blur too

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
		BackgroundTransparency = 1, ZIndex = 10, Parent = gui, -- above the monitors (8, 9 = in your hand): it must stay reachable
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
		self:_monTabTick()
		self:_screenTick()
		self:_menuTick() -- popups: keep them on the screen, keep hidden UI hidden
		self:_searchTick()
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
	for i, name in ipairs({ "InputBegan", "InputChanged", "InputEnded" }) do -- somebody looks through the results
		table.insert(self._conns, UserInputService[name]:Connect(function(input)
			local t = input.UserInputType
			if t == Enum.UserInputType.Touch or t == Enum.UserInputType.MouseMovement or t == Enum.UserInputType.MouseWheel or t == Enum.UserInputType.MouseButton1 then
				self:_holdTouch(input, i)
				self:_searchTouch(input, i)
				self:_monTouch(input, i)
			end
		end))
	end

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
	self.HomeBtn = home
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
		if box.Text ~= "" and os.clock() < (self._searchShut or 0) and not box:IsFocused() then -- the closing keyboard of a phone corrects the last word
			box.Text = ""
			return
		end
		self._searchAt = os.clock()
		if self._popup == "search" then self:_refreshSearch() elseif box.Text ~= "" then self:_open("search") end
		self:_applySearchWidth()
	end)
	RailUI.ClearButton(searchFrame, box, { ZIndex = 6, Clear = function() self:_closeSearch() end })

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
	self.CloseBtn = close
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
		RailUI.ClearButton(sf, pbox, { ZIndex = 6 })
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
			if self._tour then
				self:CloseTour()
			elseif self._dialog then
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

	-- Roblox menu: give everything back while it is open. also repair a RobloxGui an older build left disabled
	for _, name in ipairs({ "MenuOpened", "MenuClosed" }) do
		pcall(function()
			table.insert(self._conns, GuiService[name]:Connect(function() self:_applyRobloxUI() end))
		end)
	end
	pcall(function()
		local rg = cloneref(game:GetService("CoreGui")):FindFirstChild("RobloxGui")
		if rg and rg:IsA("ScreenGui") then rg.Enabled = true end
	end)

	-- screen size changes (rotation, resize): keep the saved spot
	gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		self:_applyPosition(0)
		self:_screenChanged()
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
		if d.Name == "__ic" then
			fade(d, "TextTransparency")
		elseif d:IsA("GuiObject") then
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

-- empties the search of the bar and makes it narrow again
function RailUI:_closeSearch()
	local box = self.SearchBox
	if box:IsFocused() then box:ReleaseFocus() end
	self._searchShut = os.clock() + 0.3
	box.Text = ""
	self._searchHover, self._searchFocus = false, false
	if self._popup == "search" then self:_open(nil) end
	self:_applySearchWidth()
end

-- empties the search of the main window. the open feature stays in view when the whole list is back
function RailUI:_clearMainSearch()
	local M = self.Main
	if not M then return end
	if M.Search:IsFocused() then M.Search:ReleaseFocus() end
	M.SearchShut = os.clock() + 0.3
	M.Search.Text = ""
	task.delay(0.06, function()
		local row = M.PickedRow
		if M.SearchFrom == self._mainFeature then return end -- nothing was picked: the list is where it was before the search
		if self._destroyed or self.Main ~= M or not self._mainOpen or self.TabView == 3 or M.Search.Text ~= "" or not row or not row.Parent then return end
		local y, h = row.AbsolutePosition.Y - M.List.AbsolutePosition.Y, M.List.AbsoluteSize.Y
		if h > 0 and (y < 0 or y + row.AbsoluteSize.Y > h) then
			self._holds[M.List] = nil
			M.List.CanvasPosition = Vector2.new(0, math.max(M.List.CanvasPosition.Y + y - h / 2 + row.AbsoluteSize.Y / 2, 0))
		end
	end)
end

-- the feature searches clear themselves: SearchKeep seconds after the cursor has left them and you touched the results for the last time
function RailUI:_searchTouch(input, state)
	local M = self.Main
	local mainOn = self._mainOpen and M ~= nil and M.Search.Text ~= ""
	if self.SearchBox.Text == "" and not mainOn then
		self._searchHold, self._searchOver = nil, nil
		return
	end
	local p = input.Position
	local function on(f)
		if not f or not f.Visible then return false end
		local a, s = f.AbsolutePosition, f.AbsoluteSize
		return p.X >= a.X and p.X <= a.X + s.X and p.Y >= a.Y and p.Y <= a.Y + s.Y
	end
	local up = state == 3 and self._searchHold == input
	if up then self._searchHold = nil end
	local hits = self._popup == "search" and on(self.Popups.search.Frame)
	local list = mainOn and on(self.TabView == 3 and M.Grid or M.List)
	if up or hits or on(self.SearchFrame) then self._searchAt = os.clock() end
	if mainOn and (up or list or on(M.SearchFrame)) then M.SearchAt = os.clock() end
	if input.UserInputType == Enum.UserInputType.MouseMovement then
		self._searchOver = hits or list -- the mouse rests on the results
	elseif state == 1 and (hits or list) and isPress(input) then
		self._searchHold = input -- as long as the finger is down
	end
end

function RailUI:_searchTick()
	local keep = self.SearchKeep
	if not keep or self._searchHold or self._searchOver then return end
	local now, M = os.clock(), self.Main
	if self.SearchBox.Text ~= "" then
		if self.SearchBox:IsFocused() then self._searchAt = now end -- the cursor is in it: the time starts when you are done
		self._searchAt = self._searchAt or now
		if now - self._searchAt > keep then self:_closeSearch() end
	end
	if M and M.Search.Text ~= "" then
		if M.Search:IsFocused() then M.SearchAt = now end
		M.SearchAt = M.SearchAt or now
		if now - M.SearchAt > keep then self:_clearMainSearch() end
	end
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

-- typed number: "1,5" and "50 %" work too
local function readNumber(text)
	return tonumber((tostring(text):gsub(",", "."):match("%-?%d*%.?%d+")))
end

-- slider row: name | value box (type your own value) | round x (back to the default). below: relative drag (grab anywhere on the
-- track), live onChange, onCommit on release / after typing / after a reset
-- s: name, value, min, max, step, dec, suffix, scale (shown = value * scale), reset, lo / hi (typed values may go this far,
--    default = min / max), onChange(v), onCommit(v)
function RailUI:_slider(parent, order, s)
	local min, max, step = s.min or 0, s.max or 1, s.step or 0.05
	local lo, hi, scale, dec, suffix = s.lo or min, s.hi or max, s.scale or 1, s.dec or 0, s.suffix or ""
	local value = math.clamp(s.value, lo, hi)
	local function plain(v)
		v = math.floor(v * scale * 1e4 + 0.5) / 1e4
		if dec == 0 and v ~= math.floor(v) then return (string.format("%.2f", v):gsub("0+$", ""):gsub("%.$", "")) end -- typed: finer than the steps
		return string.format("%." .. dec .. "f", v)
	end
	local function fmt(v) return plain(v) .. suffix end

	local frame = create("Frame", {
		LayoutOrder = order, Size = UDim2.new(1, s.widthOffset or -6, 0, 56), BackgroundColor3 = Theme.Item,
		BackgroundTransparency = Theme.ItemTransparency, BorderSizePixel = 0, Parent = parent,
	}, { corner(14), stroke(0.93) })
	if s.position then frame.Position = s.position end
	local boxW = math.clamp(math.max(textWidth(fmt(max), 12, Theme.FontBold), textWidth(fmt(min), 12, Theme.FontBold)) + 18, 50, 92)
	create("TextLabel", {
		Position = UDim2.fromOffset(14, 6), Size = UDim2.new(1, -(14 + 8 + boxW + 38), 0, 20), BackgroundTransparency = 1,
		Text = s.name, TextColor3 = Theme.Text, Font = Theme.Font, TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = frame,
	})
	local valueBox = create("TextBox", {
		Name = "Value", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -38, 0, 5), Size = UDim2.fromOffset(boxW, 22),
		BackgroundColor3 = Theme.Inset, BackgroundTransparency = Theme.InsetTransparency, BorderSizePixel = 0,
		Text = fmt(value), TextColor3 = Theme.Accent, Font = Theme.FontBold, TextSize = 12, ClearTextOnFocus = false,
		ClipsDescendants = true, ZIndex = 4, Parent = frame,
	}, { corner(8), stroke(0.88) })
	local edge = valueBox:FindFirstChildOfClass("UIStroke")
	local resetBtn = create("TextButton", {
		Name = "Reset", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 4), Size = UDim2.fromOffset(24, 24), BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.92, AutoButtonColor = false, Text = "", BorderSizePixel = 0, ZIndex = 4, Parent = frame,
	}, { corner(UDim.new(1, 0)), stroke(0.7) })
	local cross = iconHolder(resetBtn)
	Icons.Undo(cross, Theme.Text)
	interactive(resetBtn, 0.92, 0.8, 0.9)
	local track = create("Frame", {
		Position = UDim2.new(0, 14, 0, 40), Size = UDim2.new(1, -28, 0, 6), BackgroundColor3 = Color3.new(1, 1, 1),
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
	local typing = false
	local function render()
		local f = max > min and math.clamp((value - min) / (max - min), 0, 1) or 0 -- a typed value may lie outside of the track
		fill.Size = UDim2.fromScale(f, 1)
		knob.Position = UDim2.fromScale(f, 0.5)
		if not typing then valueBox.Text = fmt(value) end
		-- nothing to reset: the x is dim
		local changed = s.reset ~= nil and math.abs(value - s.reset) > 1e-6
		Glyph.fade(cross, changed and 0 or 0.65)
	end
	render()
	local function take(v) -- typed or reset
		if not s.free then v = math.floor(v / step + 0.5) * step end
		v = math.floor(math.clamp(v, lo, hi) * 1e6 + 0.5) / 1e6
		local changed = math.abs(v - value) > 1e-6
		value = v
		render()
		if not changed then return end
		if s.onChange then s.onChange(value) end
		if s.onCommit then s.onCommit(value) end
	end
	self:_pageField(valueBox)
	valueBox.Focused:Connect(function()
		typing = true
		edge.Color, edge.Transparency = Theme.Accent, 0.2
		valueBox.Text = plain(value) -- only the number, all of it selected: typing replaces it
		pcall(function()
			valueBox.CursorPosition = #valueBox.Text + 1
			valueBox.SelectionStart = 1
		end)
	end)
	valueBox.FocusLost:Connect(function()
		if not typing then return end
		typing = false
		if not frame.Parent then return end
		edge.Color, edge.Transparency = Color3.new(1, 1, 1), 0.88
		local v = readNumber(valueBox.Text)
		if v then take(v / scale) else render() end -- no number: the old value stays
	end)
	resetBtn.Activated:Connect(function()
		if s.reset ~= nil then take(s.reset) end
	end)

	local hit = create("TextButton", {
		Position = UDim2.fromOffset(0, 29), Size = UDim2.new(1, 0, 0, 27), BackgroundTransparency = 1, Text = "",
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
		self._sliderSince = os.clock()
		scrollFrame = frame:FindFirstAncestorOfClass("ScrollingFrame")
		if scrollFrame then scrollFrame.ScrollingEnabled = false end
		drag = { input = input, x = input.Position.X, value = math.clamp(value, min, max), width = math.max(track.AbsoluteSize.X, 1) }
		tween(knob, { Size = UDim2.fromOffset(22, 22) }, 0.1)
	end)
	local conns = {}
	table.insert(conns, UserInputService.InputChanged:Connect(function(input)
		if not drag then return end
		if input ~= drag.input and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local v = drag.value + (input.Position.X - drag.x) / drag.width * (max - min)
		v = math.clamp(math.floor(v / step + 0.5) * step, min, max)
		v = math.floor(v * 1e6 + 0.5) / 1e6
		self._sliderSince = os.clock()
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
	popup.Header.Text = f and RailUI.Upper(f.Name) or ""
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
		local cf = self.Features[key]
		if cf and cf.Window then -- entry that is a window of its own
			self:_openEntryWindow(cf.Window)
			return
		end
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

-- the text field with the cursor in it: on a page, in a window, in a monitor. nil = nobody types. one that is hidden does not count
function RailUI:_typingBox()
	local b = self._typeBox
	if not b or not b.Parent or not b:IsFocused() then b = UserInputService:GetFocusedTextBox() end
	local o = b
	while o and o ~= self.Gui do
		if o:IsA("GuiObject") and not o.Visible then return nil end
		o = o.Parent
	end
	return o and b or nil
end

-- every text field on a page: which one has the cursor, and is a finger on the way into one
function RailUI:_pageField(box)
	box.Focused:Connect(function() self._typeBox = box end)
	box.FocusLost:Connect(function(enter)
		if not enter then self._typedAt = os.clock() end -- a tap somewhere else
	end)
	box.InputBegan:Connect(function(input)
		if isPress(input) then self._typedAt = os.clock() end
	end)
end

-- the page (scroll frame) with the field you are typing in right now, nil = nobody types in a page.
-- such a page is never drawn again: that destroys the field, and the text in it is gone
function RailUI:_typingPage()
	local b = self:_typingBox()
	local page = b and b:FindFirstAncestorOfClass("ScrollingFrame")
	return page and page:GetAttribute("RailFeat") ~= nil and page or nil
end

-- re-render the pages that are currently visible (tab popup / main window / feature windows);
-- several calls in one frame = one render
function RailUI:_refreshPages()
	if self._destroyed or self._pagesQueued then return end
	self._pagesQueued = true
	task.defer(function()
		self._pagesQueued = false
		if self._destroyed then return end
		-- a rebuild would destroy the slider under the finger: wait until it is released (15 s safety limit)
		if self._sliderActive and os.clock() - (self._sliderSince or 0) < 15 then
			if not self._pagesRetry then
				self._pagesRetry = true
				task.delay(0.1, function()
					self._pagesRetry = false
					self:_refreshPages()
				end)
			end
			return
		end
		-- somebody types in a page: it waits until the cursor is out of the field, however long that takes. 0.4 s more: maybe on the way to the next field
		if self:_typingPage() then self._typedAt = os.clock() end
		if os.clock() - (self._typedAt or -1) < 0.4 then
			if not self._pagesRetry then
				self._pagesRetry = true
				task.delay(0.25, function()
					self._pagesRetry = false
					self:_refreshPages()
				end)
			end
			return
		end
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
RailUI.BLEED = 400 -- px beyond the safe area on every side, more than any notch
-- the gui does not cut at the safe area while o exists. grow = true: o itself gets the margin (its centre stays where it is)
function RailUI:_bleed(o, grow)
	local gui, B = self.Gui, RailUI.BLEED
	if grow then o.Position, o.Size = UDim2.fromOffset(-B, -B), UDim2.new(1, 2 * B, 1, 2 * B) end
	self._bleeds = self._bleeds or {}
	self._bleeds[o] = gui
	pcall(function() gui.ClipToDeviceSafeArea = false end)
	o.Destroying:Connect(function()
		self._bleeds[o] = nil
		for _, g in pairs(self._bleeds) do if g == gui then return end end
		pcall(function() gui.ClipToDeviceSafeArea = true end) -- things that wait outside stay invisible
	end)
end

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
	self:_bleed(overlay, true)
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
		-- Free = { min, max }: a typed value may go beyond the track (and is not rounded to its steps)
		el.Lo, el.Hi, el.Free = el.Min, el.Max, type(def.Free) == "table"
		if el.Free then el.Lo, el.Hi = tonumber(def.Free[1]) or el.Min, tonumber(def.Free[2]) or el.Max end
		el.Value = math.clamp(def.Default or el.Min, el.Lo, el.Hi)
		el.Reset = math.clamp(def.Reset or def.Default or el.Min, el.Lo, el.Hi) -- value of the round x
	elseif kind == "dropdown" then
		el.Options = def.Options or {}
		el.Multi = def.Multi == true
		el.Format = def.Format -- function(option) -> text, small text behind it
		el.Search = def.Search == true -- search field above the options
		el.Empty = def.Empty -- shown while nothing is picked (default: "None")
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
		el.Search = def.Search == true -- x that clears it
		el.Numeric = def.Numeric == true
	elseif kind == "color" then
		el.Value = typeof(def.Default) == "Color3" and def.Default or Color3.new(1, 1, 1)
		el.Reset = typeof(def.Reset) == "Color3" and def.Reset or el.Value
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
		if self.Free then
			value = math.clamp(value, self.Lo, self.Hi)
		else
			value = math.clamp(math.floor(value / self.Step + 0.5) * self.Step, self.Min, self.Max)
		end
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
	if self._typing and self._reload then self._reload() end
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
		el._query, el._typing, el._optScroll = nil, false, 0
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
		self._holds[scroll] = nil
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
			dec = dec, suffix = el.Suffix, reset = el.Reset, lo = el.Lo, hi = el.Hi, free = el.Free,
			onChange = function(v) el:Set(v, true) end,
			onCommit = function(v)
				if el.OnCommit then fireCallback(el.OnCommit, v) end
			end,
		})

	elseif k == "dropdown" then
		local open = el.Open == true
		-- option as text: plain (search, measuring) and rich (the second part small and dim)
		local function optText(v)
			local main, small = tostring(v), nil
			if el.Format then
				local ok, a, b = pcall(el.Format, v)
				if ok and a ~= nil then main, small = tostring(a), b end
			end
			if not small then return main, nil end
			local function esc(t) return (tostring(t):gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;")) end
			return main .. " " .. small, esc(main) .. (' <font size="10" transparency="0.35">%s</font>'):format(esc(small))
		end
		local SEARCH_H, MAX_H = 38, 214 -- with a search field the options scroll in a box of at most 6.5 rows
		local function listH(n) return el.Search and SEARCH_H + math.clamp(n * 32, 32, MAX_H) or n * 32 end
		local h = ROW_H + (open and (listH(#el.Options) + 8) or 0)
		local box = create("Frame", {
			LayoutOrder = o, Size = UDim2.new(1, -6, 0, h), BackgroundColor3 = Theme.Item,
			BackgroundTransparency = Theme.ItemTransparency, BorderSizePixel = 0, Parent = scroll,
		}, { corner(14), stroke(0.93) })
		local head = create("TextButton", {
			Size = UDim2.new(1, 0, 0, ROW_H), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Parent = box,
		})
		local shown, shownRich
		if el.Multi then
			local parts = {}
			for _, v in ipairs(el.Value) do table.insert(parts, (optText(v))) end
			shown = #parts > 0 and table.concat(parts, ", ") or el.Empty or T.none
		else
			shown = el.Empty or T.none
			if el.Value ~= nil then shown, shownRich = optText(el.Value) end
		end
		-- the name gets the width it needs, the value shows in the rest (it was cut to "W..." in narrow windows)
		local avail = math.max(width - 4, 120) - 14 - 38 - 8
		local nameNeed = textWidth(el.Name, 14, Theme.Font) + 6
		local valueW = math.min(math.max(avail - nameNeed, 40), math.max(textWidth(shown, 11, Theme.FontBold) + 6, 40)) -- (math.clamp errors when min > max)
		rowText(head, el.Name, 38 + valueW + 8)
		create("TextLabel", {
			AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -38, 0, 0), Size = UDim2.fromOffset(valueW, ROW_H),
			BackgroundTransparency = 1, Text = shownRich or shown, RichText = shownRich ~= nil, TextColor3 = Theme.Accent, Font = Theme.FontBold, TextSize = 11,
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
			local holder, query, note = box, "", nil
			local y0 = ROW_H + 4
			if el.Search then
				local field = create("TextBox", {
					Position = UDim2.fromOffset(6, ROW_H + 2), Size = UDim2.new(1, -12, 0, 30), BackgroundColor3 = Theme.Inset,
					BackgroundTransparency = Theme.InsetTransparency, BorderSizePixel = 0, Text = el._query or "", PlaceholderText = T.search,
					PlaceholderColor3 = Theme.SubText, TextColor3 = Theme.Text, Font = Theme.Font, TextSize = 13, ClearTextOnFocus = false,
					ClipsDescendants = true, TextXAlignment = Enum.TextXAlignment.Left, Parent = box,
				}, { corner(10), stroke(0.88), create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 10) }) })
				holder = create("ScrollingFrame", {
					Position = UDim2.fromOffset(0, ROW_H + SEARCH_H), Size = UDim2.new(1, 0, 0, listH(#el.Options) - SEARCH_H + 4), BackgroundTransparency = 1,
					BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = Color3.new(1, 1, 1), ScrollBarImageTransparency = 0.6,
					CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y, Parent = box,
				})
				fadeScroll(holder, 14)
				y0 = 0
				note = create("TextLabel", {
					Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = T.noResults, TextColor3 = Theme.SubText, Font = Theme.Font,
					TextSize = 12, Visible = false, Parent = holder,
				})
				query = string.lower(el._query or "")
				-- a page refresh (somebody joined) rebuilds the field: keep typing in the new one
				if el._typing then task.defer(function() if field.Parent then field:CaptureFocus() end end) end
				self:_pageField(field)
				field.Focused:Connect(function() el._typing = true end)
				field.FocusLost:Connect(function() if field.Parent then el._typing = false end end)
				field:GetPropertyChangedSignal("Text"):Connect(function()
					el._query = field.Text
					query = string.lower(field.Text)
					self._holds[holder] = nil
					el._optScroll = 0
					holder.CanvasPosition = Vector2.zero
					el._fillOptions()
				end)
				RailUI.ClearButton(box, field, { Position = UDim2.new(1, -7, 0, ROW_H + 17), ZIndex = 3 })
			end
			local rows = {}
			local function fill() -- one row for every option
				for _, r in ipairs(rows) do r.b:Destroy() end
				table.clear(rows)
				for _, opt in ipairs(el.Options) do
					local plain, rich = optText(opt)
					local selected
					if el.Multi then selected = table.find(el.Value, opt) ~= nil else selected = el.Value == opt end
					local ob = create("TextButton", {
						Position = UDim2.fromOffset(6, 0), Size = UDim2.new(1, -12, 0, 30),
						BackgroundColor3 = selected and Theme.Accent or Color3.new(1, 1, 1),
						BackgroundTransparency = selected and 0.78 or 0.95, AutoButtonColor = false, Text = "",
						BorderSizePixel = 0, Parent = holder,
					}, { corner(10) })
					table.insert(rows, { b = ob, key = string.lower(plain) })
					create("TextLabel", {
						Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -24, 1, 0), BackgroundTransparency = 1,
						Text = rich or plain, RichText = rich ~= nil, TextColor3 = selected and Theme.Accent or Theme.Text, Font = Theme.Font,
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
							el._query, el._typing = nil, false
							self._focusEl = el
							el:Set(opt, true)
						end
					end)
				end
			end
			fill()
			-- places the options that match the search; nothing is rebuilt while typing
			function el._fillOptions()
				local n = 0
				for _, r in ipairs(rows) do
					local hit = query == "" or string.find(r.key, query, 1, true) ~= nil
					r.b.Visible = hit
					if hit then
						r.b.Position = UDim2.fromOffset(6, y0 + n * 32)
						n += 1
					end
				end
				if note then
					note.Visible = n == 0
					holder.CanvasSize = UDim2.fromOffset(0, n * 32)
				end
			end
			el._fillOptions()
			function el._reload() -- other options while the cursor is in the search: only the rows are new
				if holder.Parent then
					fill()
					el._fillOptions()
				end
			end
			if el.Search then
				self:_hold(holder, el._optScroll or 0) -- several picks in a row: the list does not jump back
				holder:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
					if self._holds[holder] or not holder.Parent then return end
					local M, y = self.Main, holder.CanvasPosition.Y
					if M and holder:IsDescendantOf(M.Frame) and (not self._mainOpen or M.Morph or M.Scale.Scale ~= 1) then return end
					local room = math.max(holder.AbsoluteCanvasSize.Y - holder.AbsoluteWindowSize.Y, 0)
					if (el._optScroll or 0) > room + 1 and y >= room - 1 then return end -- only got shorter
					el._optScroll = y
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
		self:_pageField(box)
		local before = box.Text
		box.Focused:Connect(function() before = box.Text end)
		box.FocusLost:Connect(function()
			local text = box.Text
			if text == before and tostring(el.Value) ~= before then -- nothing was typed, but the program has set another text meanwhile
				box.Text = el.Value
				return
			end
			if el.Numeric and tonumber(text) == nil then
				box.Text = el.Value
				return
			end
			el:Set(text, true)
		end)
		if el.Search then RailUI.ClearButton(row, box, { Position = UDim2.new(1, -8, 0.5, 0), ZIndex = 3, Clear = function() el:Set("", true) end }) end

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
			local h0, s0, v0 = el.Reset:ToHSV() -- the round x of each track
			local function commit()
				if el.OnCommit then fireCallback(el.OnCommit, el.Value) end
			end
			local stops = {}
			for i = 0, 6 do table.insert(stops, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1))) end
			self:_slider(box, 1, {
				name = "Hue", value = hh, min = 0, max = 1, step = 0.01, scale = 100, suffix = "%", reset = h0,
				position = UDim2.fromOffset(3, ROW_H + 4), gradient = ColorSequence.new(stops),
				onChange = function(v)
					hh = v
					apply()
				end,
				onCommit = commit,
			})
			satFrame = self:_slider(box, 2, {
				name = "Saturation", value = ss, min = 0, max = 1, step = 0.01, scale = 100, suffix = "%", reset = s0,
				position = UDim2.fromOffset(3, ROW_H + 4 + 58),
				gradient = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromHSV(hh, 1, 1)),
				onChange = function(v)
					ss = v
					apply()
				end,
				onCommit = commit,
			})
			valFrame = self:_slider(box, 3, {
				name = "Brightness", value = vv, min = 0, max = 1, step = 0.01, scale = 100, suffix = "%", reset = v0,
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
			LayoutOrder = o, Size = UDim2.new(1, -6, 0, 26), BackgroundTransparency = 1, Text = RailUI.Upper(el.Name),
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

--// where you were ------------------------------------------------------------------------------------
-- a position is lost when the content gets smaller for a moment: it is drawn again, or the window shrinks into the bar. Roblox then moves it up and never
-- back. so it is written down before that and brought back afterwards, until the content has its height again

-- brings a scroll frame to y and holds it there until the size is final. a finger or the wheel on it ends that
function RailUI:_hold(scroll, y, limit, soon)
	self._holds[scroll] = nil
	y = math.max(y, 0)
	scroll.CanvasPosition = Vector2.new(scroll.CanvasPosition.X, y)
	if y < 1 then return end
	local hold = {}
	self._holds[scroll] = hold
	task.spawn(function()
		local calm, size, till, last = 0, nil, nil, os.clock() + 12
		while true do
			RunService.Heartbeat:Wait()
			if self._destroyed or self._holds[scroll] ~= hold then return end
			if not scroll.Parent then break end
			local at, canvas, M = scroll.CanvasPosition, scroll.AbsoluteCanvasSize.Y, self.Main
			local there = math.abs(at.Y - y) <= 1
			local moving = M and (M.Morph ~= nil or M.Scale.Scale ~= 1)
			if not there and soon and not moving and canvas == size and canvas - scroll.AbsoluteWindowSize.Y >= y then -- it had room and is somewhere else: it still glides, or it was you
				self._holds[scroll] = nil
				local st = self._kept[scroll]
				if st then self._spots[st.key] = { y = at.Y } end
				return
			end
			if not there then scroll.CanvasPosition = Vector2.new(at.X, y) end
			if moving then
				calm, till = 0, nil
			else
				till = till or os.clock() + (limit or 1.5)
				calm = canvas == size and calm + 1 or 0
				if there and calm >= (soon and 1 or 4) or os.clock() > till then break end
			end
			if os.clock() > last then break end
			size = canvas
		end
		if self._holds[scroll] == hold then self._holds[scroll] = nil end
	end)
end

function RailUI:_holdTouch(input, state)
	if isPress(input) then self._fingers[input] = state == 1 and Vector2.new(input.Position.X, input.Position.Y) or state == 2 and self._fingers[input] or nil end
	if state ~= 1 and input.UserInputType ~= Enum.UserInputType.MouseWheel or next(self._holds) == nil then return end
	local x, y = input.Position.X, input.Position.Y
	for scroll in pairs(self._holds) do
		local p, s = scroll.AbsolutePosition, scroll.AbsoluteSize
		if x >= p.X and x <= p.X + s.X and y >= p.Y and y <= p.Y + s.Y then self._holds[scroll] = nil end
	end
end

-- the rows of the list / tile view with the height they begin at. counted, not measured: also right while the window grows
function RailUI:_rowTops(scroll)
	local list = scroll:FindFirstChildOfClass("UIListLayout")
	local pad = scroll:FindFirstChildOfClass("UIPadding")
	local rows, tops, order = {}, {}, {}
	for _, c in ipairs(scroll:GetChildren()) do if c:IsA("GuiObject") then table.insert(rows, c) end end
	table.sort(rows, function(a, b) return a.LayoutOrder < b.LayoutOrder end)
	local y = pad and pad.PaddingTop.Offset or 0
	local function add(o, top, h)
		local id = o:GetAttribute("RailRow")
		if id and not tops[id] then
			tops[id] = top
			table.insert(order, { id = id, top = top, h = h })
		end
	end
	for _, c in ipairs(rows) do
		add(c, y, c.Size.Y.Offset)
		local cols = c:GetAttribute("RailCols")
		if cols then
			local cell = c:FindFirstChildOfClass("UIGridLayout")
			local h, gap = cell.CellSize.Y.Offset, cell.CellPadding.Y.Offset
			local tiles = {}
			for _, t in ipairs(c:GetChildren()) do if t:IsA("GuiObject") then table.insert(tiles, t) end end
			table.sort(tiles, function(a, b) return a.LayoutOrder < b.LayoutOrder end)
			for i, t in ipairs(tiles) do add(t, y + math.floor((i - 1) / cols) * (h + gap), h) end
		end
		y += c.Size.Y.Offset + (list and list.Padding.Offset or 0)
	end
	return tops, order
end

-- writes down where a scroll frame is. not while the main window is on its way (or closed): what it says then is not where you were
function RailUI:_spotSave(key, scroll)
	if self._holds[scroll] then return end -- still on its way to the place that is written down
	local M = self.Main
	if M and scroll:IsDescendantOf(M.Frame) and (not self._mainOpen or M.Morph or math.abs(M.Scale.Scale - 1) > 0.001) then return end
	local y = scroll.CanvasPosition.Y
	local spot = { y = y }
	if (key == "list" or key == "grid") and y > 1 then
		local _, order = self:_rowTops(scroll)
		for _, e in ipairs(order) do
			if e.top + e.h > y then
				if e.top < y + scroll.AbsoluteSize.Y then spot.id, spot.off = e.id, y - e.top end
				break
			end
		end
	end
	self._spots[key] = spot
end

function RailUI:_spotBack(key, scroll)
	local spot = self._spots[key]
	if not spot then return end
	local y = spot.y
	if spot.id then
		local top = self:_rowTops(scroll)[spot.id]
		if top then y = top + spot.off end
	end
	self:_hold(scroll, y)
end

-- everything that is on the screen in the main window
function RailUI:_spotMain(save)
	local M = self.Main
	if not M then return end
	local function go(key, scroll)
		if save then self:_spotSave(key, scroll) else self:_spotBack(key, scroll) end
	end
	if self.MainTab == "monitors" then
		for i, c in ipairs(M.Mon.Cols) do if c.Visible then go("mon:" .. tostring(M.Mon.N) .. ":" .. i, c) end end
	elseif self.TabView == 3 then
		if M.GridFor ~= "?" then go("grid", M.Grid) end
	else
		if M.ListFor ~= "?" then go("list", M.List) end
		local page = M.Content:GetAttribute("RailFeat")
		if page then go("page:" .. page, M.Content) end
		if M.StatusHost.Def then go("status:" .. M.StatusHost.Def._tile.Id, M.Status) end
	end
end

function RailUI:_spotWindow(w)
	local page = w.Scroll and w.Scroll:GetAttribute("RailFeat")
	if page then self:_spotSave("page:" .. page, w.Scroll) end
	if w.StatusHost and w.StatusHost.Def then self:_spotSave("status:" .. w.StatusHost.Def._tile.Id, w.StatusHost.Scroll) end
end

-- the list / tiles were drawn again. was, now: "" = all of them, "?" = what a search has found
function RailUI:_spotSearch(key, scroll, was, now)
	if was == now or not was then return end
	if now == "?" then
		self._holds[scroll] = nil
		scroll.CanvasPosition = Vector2.zero
	else
		self:_spotBack(key, scroll)
	end
end

-- a scroll frame of your own: remembers its place under this key and goes back to it. call it when its content is there (again)
function RailUI:KeepScroll(scroll, key)
	key = "own:" .. tostring(key)
	local st = self._kept[scroll]
	if not st then
		st = {}
		self._kept[scroll] = st
		scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
			if self._holds[scroll] or not scroll.Parent then return end
			local y, old = scroll.CanvasPosition.Y, self._spots[st.key]
			local room = math.max(scroll.AbsoluteCanvasSize.Y - scroll.AbsoluteWindowSize.Y, 0)
			if old and old.y > room + 1 and y >= room - 1 then return end -- not you: its content got shorter (drawn again, the window closes)
			self._spots[st.key] = { y = y }
		end)
		pcall(function() scroll.Destroying:Connect(function() self._kept[scroll], self._holds[scroll] = nil, nil end) end)
	end
	local same = st.key == key
	st.key = key
	local spot = self._spots[key]
	if same and spot and math.abs(scroll.CanvasPosition.Y - spot.y) <= 1 and scroll.AbsoluteCanvasSize.Y - scroll.AbsoluteWindowSize.Y >= spot.y then
		local p, s = scroll.AbsolutePosition, scroll.AbsoluteSize
		for _, at in pairs(self._fingers) do -- you are scrolling in it right now
			if at.X >= p.X and at.X <= p.X + s.X and at.Y >= p.Y and at.Y <= p.Y + s.Y then return end
		end
	end
	self:_hold(scroll, spot and spot.y or 0, 6, true) -- it may have to be loaded first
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
	if sameFeature and self:_typingPage() == scroll then self:_refreshPages() return end -- you are typing in it: when you are done
	local spots = ctx.key ~= nil and (ctx.key == "main.content" or ctx.key:sub(1, 4) == "win.")
	if not sameFeature then
		local was = scroll:GetAttribute("RailFeat")
		if spots and was then self:_spotSave("page:" .. was, scroll) end
		self._holds[scroll] = nil
	end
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

	local pinBelow = false
	if ctx.title then
		-- heading + pin toggle directly next to it (replaces the "Pin to bar" row). if they do not fit side by side, the row stays
		local row = create("Frame", {
			LayoutOrder = nxt(), Size = UDim2.new(1, -6, 0, 30), BackgroundTransparency = 1, Parent = scroll,
		})
		local starW = 34
		local pinW = math.max(math.ceil(textWidth(T.pin, 12, Theme.FontBold)) + 4 + 12 + 40 + 8, 90)
		local nameW = math.ceil(textWidth(feat.Name, 18, Theme.FontBold)) + 8
		pinBelow = 6 + nameW + starW + 4 + pinW > width - 6
		local labelW = math.clamp(nameW, 40, math.max(width - 6 - (pinBelow and 0 or pinW) - starW - 10, 40))
		create("TextLabel", {
			Position = UDim2.fromOffset(6, 0), Size = UDim2.fromOffset(labelW, 30), BackgroundTransparency = 1,
			Text = feat.Name, TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = 18,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = row,
		})
		self:_starButton(row, feat.Id, UDim2.fromOffset(6 + labelW + starW / 2, 15), UDim2.fromOffset(starW, 30)) -- favorite
		-- right edge of the row: the switch sits at the same x as the switches of all other rows
		if not pinBelow then
			local pinBtn = create("TextButton", {
				Name = "PinSwitch", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 3), Size = UDim2.fromOffset(pinW, 24),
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
	if pinBelow or (not ctx.noPin and not ctx.title) then
		local pinRow = self:_row(scroll, nxt(), ROW_H, true)
		if pinBelow then pinRow.Name = "PinSwitch" end
		rowText(pinRow, pinBelow and T.pin or T.pinToBar, 70)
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
	if pend then self:_applyKeep(scroll, pend) elseif spots and not sameFeature then self:_spotBack("page:" .. feat.Id, scroll) end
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
	if self.TabView == 1 then return SIDE_ICONS end
	if self.TabView == 2 then return SIDE_NAMES end
	return 0
end

-- BaseW is the width of the view with names. this is what the view that is open needs less
function RailUI:_viewCut()
	return self.TabView == 1 and self.MainTab ~= "monitors" and SIDE_CUT or 0
end

function RailUI:_mainSize() -- what the user picked, as far as the screen allows it
	local sc = self:_screen()
	local maxW, maxH = sc.X - 24, sc.Y - 12
	local w = math.floor(math.clamp(self.MainSize and self.MainSize.X or 560, math.min(MAIN_MIN, maxW), maxW + SIDE_CUT)) -- the icons-only view can use more than the screen has for the one with names
	local h = math.floor(math.clamp(self.MainSize and self.MainSize.Y or 320, math.min(240, maxH), maxH))
	if self.MainSize and h >= sc.Y - 25 then h = math.floor(maxH) end -- it was as high as it could get: it still is (before 0.27.0 there were 12 px left above and below)
	return w, h
end

function RailUI:_buildMain()
	local w, h = self:_mainSize()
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
		Frame = main, Scale = scale, W = math.min(w, self:_screen().X - 24), H = h, BaseW = w, ContentW = w - 204, Narrow = false, NarrowW = self.MainNarrowW,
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

	-- two tabs: the features (tapped again: icons only -> icons + names -> features only) and the monitors
	M.Tabs = create("Frame", {
		Name = "Tabs", Size = UDim2.fromOffset(30, 30), Position = UDim2.fromOffset(180, 11), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.92, BorderSizePixel = 0,
		ZIndex = 3, Parent = main,
	}, { corner(UDim.new(1, 0)), stroke(0.86) })
	M.TabMark = create("Frame", {
		Name = "Mark", Size = UDim2.fromOffset(30, 30), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.8, BorderSizePixel = 0, ZIndex = 3, Parent = M.Tabs,
	}, { corner(UDim.new(1, 0)), stroke(0.7) })
	local function tab(name, x)
		local b = create("TextButton", {
			Name = name, Size = UDim2.fromOffset(30, 30), Position = UDim2.fromOffset(x, 0), AutoButtonColor = false, Text = "", BackgroundColor3 = Color3.new(1, 1, 1),
			BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 4, Parent = M.Tabs,
		}, { corner(UDim.new(1, 0)) })
		interactive(b, 1, 0.9, 0.9)
		return b, iconHolder(b)
	end
	M.ModeBtn, M.ModeIcon = tab("ViewMode", 0)
	M.ModeBtn.Activated:Connect(function()
		if self.MainTab == "monitors" then self:SetMainTab("features") else self:SetTabView(self.TabView % 3 + 1) end
	end)
	M.MonBtn, M.MonIcon = tab("Monitors", 34)
	Icons.Monitors(M.MonIcon, Theme.Text)
	M.MonBtn.Activated:Connect(function() self:SetMainTab(self.MainTab == "monitors" and "features" or "monitors") end)

	local close = self:_iconButton(main, UDim2.fromOffset(30, 30), Icons.Close, 0, UDim.new(1, 0), 1)
	close.AnchorPoint = Vector2.new(1, 0)
	close.Position = UDim2.new(1, -12, 0, 11)
	close.ZIndex = 3
	M.CloseBtn = close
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
		if M.Search.Text ~= "" and os.clock() < (M.SearchShut or 0) and not M.Search:IsFocused() then
			M.Search.Text = ""
			return
		end
		M.SearchAt = os.clock()
		if M.Search.Text ~= "" and self.MainTab == "monitors" then self:SetMainTab("features") end -- somebody looks for a feature
		self:_layoutMainHeader()
		if self.TabView == 3 then self:_refreshMain() elseif self._mainOpen then self:_refreshMainList() end -- not the open page: you may be using it
	end)
	RailUI.ClearButton(M.SearchFrame, M.Search, { ZIndex = 6, Clear = function() self:_clearMainSearch() end })

	local drag
	header.InputBegan:Connect(function(input)
		if not isPress(input) or drag or not self:_onTop(main, input) then return end
		self:_morphEnd() -- first: the window is at its real place then
		drag = {
			input = input, start = Vector2.new(input.Position.X, input.Position.Y),
			ox = main.Position.X.Offset, oy = main.Position.Y.Offset,
		}
		M.Dragging = true
		if M.PosTween then
			M.PosTween:Cancel()
			M.PosTween = nil
		end
	end)
	table.insert(self._conns, UserInputService.InputChanged:Connect(function(input)
		if not drag then return end
		if input ~= drag.input and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local d = Vector2.new(input.Position.X, input.Position.Y) - drag.start
		local s2 = self:_screen()
		local mx, my = math.max((s2.X - M.W) / 2, 0), math.max((s2.Y - M.H) / 2 - 6, 0)
		local px = math.clamp(drag.ox + d.X, -mx, mx)
		local slow = false
		local aw = self:_fwAttached()
		if aw then
			-- main + attached window move as one block that stays on the screen. pulled well over to the other end: the window changes its side
			local want = s2.X / 2 + drag.ox + d.X - M.W / 2
			local hi = math.max(s2.X - 6 - (M.W + 10 + aw.W), 6)
			local right, left = math.clamp(want, 6, hi), math.clamp(want, 6 + aw.W + 10, hi + aw.W + 10) -- window right / left of main
			local toR, toL = math.abs(want - right), math.abs(want - left)
			if aw.Side == -1 and toR + 40 < toL then
				aw.Side, slow = 1, true
			elseif aw.Side ~= -1 and toL + 40 < toR then
				aw.Side, slow = -1, true
			end
			px = (aw.Side == -1 and left or right) + M.W / 2 - s2.X / 2
		end
		M.Rest = UDim2.new(0.5, math.floor(px), 0.5, math.floor(math.clamp(drag.oy + d.Y, -my, my)))
		self:_glideTo(main, M.Rest, slow)
		self:_placeAttached(nil, slow) -- the attached feature window follows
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
		create("UIPadding", { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 20), PaddingLeft = UDim.new(0, 2) }),
	})
	bindCanvas(M.Content)
	fadeScroll(M.Content)

	-- status column (views 1 + 2, rail:AddStatus): live state of the open feature, right of the page
	M.SLine = create("Frame", {
		Position = UDim2.new(1, -(2 + STATUS_FOLD), 0, 60), Size = UDim2.new(0, 1, 1, -72), BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.9, BorderSizePixel = 0, Visible = false, ZIndex = 2, Parent = main,
	})
	M.Status = create("ScrollingFrame", {
		Position = UDim2.new(1, -(10 + STATUS_FOLD + STATUS_W), 0, 60), Size = UDim2.new(0, STATUS_W, 1, -72), BackgroundTransparency = 1,
		BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = Color3.new(1, 1, 1), ScrollBarImageTransparency = 0.6,
		CanvasSize = UDim2.new(), Visible = false, ZIndex = 2, Parent = main,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }),
		create("UIPadding", { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 20), PaddingRight = UDim.new(0, 4) }),
	})
	bindCanvas(M.Status)
	fadeScroll(M.Status)
	M.StatusHost = { Scroll = M.Status, W = STATUS_W - 6, Conns = {}, Alive = function()
		return self.Main == M and self._mainOpen and M.StatusActive ~= nil and M.Status.Visible
	end }
	M.SLine2 = create("Frame", { -- line between page and open column (SLine = line before the edge strip)
		Position = UDim2.new(1, -(10 + STATUS_FOLD + STATUS_W + 8), 0, 60), Size = UDim2.new(0, 1, 1, -72), BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.9, BorderSizePixel = 0, Visible = false, ZIndex = 2, Parent = main,
	})
	-- open / fold: a pointed double arrow in the middle of the right edge, no button shape. only there when the open feature
	-- has a status column. they point where the edge will move: right = opens, left = folds
	M.StatusBtn = create("TextButton", {
		Name = "StatusFold", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -16, 0.5, 6), Size = UDim2.fromOffset(32, 72),
		AutoButtonColor = false, Text = "", BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 7, Parent = main,
	})
	M.StatusIcon = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(20, 32),
		BackgroundTransparency = 1, Parent = M.StatusBtn,
	})
	local function arrowColor(c)
		for _, f in ipairs(M.StatusIcon:GetChildren()) do
			if f:IsA("Frame") then tween(f, { BackgroundColor3 = c }, 0.12) end
		end
	end
	interactive(M.StatusBtn, nil, nil, 0.88)
	M.StatusBtn.MouseEnter:Connect(function() arrowColor(Theme.Text) end)
	M.StatusBtn.MouseLeave:Connect(function() arrowColor(Theme.SubText) end)
	M.StatusBtn.Activated:Connect(function()
		self._statusMode = (M.StatusOpen and "closed") or "open"
		self:_statusApply(true)
	end)

	-- features only (view 3): all features as tiles, 4 per row (2 while a feature window is attached)
	M.Grid = create("ScrollingFrame", {
		Position = UDim2.fromOffset(12, 60), Size = UDim2.new(1, -24, 1, -72), BackgroundTransparency = 1,
		BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = Color3.new(1, 1, 1),
		ScrollBarImageTransparency = 0.6, CanvasSize = UDim2.new(), Visible = false, ZIndex = 2, Parent = main,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
		create("UIPadding", {
			PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 20), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4),
		}),
	})
	bindCanvas(M.Grid)
	fadeScroll(M.Grid)

	self:_buildMonTab()

	-- resize grip (bottom right): the window is center-anchored, so the position follows to keep the top-left corner.
	-- hidden while the window is narrow (a feature window is attached)
	local grip = create("TextButton", {
		Name = "Resize", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 0, 1, 0), Size = UDim2.fromOffset(36, 36), -- the whole corner, for a finger
		BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 6, Parent = main,
	})
	M.Grip = grip
	Icons.ResizeGrip(iconHolder(grip), Theme.SubText)
	interactive(grip, 1, 1, 0.9)
	local rs
	local function startResize(input)
		if not isPress(input) or rs or drag or not self:_onTop(main, input) then return end
		self:_morphEnd()
		self:_glideStop(main)
		if M.PosTween then M.PosTween:Cancel() end
		if M.SizeTween then M.SizeTween:Cancel() end -- it would pull against the finger
		main.Position, main.Size = M.Rest, UDim2.fromOffset(M.W, M.H)
		rs = {
			input = input, start = Vector2.new(input.Position.X, input.Position.Y), w = M.W, h = M.H, -- what is seen, also beside a docked monitor
			ox = M.Rest.X.Offset, oy = M.Rest.Y.Offset, narrow = M.Narrow, mons = self.MainTab == "monitors",
		}
		M.Resizing = true
		if not rs.narrow and self:_statusFor(self._mainFeature) then
			M.StatusHold = M.StatusOpen == true
			rs.reopen = M.StatusHold or self._statusMode == "pulled" -- folded with the arrows (or by itself): stays folded
		end
		if rs.narrow then
			-- a feature window is attached: only the main window changes. the window keeps the height it has now
			-- (it would follow the main window height otherwise); its width does not depend on the narrow width
			local aw = self:_fwAttached()
			if aw then aw.UserH = aw.UserH or aw.Height() end
		end
	end
	grip.InputBegan:Connect(function(input) startResize(input) end)
	table.insert(self._conns, UserInputService.InputChanged:Connect(function(input)
		if not rs then return end
		if input ~= rs.input and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
		local d = Vector2.new(input.Position.X, input.Position.Y) - rs.start
		-- each direction starts after 4 px: pulling only the height does not touch the width
		if not rs.ax and math.abs(d.X) >= 4 then
			rs.ax = math.clamp(d.X, -4, 4)
			M.Squeeze = 0
		end
		if not rs.ay and math.abs(d.Y) >= 4 then rs.ay = math.clamp(d.Y, -4, 4) end
		if not rs.ax and not rs.ay then return end
		local s2 = self:_screen()
		local aw = rs.narrow and self:_fwAttached() or nil
		local nw, folded = rs.w, false
		if rs.ax then
			local raw = rs.w + d.X - rs.ax
			local cut = self:_viewCut()
			local least = MAIN_MIN - cut
			local minW, maxW, ext = least, s2.X - 24, 0
			if rs.narrow then
				-- narrow: from 2 columns up to what is left next to the feature window
				minW, maxW = GRID_MIN, s2.X - 12 - 10 - (aw and aw.W or self:_fwWidth())
			elseif rs.mons then
				maxW = s2.X - 12
			elseif M.StatusHold ~= nil then
				-- the status column sits on top of the user's width. too narrow for page + column: it folds, wide enough: it opens
				maxW = s2.X - 12
				local both = math.min(least + STATUS_FOLD + STATUS_GAP + STATUS_W, maxW)
				local open = M.StatusHold
				if open and raw < both - 8 then open = false elseif not open and rs.reopen and raw >= math.min(both + 8, maxW) then open = true end
				folded = open ~= M.StatusHold
				M.StatusHold = open
				ext = open and (STATUS_FOLD + STATUS_GAP + STATUS_W) or STATUS_FOLD
				minW = open and both or least + STATUS_FOLD
			end
			nw = math.floor(math.clamp(raw, math.min(minW, maxW), math.max(maxW, 1)))
			if rs.narrow and rs.mons then
				M.NarrowMonW = nw
			elseif rs.narrow then
				M.NarrowW = nw
			elseif rs.mons then
				self.MonTabW = nw
			elseif nw ~= M.W then -- BaseW drives the feature window width: untouched while narrow
				M.BaseW = math.max(nw - ext + cut, 300)
			end
		end
		local nh = rs.h
		if rs.ay then nh = math.floor(math.clamp(rs.h + d.Y - rs.ay, math.min(240, s2.Y - 12), math.max(s2.Y - 12, 1))) end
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
		local mx, my = math.max((s2.X - nw) / 2, 0), math.max((s2.Y - nh) / 2 - 6, 0)
		M.W, M.H = nw, nh
		main.Size = UDim2.fromOffset(nw, nh)
		main.Position = UDim2.new(0.5, math.clamp(px, -mx, mx), 0.5, math.clamp(py, -my, my))
		M.Rest = main.Position
		if not rs.narrow then M.StatusExtra, M.StatusOpen = self:_statusExtra() end
		self:_layoutMain()
		self:_gridFit()
		if folded then self:_refreshMain() end -- the page gets a lot wider or narrower at once
		if aw then self:_placeAttached() end
	end))
	table.insert(self._conns, UserInputService.InputEnded:Connect(function(input)
		if not rs then return end
		if input == rs.input or (input.UserInputType == Enum.UserInputType.MouseButton1
			and rs.input.UserInputType == Enum.UserInputType.MouseButton1) then
			rs = nil
			M.Resizing = false
			local open = M.StatusHold
			M.StatusHold = nil
			if open ~= nil then -- the column stays as it was let go
				if open and self._statusMode == "pulled" then self._statusMode = nil end
				local _, now = self:_statusExtra()
				if now ~= open then self._statusMode = open and "open" or "pulled" end
			end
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
	local mons = self.MainTab == "monitors"
	local showSidebar = self.TabView ~= 3 and not mons
	local showGrid = self.TabView == 3 and not mons
	local cl = self.TabView ~= 3 and (sb + 26) or 12
	M.List.Visible = showSidebar
	M.VLine.Visible = showSidebar
	M.List.Size = UDim2.new(0, sb, 1, -72)
	M.VLine.Position = UDim2.fromOffset(sb + 18, 60)
	M.Content.Visible = not showGrid and not mons
	M.Content.Position = UDim2.fromOffset(cl, 60)
	-- status column on the right: edge strip with the arrows, plus the column when it is open. nothing without a status
	local st = (not showGrid and not M.Narrow) and self:_statusFor(self._mainFeature) or nil
	local open = st ~= nil and M.StatusOpen == true
	M.StatusActive = open and st or nil
	local sw = st and (STATUS_FOLD + (open and (STATUS_W + STATUS_GAP) or 0)) or 0
	M.Content.Size = UDim2.new(1, -(cl + 10 + sw), 1, -72)
	M.ContentW = M.W - cl - 10 - sw
	M.SLine.Visible = st ~= nil
	M.SLine2.Visible = open
	M.Status.Visible = open
	M.StatusBtn.Visible = st ~= nil
	if st and M._foldIcon ~= open then
		M._foldIcon = open
		for _, c in ipairs(M.StatusIcon:GetChildren()) do c:Destroy() end
		Icons.EdgeArrows(M.StatusIcon, Theme.SubText, open and -1 or 1)
	end
	if M.StatusHost.Def ~= M.StatusActive then self:_statusFill(M.StatusHost, M.StatusActive) end
	M.Grid.Visible = showGrid
	self:_monTabLayout()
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
	local at = UDim2.fromOffset(self.MainTab == "monitors" and 34 or 0, 0)
	if M.TabMark.Position ~= at then
		if self._mainOpen and not self._noIntro then tweenEx(M.TabMark, { Position = at }, 0.25) else M.TabMark.Position = at end
	end
end

-- the search hangs on the right edge of the window. its width is a part of the window: while the window is on its way to another width, the left end of
-- the search goes straight from its old place to the new one, as long and as soft as the window
function RailUI:_searchSize(size, other) -- other: it turns into the magnifier or back
	local M = self.Main
	local f = M.SearchFrame
	local left = M.SizeFrom and not M.Resizing and M.SizeFrom + M.SizeDur - os.clock() or 0
	if M.SearchTo == size and os.clock() < (M.SearchEnd or 0) and not M.Resizing then return end -- on its way there already
	if M.SearchTween then
		M.SearchTween:Cancel()
		M.SearchTween = nil
	end
	local dur = left > 0.02 and left or other and 0.2 or 0
	if dur > 0 and M.Frame.Visible then
		local w = M.Frame.Size.X.Offset
		local now = f.Size.X.Scale * w + f.Size.X.Offset
		f.Size = UDim2.new(size.X.Scale, now - size.X.Scale * w, 0, 30) -- looks the same, counted like the new size
		M.SearchTo, M.SearchEnd = size, os.clock() + dur
		M.SearchTween = tweenEx(f, { Size = size }, dur)
	else
		M.SearchTo, M.SearchEnd = size, 0
		f.Size = size
	end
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
	local right = M.W - 50 -- directly left of the close button
	local both = self:HasMonitors() and x + 64 + 6 <= right - 30 -- a narrow window beside a feature window: only the view button
	M.Tabs.Position, M.Tabs.Size = UDim2.fromOffset(x, 11), UDim2.fromOffset(both and 64 or 30, 30)
	M.MonBtn.Visible = both
	M.TabMark.Visible = both
	local leftBound = x + (both and 64 or 30) + 10
	local contentLeft = (self.TabView ~= 3 and self.MainTab ~= "monitors") and (self:_sidebarWidth() + 26) or 12
	local left = math.max(contentLeft, leftBound)
	local full = math.clamp(right - left, 80, 460)
	local tight = M.Narrow or right - leftBound < 100
	local collapsed = tight and not M.SearchFocus and M.Search.Text == ""
	if tight and not collapsed then full = math.clamp(right - 12, 80, 460) end -- focused: grows over the title
	local state = collapsed and "icon" or "full"
	self:_searchSize(collapsed and UDim2.fromOffset(30, 30) or UDim2.new(1, full - M.W, 0, 30), M._searchState ~= nil and M._searchState ~= state)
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
		M.Tabs.Visible = not covers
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
	if self._mainOpen then self:_spotMain(true) end
	if self.Main and (n == 3) ~= (self.TabView == 3) then -- the one that is hidden now may lose its place: do not write that down later
		local key = n == 3 and "ListFor" or "GridFor"
		if self.Main[key] == "" then self.Main[key] = nil end
	end
	self.TabView, self.MainTab = n, "features"
	local M = self.Main
	if M then
		M.Narrow = nil -- the narrow width depends on the view: compute it again
		if n ~= 3 then -- attached feature windows only exist in the features-only view (custom windows stay)
			for _, w in ipairs(table.clone(self._fws)) do
				if w.Attached and (not w.Custom or w.Custom.StatusWin) then self:_closeWindow(w) end -- the column takes over
			end
		end
		self:_syncNarrow()
		self:_layoutMain()
		self:_refreshMain()
		if self._mainOpen then self:_spotMain(false) end
	end
	self:_saveSoon()
end

function RailUI:GetTabView()
	return self.TabView
end

-- features grouped by category, user categories first, internal ones (Settings) last
-- features-only view: every status is a tile of its own, right behind the first feature it belongs to
function RailUI:_groupedFeatures(q)
	local groups, order = {}, {}
	local igroups, iorder = {}, {}
	local function add(f, cat, internal)
		local g, o = groups, order
		if internal then g, o = igroups, iorder end
		if not g[cat] then
			g[cat] = {}
			table.insert(o, cat)
		end
		table.insert(g[cat], f)
	end
	local tiles = self.TabView == 3 and self.StatusOn
	local done = {}
	for _, id in ipairs(self.FeatureOrder) do
		local f = self.Features[id]
		if matchScore(f, q) then add(f, f.Category, f.Internal) end
		if tiles then
			for _, def in ipairs(self._statusDefs) do
				local first = def._first and self.Features[def._first] and def._first -- Features = {...}: behind the first one listed
				if not done[def] and self:_statusCovers(def, f) and (not first or first == id) then
					done[def] = true
					def._tile.Category = f.Category
					if matchScore(def._tile, q) then add(def._tile, f.Category, f.Internal) end
				end
			end
		end
	end
	local result = {}
	if q == "" then -- shortcuts to entries that are also in their own category
		local T = self:_t()
		for _, sp in ipairs({ { T.favorites, self.Favorites }, { T.recent, self._recentShown } }) do
			local list = {}
			for _, id in ipairs(sp[2]) do
				local f = self.Features[id]
				if f and not (sp[1] == T.recent and self:IsFavorite(id)) then table.insert(list, f) end
			end
			if #list > 0 then table.insert(result, { cat = sp[1], features = list, special = true }) end
		end
	end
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
	local text = RailUI.Upper(cat)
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

-- small switch on an entry: ring = off, filled = on. tapping it switches the feature without opening its page
function RailUI:_quickDot(parent, f, pos, size)
	local hit = create("TextButton", {
		Name = "QuickDot", AnchorPoint = Vector2.new(0.5, 0.5), Position = pos, Size = size, BackgroundTransparency = 1, Text = "",
		AutoButtonColor = false, ZIndex = 3, Parent = parent,
	})
	local d = create("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(10, 10),
		BackgroundColor3 = Theme.Accent, BackgroundTransparency = f.State and 0 or 1, BorderSizePixel = 0, ZIndex = 3, Parent = hit,
	}, { corner(UDim.new(1, 0)), stroke(f.State and 0.2 or 0.5, 1.5, f.State and Theme.Accent or Color3.new(1, 1, 1)) })
	interactive(hit, 1, 1, 0.8)
	hit.MouseEnter:Connect(function() tween(d, { Size = UDim2.fromOffset(13, 13) }, 0.1) end)
	hit.MouseLeave:Connect(function() tween(d, { Size = UDim2.fromOffset(10, 10) }, 0.1) end)
	hit.Activated:Connect(function()
		self:_touchRecent(f.Id)
		self:SetFeature(f.Id, not f.State)
	end)
	return hit
end

-- star: filled = favorite
function RailUI:_starButton(parent, id, pos, size)
	local on = self:IsFavorite(id)
	local b = create("TextButton", {
		Name = "Star", AnchorPoint = Vector2.new(0.5, 0.5), Position = pos, Size = size, BackgroundTransparency = 1, Text = "",
		AutoButtonColor = false, ZIndex = 3, Parent = parent,
	})
	Icons.Star(iconHolder(b), on and Theme.Accent or Theme.SubText, on)
	interactive(b, 1, 1, 0.8)
	b.Activated:Connect(function() self:SetFavorite(id, not self:IsFavorite(id)) end)
	return b
end

function RailUI:_refreshMainList()
	local M = self.Main
	if not M or self.TabView == 3 then return end
	local keepPos = holdScroll(M.List)
	local pend = self:_takeKeep("main.list")
	local q = (M.Search.Text:lower():gsub("^%s+", ""):gsub("%s+$", ""))
	local iconsOnly = self.TabView == 1
	local searching = q ~= ""
	local was, now = M.ListFor, searching and "?" or ""
	if was ~= "?" and searching then
		if was == "" then self:_spotSave("list", M.List) end
		M.SearchFrom = self._mainFeature
	end
	M.ListFor = now
	for _, c in ipairs(M.List:GetChildren()) do
		if c:IsA("GuiObject") then c:Destroy() end
	end
	local order = 0
	for gi, g in ipairs(self:_groupedFeatures(q)) do
		order += 1
		local collapsed = (not searching) and self.CatCollapsed[g.cat] == true
		self:_catHeader(M.List, order, g.cat, {
			first = gi == 1, compact = iconsOnly, inset = -4, maxText = 120, collapsed = collapsed, searching = searching,
		})
		for i, f in ipairs(collapsed and {} or g.features) do
			order += 1
			local selected = f.Id == self._mainFeature and not f.Window
			local lit = f.Type == "toggle" and f.State
			-- belongs to the entry above it: indented with a thin line (names view, inside its own category only)
			local child = f.Parent ~= nil and not g.special and not searching and not iconsOnly
			local holder, inset = M.List, 0
			if child then
				inset = 16
				holder = create("Frame", { LayoutOrder = order, Size = UDim2.new(1, -4, 0, 30), BackgroundTransparency = 1, Parent = M.List })
				local nf = g.features[i + 1]
				local more = nf ~= nil and nf.Parent ~= nil
				create("Frame", {
					Position = UDim2.fromOffset(7, -3), Size = UDim2.new(0, 1, more and 1 or 0.5, more and 3 or 3), BackgroundColor3 = Color3.new(1, 1, 1),
					BackgroundTransparency = 0.78, BorderSizePixel = 0, Parent = holder,
				})
				create("Frame", {
					Position = UDim2.new(0, 7, 0.5, 0), Size = UDim2.fromOffset(7, 1), BackgroundColor3 = Color3.new(1, 1, 1),
					BackgroundTransparency = 0.78, BorderSizePixel = 0, Parent = holder,
				})
			end
			local btn = create("TextButton", {
				LayoutOrder = order, Position = UDim2.fromOffset(inset, 0), Size = child and UDim2.new(1, -inset, 1, 0) or UDim2.new(1, -4, 0, 34),
				AutoButtonColor = false, Text = "", BackgroundColor3 = selected and Theme.Accent or Theme.Item,
				BackgroundTransparency = selected and 0.7 or 0.95, BorderSizePixel = 0, Parent = holder,
			}, { corner(child and 10 or 12), stroke(selected and 0.6 or 0.94, 1, selected and Theme.Accent or Color3.new(1, 1, 1)) })
			if iconsOnly then
				self:_featureIcon(btn, f, Theme.Text, UDim2.new(0.5, 0, 0.5, 0))
			else
				if not child then self:_featureIcon(btn, f, Theme.Text, UDim2.new(0, 20, 0.5, 0)) end
				local x = child and 10 or 38
				create("TextLabel", {
					Position = UDim2.fromOffset(x, 0), Size = UDim2.new(1, -(x + (f.Type == "toggle" and 28 or 8)), 1, 0), BackgroundTransparency = 1,
					Text = child and f.Short or f.Name, TextColor3 = Theme.Text, Font = Theme.Font, TextSize = child and 12 or 13,
					TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = btn,
				})
			end
			if f.Type == "toggle" and not iconsOnly then
				self:_quickDot(btn, f, UDim2.new(1, -14, 0.5, 0), UDim2.fromOffset(30, 30))
			elseif lit then
				create("Frame", {
					AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.fromOffset(7, 7), BackgroundColor3 = Theme.Accent,
					Position = UDim2.new(1, -5, 0, 8), BorderSizePixel = 0, Parent = btn,
				}, { corner(UDim.new(1, 0)) })
			end
			interactive(btn, selected and 0.7 or 0.95, selected and 0.62 or 0.88, 0.97)
			self:_regAnchor("feat:" .. f.Id, btn)
			if not g.special then (child and holder or btn):SetAttribute("RailRow", f.Id) end
			if selected then M.PickedRow = child and holder or btn end
			btn.Activated:Connect(function()
				self:_touchRecent(f.Id)
				if f.Window then
					self:_openEntryWindow(f.Window)
					return
				end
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
	if pend then self:_applyKeep(M.List, pend) else self:_spotSearch("list", M.List, was, now) end
end

-- icon, name, switch and star of a box. above: icon over the name, beside: icon and name in one row
function RailUI:_tileContent(tile, f, w, font)
	local k, h = math.clamp(TILE.k, 0.75, 1.5), TILE.h
	local size = math.clamp(math.floor(12 * k + 0.5), 10, 16)
	local icon, dot, star = 20 * k, f.Type == "toggle", not f.Status
	local row = TILE.beside and h / 2 or 16
	local right = 6 -- what the switch and the star need in the row
	if dot then right += 22 end
	if star then right += 22 end
	local ix, iy, nx, ny, nw, nh, align
	if TILE.beside then
		local room = w - right - 10 - icon - 8
		nx, ny, nw, nh, align = 10 + icon + 8, 2, room, h - 4, Enum.TextXAlignment.Left
		if TILE.center then
			local need = math.min(textWidth(f.Name, size, font) + 2, room)
			nx += math.floor((room - need) / 2)
			nw = need
		end
		ix, iy = nx - 8 - icon / 2, h / 2
	else
		ix, iy = TILE.center and w / 2 or 10 + icon / 2, h * 0.35
		nx, ny, nw, nh = TILE.center and 6 or 10, math.floor(h * 0.63), TILE.center and w - 12 or w - 16, size + 8
		align = TILE.center and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
	end
	local mid = not TILE.beside and TILE.center
	local grows = not (TILE.beside and TILE.center) -- the name follows the width of the tile (_gridFit)
	local holder = self:_featureIcon(tile, f, Theme.Text, mid and UDim2.new(0.5, 0, 0, math.floor(iy + 0.5)) or UDim2.fromOffset(math.floor(ix + 0.5), math.floor(iy + 0.5)))
	if k ~= 1 then create("UIScale", { Scale = k, Parent = holder }) end
	create("TextLabel", {
		Name = "Title", Position = UDim2.fromOffset(nx, ny), Size = grows and UDim2.new(1, nw - w, 0, nh) or UDim2.fromOffset(nw, nh), BackgroundTransparency = 1,
		Text = f.Name, TextColor3 = Theme.Text, Font = font, TextSize = size, TextXAlignment = align, TextWrapped = TILE.beside,
		TextTruncate = Enum.TextTruncate.AtEnd, Parent = tile,
	})
	if not TILE.beside and TILE.center then
		if dot then self:_quickDot(tile, f, UDim2.new(1, -16, 0, 16), UDim2.fromOffset(32, 32)) end
		if star then self:_starButton(tile, f.Id, UDim2.fromOffset(16, 16), UDim2.fromOffset(32, 32)) end
	else
		if dot then self:_quickDot(tile, f, UDim2.new(1, -15, 0, row), UDim2.fromOffset(24, 30)) end
		if star then self:_starButton(tile, f.Id, UDim2.new(1, dot and -39 or -15, 0, row), UDim2.fromOffset(24, 30)) end
	end
end

-- boxes of the features-only view: SetTiles({ Layout = "above" | "beside", Size = 0.7 - 1.5, Center = true | false }), only what changes
function RailUI:SetTiles(o)
	if o.Layout == "above" or o.Layout == "beside" then self.TileLayout = o.Layout end
	if type(o.Size) == "number" then self.TileSize = math.clamp(o.Size, 0.7, 1.5) end
	if type(o.Center) == "boolean" then self.TileCenter = o.Center end
	local beside, k = self.TileLayout == "beside", self.TileSize
	TILE.beside, TILE.k, TILE.center = beside, k, self.TileCenter
	TILE.w, TILE.h = math.floor((beside and math.max(172 * k, 150) or 124 * k) + 0.5), math.floor((beside and 46 or 86) * k + 0.5)
	local M = self.Main
	if not M or self._tilesQueued then return end
	self._tilesQueued = true
	task.delay(0.08, function() -- a slider that is being dragged: not on every step
		self._tilesQueued = false
		if self._destroyed then return end
		if self.TabView == 3 then self:_refreshMain() end
		self:_saveSoon()
	end)
end

local function gridFit(w) -- window width -> columns, tile width
	local cols = gridCols(w) -- proportional: a wider window shows more columns, the tiles keep their size
	return cols, math.max(math.floor((w - GRID_PAD - GRID_GAP * (cols - 1)) / cols), 40)
end

function RailUI:_gridFit() -- the tiles that are there, for a new width of the window
	local M = self.Main
	if self.TabView ~= 3 or self.MainTab == "monitors" then return end
	local cols, cw = gridFit(M.W)
	for _, section in ipairs(M.Grid:GetChildren()) do
		local grid = section.Name == "CatGrid" and section:FindFirstChildOfClass("UIGridLayout")
		if grid then
			local rows = math.ceil((#section:GetChildren() - 1) / cols)
			grid.CellSize = UDim2.fromOffset(cw, TILE.h)
			section.Size = UDim2.new(1, 0, 0, rows * TILE.h + math.max(rows - 1, 0) * GRID_GAP)
		end
	end
end

function RailUI:_refreshMainGrid()
	local M = self.Main
	if not M then return end
	local keepPos = holdScroll(M.Grid)
	local pend = self:_takeKeep("main.grid")
	local q = (M.Search.Text:lower():gsub("^%s+", ""):gsub("%s+$", ""))
	local was, now = M.GridFor, q ~= "" and "?" or ""
	if was == "" and now == "?" then self:_spotSave("grid", M.Grid) end
	M.GridFor = now
	for _, c in ipairs(M.Grid:GetChildren()) do
		if c:IsA("GuiObject") then c:Destroy() end
	end
	local gap = GRID_GAP
	local cols, cw = gridFit(M.W)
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
				Name = "CatGrid", LayoutOrder = order, Size = UDim2.new(1, 0, 0, rows * TILE.h + math.max(rows - 1, 0) * gap),
				BackgroundTransparency = 1, BorderSizePixel = 0, Parent = M.Grid,
			}, {
				create("UIGridLayout", {
					CellPadding = UDim2.fromOffset(gap, gap), CellSize = UDim2.fromOffset(cw, TILE.h), SortOrder = Enum.SortOrder.LayoutOrder,
				}),
			})
			section:SetAttribute("RailCols", cols)
			for i, f in ipairs(g.features) do
				local lit = f.Type == "toggle" and f.State
				local isOpen = self:_fwFor(f.Window or f.Id) ~= nil -- its window is open: bold name
				local tile = create("TextButton", {
					LayoutOrder = i, AutoButtonColor = false, Text = "", BackgroundColor3 = Theme.Item,
					BackgroundTransparency = Theme.ItemTransparency, BorderSizePixel = 0, Parent = section,
				}, { corner(16), stroke(lit and 0.5 or 0.93, 1, lit and Theme.Accent or Color3.new(1, 1, 1)) })
				self:_tileContent(tile, f, cw, isOpen and Enum.Font.GothamBlack or Theme.Font)
				interactive(tile, Theme.ItemTransparency, Theme.ItemHover, 0.96)
				self:_regAnchor("feat:" .. f.Id, tile)
				if not g.special then tile:SetAttribute("RailRow", f.Id) end
				tile.Activated:Connect(function()
					if f.Status then
						self:_openStatusWindow(f.Id)
						return
					end
					self:_touchRecent(f.Id)
					if f.Window then
						self:_openEntryWindow(f.Window)
						return
					end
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
	if pend then self:_applyKeep(M.Grid, pend) else self:_spotSearch("grid", M.Grid, was, now) end
end

function RailUI:_refreshMain()
	local M = self.Main
	if not M or not self._mainOpen then return end
	if self.MainTab == "monitors" then
		self:_monTabRefresh()
		return
	end
	if self.TabView == 3 then
		self:_refreshMainGrid()
		return
	end
	self:_refreshMainList()
	self:_statusApply()
	local f = self.Features[self._mainFeature]
	if f then
		self:_renderPage(M.Content, f, { title = true, width = M.ContentW, key = "main.content" })
	else
		for _, c in ipairs(M.Content:GetChildren()) do
			if c:IsA("GuiObject") then c:Destroy() end
		end
	end
end

--// status column (AddStatus) ---------------------------------------------------------------------------
function RailUI:_statusCovers(def, f)
	return (def._set ~= nil and def._set[f.Id] == true) or (def.Category ~= nil and def.Category == f.Category)
end

function RailUI:_statusFor(id)
	if not self.StatusOn or self.TabView == 3 or self.MainTab == "monitors" or not id then return nil end
	local f = self.Features[id]
	if not f then return nil end
	for _, def in ipairs(self._statusDefs) do
		if self:_statusCovers(def, f) then return def end
	end
	return nil
end

-- extra width the status column adds to the window right now (0 / folded strip / open column) + the open state
function RailUI:_statusExtra()
	local M = self.Main
	if not M or M.Narrow then return 0, false end
	if self.MainTab == "monitors" then -- its own width
		local maxW = self:_screen().X - 12
		return math.clamp(self.MonTabW or math.max(TAB_WANT, M.BaseW), math.min(MAIN_MIN, maxW), maxW) - M.BaseW, false
	end
	if self.TabView == 3 then return 0, false end
	local st = self:_statusFor(self._mainFeature)
	if not st then return 0, false end
	local sc = self:_screen()
	local full = STATUS_FOLD + STATUS_GAP + STATUS_W
	local room = sc.X - 12 - full - (M.DockNeed or 0)
	local fits = M.BaseW - SIDE_CUT <= room and MAIN_MIN - self:_viewCut() <= room -- wide enough for the narrowest page of this view, and asked for the icons-only view, so that both views do the same. with the column it may come closer to the screen edge (6 px)
	local open
	if M.StatusHold ~= nil then open = M.StatusHold -- the window is being pulled: the pull decides
	elseif self._statusMode == "open" then open = true
	elseif self._statusMode ~= nil then open = false -- "closed" = with the arrows, "pulled" = the window was pulled too narrow for it
	else open = fits end -- auto: open when the screen has room for it
	return open and full or STATUS_FOLD, open
end

-- width of the main window when no feature window is attached: the user's size + the status column (screen max)
function RailUI:_wideW()
	local M = self.Main
	local ext, open = self:_statusExtra()
	M.StatusExtra, M.StatusOpen = ext, open -- always together with the width
	return math.floor(math.min(M.BaseW - self:_viewCut() + ext, self:_screen().X - (ext > 0 and 12 or 24)))
end

-- the status column changed (other feature, fold / open, view): the window grows / shrinks to the side.
-- the left edge stays; it only moves left when the right edge would leave the screen. BaseW is never touched
function RailUI:_statusApply(animate)
	local M = self.Main
	if not M then return end
	local ext, open = self:_statusExtra()
	M.StatusExtra, M.StatusOpen = ext, open
	if not M.Narrow and not M.Resizing then
		local sc = self:_screen()
		local nw = math.max(self:_wideW() - (M.Squeeze or 0), 300) -- a docked monitor may have squeezed it (_mainAdapt)
		if math.abs(nw - M.W) >= 0.5 then
			local left = sc.X / 2 + M.Rest.X.Offset - M.W / 2
			left = math.clamp(left, 6, math.max(sc.X - 6 - nw, 6))
			M.W = nw
			M.Rest = UDim2.new(0.5, left + nw / 2 - sc.X / 2, 0.5, M.Rest.Y.Offset)
			if (animate or M.Frame.Visible) and self._mainOpen then
				self:_mainTween({ Size = UDim2.fromOffset(nw, M.H), Position = M.Rest }, 0.3)
			else
				M.Frame.Size = UDim2.fromOffset(nw, M.H)
				M.Frame.Position = M.Rest
			end
			self:_layoutMain()
			if animate then self:_refreshMain() end -- the page re-measures for its new width
			return
		end
	end
	self:_layoutMain()
	if animate then self:_refreshMain() end
end

-- a status is drawn into a "host": the column of the main window or a status window (features-only view)
-- H = { Scroll = frame with a list layout, W = usable width, Alive = function() end (on screen?), NoTitle }
function RailUI:_statusClear(H)
	for _, c in ipairs(H.Conns or {}) do c:Disconnect() end
	if H.Def and not H.Mon then self:_spotSave("status:" .. H.Def._tile.Id, H.Scroll) end
	H.Conns, H.Def, H.RowsFrame, H.Sig = {}, nil, nil, nil
	for _, c in ipairs(H.Scroll:GetChildren()) do
		if c:IsA("GuiObject") then c:Destroy() end
	end
end

function RailUI:_statusFill(H, def)
	self:_statusClear(H)
	H.Def = def
	if not def then return end
	local W = H.W
	if not H.NoTitle then
		local row = create("Frame", { Name = "StatusTitle", LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, Parent = H.Scroll })
		create("TextLabel", {
			Size = UDim2.new(1, -34, 1, 0), BackgroundTransparency = 1, Text = def.Title, TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = 17,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = row,
		})
	end
	H.Paint = nil
	if def.Preview and not H.NoPicture then
		local host, W = H.Scroll, H.PicW or W -- a low monitor: narrower, in the middle, so that all of it is seen
		local h = math.floor(W * 0.66)
		if W < H.W then host = create("Frame", { Name = "PreviewHost", LayoutOrder = 2, Size = UDim2.new(1, 0, 0, h), BackgroundTransparency = 1, Parent = H.Scroll }) end
		local box = create("Frame", {
			Name = "Preview", LayoutOrder = 2, Size = W < H.W and UDim2.fromOffset(W, h) or UDim2.new(1, 0, 0, h), BackgroundColor3 = Theme.Inset,
			AnchorPoint = Vector2.new(W < H.W and 0.5 or 0, 0), Position = UDim2.fromScale(W < H.W and 0.5 or 0, 0),
			BackgroundTransparency = math.clamp(Theme.InsetTransparency - 0.1, 0, 0.95), BorderSizePixel = 0, ClipsDescendants = true, Parent = host,
		}, { corner(14), stroke(0.88) })
		local sctx = { Rail = self, Theme = Theme, Width = W, Height = h }
		-- runs fn only while the status is really on screen
		function sctx.Connect(_, signal, fn)
			local c = signal:Connect(function(...)
				if H.Def ~= def or not H.Alive() then return end
				local ok, err = pcall(fn, ...)
				if not ok and not sctx._warned then
					sctx._warned = true
					warn("[RailUI] status preview: " .. tostring(err))
				end
			end)
			table.insert(H.Conns, c)
			return c
		end
		function sctx.Visible() return H.Def == def and H.Alive() end
		local ok, err = pcall(def.Preview, box, sctx)
		if not ok then warn("[RailUI] status preview: " .. tostring(err)) end
	end
	H.RowsFrame = create("Frame", {
		Name = "Rows", LayoutOrder = 4, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Parent = H.Scroll,
	}, { create("UIListLayout", { Padding = UDim.new(0, 1), SortOrder = Enum.SortOrder.LayoutOrder }) })
	if not H.Mon then self:_statusButton(def, H) end
	self:_statusRows(H, true)
	-- live values: 4x per second
	local last = 0
	table.insert(H.Conns, RunService.Heartbeat:Connect(function()
		if os.clock() - last < 0.25 then return end
		last = os.clock()
		if H.Alive() then self:_statusRows(H, false) end
	end))
	if not H.Mon then
		self:_hold(H.Scroll, 0)
		self:_spotBack("status:" .. def._tile.Id, H.Scroll)
	end
end

local function statusValueKey(v)
	if typeof(v) == "Color3" then return ("#%02x%02x%02x"):format(math.floor(v.R * 255 + 0.5), math.floor(v.G * 255 + 0.5), math.floor(v.B * 255 + 0.5)) end
	return tostring(v)
end

-- re-reads def.Rows(); redraws only when something changed
function RailUI:_statusRows(H, force)
	local def = H.Def
	if not def or not def.Rows or not H.RowsFrame then return end
	local ok, rows = pcall(def.Rows)
	if not ok then
		if not def._warned then def._warned = true warn("[RailUI] status rows: " .. tostring(rows)) end
		return
	end
	if type(rows) ~= "table" then return end
	local parts = {}
	for i, r in ipairs(rows) do
		if type(r) == "table" then
			parts[i] = r.Section and ("#" .. tostring(r.Section)) or (tostring(r[1]) .. "=" .. statusValueKey(r[2]) .. "/" .. statusValueKey(r[3]))
		end
	end
	local sig = table.concat(parts, "|")
	if not force and sig == H.Sig then return end
	H.Sig = sig
	local frame = H.RowsFrame
	for _, c in ipairs(frame:GetChildren()) do
		if c:IsA("GuiObject") then c:Destroy() end
	end
	local T = self:_t()
	for i, r in ipairs(rows) do
		if type(r) == "table" then
			if r.Section then
				local sec = create("Frame", { LayoutOrder = i, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Parent = frame })
				create("TextLabel", {
					Position = UDim2.fromOffset(2, 12), Size = UDim2.new(1, -4, 0, 14), BackgroundTransparency = 1, Text = RailUI.Upper(r.Section),
					TextColor3 = Theme.SubText, Font = Theme.FontBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, Parent = sec,
				})
				create("Frame", {
					Position = UDim2.new(0, 2, 1, -2), Size = UDim2.new(1, -4, 0, 1), BackgroundColor3 = Color3.new(1, 1, 1),
					BackgroundTransparency = 0.9, BorderSizePixel = 0, Parent = sec,
				})
			else
				local row = create("Frame", { LayoutOrder = i, Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Parent = frame })
				local v, swatch = r[2], r[3]
				if typeof(v) == "Color3" then swatch, v = v, nil end
				local valueText, valueColor = "", Theme.Text
				if type(v) == "boolean" then
					valueText, valueColor = v and T.on or T.off, v and Theme.Accent or Theme.SubText
					if valueText:match("^%a+$") then valueText = valueText:sub(1, 1) .. valueText:sub(2):lower() end -- ON -> On (ASCII only)
				elseif v ~= nil then
					valueText = tostring(v)
				end
				local vw = math.min(textWidth(valueText, 12, Theme.FontBold) + 2, 120)
				local sx = swatch and 18 or 0
				create("TextLabel", {
					Position = UDim2.fromOffset(2, 0), Size = UDim2.new(1, -(vw + sx + 10), 1, 0), BackgroundTransparency = 1, Text = tostring(r[1]),
					TextColor3 = Theme.Text, Font = Theme.Font, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
					TextTruncate = Enum.TextTruncate.AtEnd, Parent = row,
				})
				create("TextLabel", {
					AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -2, 0, 0), Size = UDim2.new(0, vw, 1, 0), BackgroundTransparency = 1,
					Text = valueText, TextColor3 = valueColor, Font = Theme.FontBold, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right,
					TextTruncate = Enum.TextTruncate.AtEnd, Parent = row,
				})
				if swatch then
					create("Frame", {
						AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -(vw + 6), 0.5, 0), Size = UDim2.fromOffset(12, 12),
						BackgroundColor3 = swatch, BorderSizePixel = 0, Parent = row,
					}, { corner(UDim.new(1, 0)), stroke(0.6) })
				end
			end
		end
	end
end

--[[
    rail:AddStatus({
        Category = "Combat",                 -- every feature of this sidebar category shows it
        -- Features = { "hub.Combat.Aimbot", featureHandle, ... },   -- or exactly these features
        Title = "Aimbot Status",
        Preview = function(box, ctx) end,     -- optional drawing; ctx:Connect(RunService.RenderStepped, fn) runs only while visible
        Rows = function() return { { "Team Check", true }, { "Aim Bone", "Head" }, { Section = "Teams" }, { "Red", true, Color3 } } end,
    })
    rail:RemoveStatus(def)  rail:SetStatusPanel(on)  rail:GetStatusPanel()
]]
function RailUI:AddStatus(def)
	assert(type(def) == "table" and (def.Category ~= nil or type(def.Features) == "table"), "[RailUI] AddStatus needs Category or Features")
	if type(def.Features) == "table" then
		def._set = {}
		for _, id in ipairs(def.Features) do
			local fid = tostring(type(id) == "table" and id.Id or id)
			def._first = def._first or fid
			def._set[fid] = true
		end
	end
	def.Title = def.Title or (tostring(def.Category or "") .. " Status")
	-- features-only view: tile + window of its own (attaches / detaches / collapses like every feature window)
	self._statusCount = (self._statusCount or 0) + 1
	local id = "status:" .. self._statusCount
	def._hosts = {} -- window body -> host
	def._tile = {
		Id = id, Name = def.Title, Category = tostring(def.Category or ""), Type = "page", State = false, Elements = {},
		Tags = { "status" }, Status = def, Icon = TabIcons.Status,
	}
	self:AddWindow({
		Id = id, Name = def.Title, Width = 272, MinHeight = 160, StatusWin = true,
		Build = function(body, w)
			local scroll = create("ScrollingFrame", {
				Position = UDim2.fromOffset(12, 8), Size = UDim2.new(1, -20, 1, -8), BackgroundTransparency = 1, BorderSizePixel = 0,
				ScrollBarThickness = 2, ScrollBarImageColor3 = Color3.new(1, 1, 1), ScrollBarImageTransparency = 0.6,
				CanvasSize = UDim2.new(), ZIndex = 2, Parent = body,
			}, {
				create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }),
				create("UIPadding", { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 8), PaddingRight = UDim.new(0, 4) }),
			})
			bindCanvas(scroll)
			fadeScroll(scroll)
			w.StatusHost = { Scroll = scroll, W = w.W - 24, NoTitle = true, Conns = {}, Alive = function()
				return not self._destroyed and not w.Closing and not w.Collapsed and self.Gui.Enabled
			end }
			self:_statusFill(w.StatusHost, def)
			def._hosts[body] = w.StatusHost
		end,
		Release = function(body) -- per body: the old window may still fade out while a new one is open
			local H = def._hosts[body]
			if H then
				for _, c in ipairs(H.Conns) do c:Disconnect() end
				def._hosts[body] = nil
			end
		end,
	})
	table.insert(self._statusDefs, def)
	if self.MonStatus[self:_statusMonId(def)] then self:_statusEntry(def) end -- you put it on the screen once: it is in the list
	if self.Main and self._mainOpen then self:_refreshMain() end
	return def
end

function RailUI:RemoveStatus(def)
	local i = table.find(self._statusDefs, def)
	if i then table.remove(self._statusDefs, i) end
	if def._tile then
		self:CloseWindow(def._tile.Id)
		self.CustomWindows[def._tile.Id] = nil
	end
	if self.Main then
		self:_layoutMain()
		if self._mainOpen then self:_refreshMain() end
	end
end

function RailUI:SetStatusPanel(on)
	self.StatusOn = on ~= false
	if not self.StatusOn then
		for _, def in ipairs(self._statusDefs) do self:CloseWindow(def._tile.Id) end
	end
	self:_save()
	if self.Main then
		self:_layoutMain()
		if self._mainOpen then self:_refreshMain() end
	end
end

-- tile click: open / close again; a window that was dragged away comes to the front instead
function RailUI:_openStatusWindow(id)
	local w = self:_fwFor(id)
	if w and not w.Attached then
		self:_fwFront(w)
		w.Scale.Scale = 1.04
		tweenEx(w.Scale, { Scale = 1 }, 0.3, Enum.EasingStyle.Back)
		return
	end
	self:OpenWindow(id)
end

function RailUI:GetStatusPanel()
	return self.StatusOn
end

-- open: fades + scales in while gliding out of the bar's side. close: the same backwards.
-- noWindow: do not open a feature window for `id` (features-only view)
function RailUI:OpenMain(id, noWindow)
	if self._destroyed then return end
	if not self.Main then self:_buildMain() end
	if id and self.Features[id] then
		self._mainFeature = id
		if not self._rebuilding then self:SetMainTab("features") end
	end
	if self.MainTab == "monitors" and not self:HasMonitors() then self.MainTab = "features" end
	if not self._mainFeature or not self.Features[self._mainFeature] then
		for _, fid in ipairs(self.FeatureOrder) do
			if not self.Features[fid].Internal and not self.Features[fid].Window then
				self._mainFeature = fid
				break
			end
		end
		if not self._mainFeature then self._mainFeature = self.FeatureOrder[1] end
	end
	local M = self.Main
	self._mainOpen = true
	self._mainToken += 1
	local auto = not self._rebuilding and self:_dockAuto() or nil -- a window that is already open moves beside the main window
	local autoPos = auto and auto.Frame.Position
	local back = not auto and not id and not noWindow and not self._rebuilding and self:_attBack(self._attLast) or nil -- it was open beside it
	self._attLast = nil
	self:_syncNarrow(true)
	if auto then -- slides over from where it was
		auto.Frame.Position = autoPos
		self:_placeAttached(0.34)
	end
	if not self._rebuilding then self:_snapRecent() end
	if not M.Frame.Visible then self:_statusApply() end -- status column width first (instant, before the open animation)
	self:_layoutMain()
	self:_applyBlur()
	self:_applyMainFaint()
	self:_applyRobloxUI()
	M.Frame.Visible = true
	if self._noIntro then
		self:_setBarHidden(true)
		M.Frame.GroupTransparency = 0
		M.Scale.Scale = 1
		M.Frame.Position = M.Rest
	elseif self.MorphOn then
		self:_morph(true)
	else -- the simple one: fades in a touch smaller while the bar slides away
		self:_morphEnd()
		self:_setBarHidden(true)
		local up = (self._pos.Y + 22 * self:_k()) < self:_screen().Y / 2
		M.Frame.GroupTransparency = 1
		M.Scale.Scale = 0.9
		M.Frame.Position = UDim2.new(M.Rest.X.Scale, M.Rest.X.Offset, M.Rest.Y.Scale, M.Rest.Y.Offset + (up and -26 or 26))
		tweenEx(M.Frame, { GroupTransparency = 0 }, 0.22)
		self:_mainTween({ Position = M.Rest }, 0.38)
		tweenEx(M.Scale, { Scale = 1 }, 0.42, Enum.EasingStyle.Back)
	end
	self:_refreshMain()
	self:_spotMain(false)
	if back then
		self:_placeAttached()
		back.Frame.Position = UDim2.fromOffset(back.Home.X - 18 * back.Side, back.Home.Y)
		task.delay(self._noIntro and 0 or 0.2, function() -- the main window is there first
			if back.Closing or self._destroyed then return end
			tweenEx(back.Frame, { GroupTransparency = 0 }, 0.22)
			tweenEx(back.Scale, { Scale = 1 }, 0.4, Enum.EasingStyle.Back)
			if back.Attached then self:_placeAttached(0.34) end
		end)
	end
	if id and not noWindow and self.TabView == 3 and self.Features[id] then self:OpenFeatureWindow(id) end
end

-- the window that was beside the main window when it was closed: beside it again, if it still belongs there
function RailUI:_attBack(last)
	if not last or self:_fwAttached() or self:_fwFor(last.id) then return nil end
	local custom = self.CustomWindows[last.id]
	if custom then
		if custom.StatusWin and not (self.TabView == 3 and self.MainTab ~= "monitors" and self.StatusOn) then return nil end
	elseif not self.Features[last.id] or not self:_besideOk() then
		return nil
	end
	self.Main.Narrow = nil -- the width is computed for this window
	return self:_newWindow(last.id, true, { collapsed = last.collapsed, userH = last.userH })
end

function RailUI:CloseMain()
	local M = self.Main
	if not M or not self._mainOpen then return end
	local box = self:_typingBox()
	if box and box:IsDescendantOf(M.Frame) then box:ReleaseFocus() end
	self:_spotMain(true)
	local last = self:_fwAttached()
	self._attLast = last and not (last.Auto and last.Custom) and { id = last.Id, collapsed = last.Collapsed, userH = last.UserH } or nil
	self._mainOpen = false
	self._mainToken += 1
	local token = self._mainToken
	local aw = self:_fwAttached()
	if aw and aw.Auto and aw.Custom then self:_centerAuto(aw, 0.34) end -- was open before the main window: stays open
	self:_closeAttachedWindows(true) -- keepNarrow: the window stays narrow while it fades out
	self:_applyBlur()
	self:_applyMainFaint()
	self:_applyRobloxUI()
	if self.MorphOn then
		self:_morph(false)
		return
	end
	self:_morphEnd()
	self:_setBarHidden(false)
	local up = (self._pos.Y + 22 * self:_k()) < self:_screen().Y / 2
	tweenEx(M.Frame, { GroupTransparency = 1 }, 0.2)
	if M.PosTween then M.PosTween:Cancel() end
	M.PosTween = tweenEx(M.Frame, { Position = UDim2.new(M.Rest.X.Scale, M.Rest.X.Offset, M.Rest.Y.Scale, M.Rest.Y.Offset + (up and -26 or 26)) },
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

-- opening: on = the bar turns into the main window, off = the window fades in. speed 0.25 - 2
function RailUI:SetMorph(on)
	self.MorphOn = on ~= false
	if not self.MorphOn then self:_morphEnd(true) end
	self:_saveSoon()
end
function RailUI:SetMorphSpeed(v)
	self.MorphSpeed = math.clamp(tonumber(v) or 1, 0.25, 2)
	self:_saveSoon()
end

-- hides the Roblox UI (core gui + top bar) while the MAIN window is open. feature windows do not count,
-- so detached windows never keep the Roblox UI hidden. restored on close / unload.
function RailUI:_applyRobloxUI()
	local menuOpen = false
	pcall(function() menuOpen = GuiService.MenuIsOpen end)
	local want = (not self._destroyed) and self.HideRobloxUI and self._mainOpen and not menuOpen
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
			local name = tostring(g.Name)
			if g == self.Gui or seen[g] or name:find("^RailUI_") or name:find("^RailHub_") or name:find("^Obsidian_") or name:find("^AC_Mobile") then return end -- the hub's own windows
			if g.Name == "RobloxGui" then return end -- holds the Roblox menu: disabled = the menu never shows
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
	self.HideRobloxUI, self._hideChoice = on, on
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
	if self.MainTab == "monitors" then
		return math.floor(math.max(math.min(M.NarrowMonW or self.MonTabW or math.max(TAB_WANT, M.BaseW), avail), math.min(GRID_MIN, M.BaseW)))
	end
	if self.TabView ~= 3 then -- list views (custom window attached): only shrink as far as needed
		return math.floor(math.max(math.min(M.BaseW - self:_viewCut(), avail), math.min(self:_sidebarWidth() + 220, M.BaseW)))
	end
	local want = M.NarrowW or math.max(gridWidth(math.max(gridCols(math.min(M.BaseW, sc.X - 24)) - 1, 1)), GRID_MIN)
	return math.floor(math.max(math.min(want, avail), math.min(GRID_MIN, M.BaseW)))
end

-- narrow <-> wide: the left edge stays where it is (clamped so main + window stay on screen)
function RailUI:_setNarrow(on, instant)
	local M = self.Main
	if not M or M.Narrow == on then return end
	M.Narrow = on
	M.Squeeze = 0 -- the width is computed fresh below (the monitor adapting starts over)
	local sc = self:_screen()
	local att = on and self:_fwAttached() or nil
	if att and att.Custom and att.W > sc.X - 22 - self:_mainMinW() then -- e.g. the view with names needs more room
		att.W = self:_customWidth(att.Id, true)
		att.Fit(false)
	end
	local old = M.W
	local new = on and self:_narrowWidth() or self:_wideW()
	local left = sc.X / 2 + M.Rest.X.Offset - old / 2
	local maxLeft = on and (sc.X - 6 - (new + 10 + self:_attW())) or (sc.X - 6 - new)
	left = math.clamp(left, 6, math.max(maxLeft, 6))
	M.W = new
	M.Rest = UDim2.new(0.5, left + new / 2 - sc.X / 2, 0.5, M.Rest.Y.Offset)
	local target = UDim2.fromOffset(new, M.H)
	local animate = not instant and M.Frame.Visible
	if animate then
		self:_mainTween({ Size = target, Position = M.Rest }, 0.34)
	else
		M.Frame.Size = target
		M.Frame.Position = M.Rest
	end
	self:_layoutMain()
	self:_refreshMain()
	self:_placeAttached(animate and 0.34 or nil)
end

-- the bar turns into the main window. every edge has its own way from the bar (0) to the window (1): the edge with the longest way leads, the one
-- opposite follows, the width is ahead of the height. each one starts quickly and lands softly (critically damped: it can never swing over) and
-- keeps its speed when it is turned around half way.
--   plate = the glass, ghost = a copy of the bar with all its buttons (grows with the width, its upper edge stays the upper edge),
--   main window = scaled to the width and cut to the height of the shape
local MORPH_W = { 38, 28, 25, 18.5 } -- how quick at 1x: first direction leading / following edge, second direction leading / following edge
local function ramp(x, a, b) -- soft 0 .. 1 between a and b
	local t = math.clamp((x - a) / (b - a), 0, 1)
	return t * t * (3 - 2 * t)
end

function RailUI:_morphEnd(closed)
	local M = self.Main
	local m = M and M.Morph
	if not m then return end
	M.Morph = nil
	m.conn:Disconnect()
	m.plate:Destroy()
	m.ghost:Destroy()
	self.Bar.Visible = true
	for _, c in ipairs(m.corners) do c[1].CornerRadius = c[2] end
	M.Frame.Size = UDim2.fromOffset(M.W, M.H)
	M.Frame.Position = M.Rest
	M.Scale.Scale = 1
	M.Frame.GroupTransparency = m.to
	if m.to == 0 and closed then
		M.Frame.Visible = false
		self:_syncNarrow(true)
	end
	if m.to == 1 then M.Frame.GroupTransparency = 0 end
end

function RailUI:_morph(open)
	local M, k = self.Main, self:_k()
	local m = M.Morph
	if m then -- turned around on the way
		m.to = open and 1 or 0
		m.plan()
		m.home = nil
		self:_setBarHidden(open, true)
		self.Bar.Visible = false
		return
	end
	if M.PosTween then
		M.PosTween:Cancel()
		M.PosTween = nil
	end
	self:_glideStop(M.Frame)
	local p0 = open and 0 or 1
	m = { p = p0, to = open and 1 or 0, corners = {}, fades = {}, e = {} }
	for i = 1, 4 do m.e[i] = { p = p0, v = 0, w = 30 } end -- left, right, top, bottom
	M.Morph = m
	if open then -- where the bar is right now, also in the middle of a movement
		local at = self.Bar.Position
		if at.Y.Offset > -44 * k and at.Y.Offset < self:_screen().Y then m.home = Vector2.new(at.X.Offset, at.Y.Offset) end
	end
	m.plate = create("Frame", { Name = "MorphGlass", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 5, Parent = self.Gui })
	glassLayer(m.plate, 22)
	m.ghost = create("CanvasGroup", {
		Name = "MorphBar", AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.fromOffset(self._barW, 44), BackgroundTransparency = 1, ZIndex = 5, Parent = self.Gui,
	})
	m.ghostScale = create("UIScale", { Scale = k, Parent = m.ghost })
	local copy = self.BarContent:Clone()
	if copy then
		for _, d in ipairs(copy:GetDescendants()) do -- the + is faint while the window is open: the copy shows it the way it looks in the bar
			for _, prop in ipairs({ "BackgroundTransparency", "Transparency", "TextTransparency" }) do
				local base = d:GetAttribute("RailBase_" .. prop)
				if base ~= nil then pcall(function() d[prop] = base end) end
			end
		end
		copy.Parent = m.ghost
	end
	for _, d in ipairs(m.plate:GetDescendants()) do
		if d:IsA("UICorner") then
			table.insert(m.corners, { d, d.CornerRadius, plate = true })
		elseif d:IsA("UIStroke") then
			table.insert(m.fades, { d, "Transparency", d.Transparency })
		elseif d:IsA("GuiObject") then
			table.insert(m.fades, { d, "BackgroundTransparency", d.BackgroundTransparency })
		end
	end
	for _, d in ipairs(M.Frame:GetChildren()) do
		if d.Name == "Glass" then
			for _, c in ipairs(d:GetDescendants()) do
				if c:IsA("UICorner") then table.insert(m.corners, { c, c.CornerRadius }) end
			end
		end
	end

	local e = m.e
	local function edges() -- from (the bar) and to (the window): left, right, top, bottom
		local bw, bh = self._barW * k, 44 * k
		local from, sc = m.home or self._pos, self:_screen()
		local wx, wy = sc.X * M.Rest.X.Scale + M.Rest.X.Offset, sc.Y * M.Rest.Y.Scale + M.Rest.Y.Offset
		return { from.X, from.X + bw, from.Y, from.Y + bh }, { wx - M.W / 2, wx + M.W / 2, wy - M.H / 2, wy + M.H / 2 }, sc
	end
	function m.plan() -- who leads
		local a, b = edges()
		local function lead(i, j) return math.abs(b[i] - a[i]) >= math.abs(b[j] - a[j]) end
		local wide = m.to == 1 and 0 or 2 -- opening: the width first. closing: the height first
		local tall = 2 - wide
		local l, t = lead(1, 2), lead(3, 4)
		e[1].w, e[2].w = MORPH_W[wide + (l and 1 or 2)], MORPH_W[wide + (l and 2 or 1)]
		e[3].w, e[4].w = MORPH_W[tall + (t and 1 or 2)], MORPH_W[tall + (t and 2 or 1)]
	end
	m.plan()
	local function paint()
		local a, b, sc = edges()
		local at = {}
		for i = 1, 4 do at[i] = a[i] + (b[i] - a[i]) * e[i].p end
		local w, h = math.max(at[2] - at[1], 40), math.max(at[4] - at[3], 20)
		local x, y = (at[1] + at[2]) / 2, (at[3] + at[4]) / 2
		local across, down = (e[1].p + e[2].p) / 2, (e[3].p + e[4].p) / 2
		local p = (across + down) / 2
		m.p = p
		local r = 22 * k + (24 - 22 * k) * p
		local s = w / M.W -- the window: as wide as the shape, cut off at its lower edge
		-- as a share of the screen: offsets are whole pixels, the edges would tremble while they land
		m.plate.Position, m.plate.Size = UDim2.fromScale(x / sc.X, y / sc.Y), UDim2.fromScale(w / sc.X, h / sc.Y)
		M.Frame.Position, M.Frame.Size, M.Scale.Scale = m.plate.Position, UDim2.new(0, M.W, math.min(h / s, M.H) / sc.Y, 0), s
		if h / s > M.H then M.Frame.Position = UDim2.fromScale(x / sc.X, (at[3] + M.H * s / 2) / sc.Y) end
		m.ghost.Position, m.ghostScale.Scale = UDim2.fromScale(x / sc.X, at[3] / sc.Y), w / self._barW
		for _, c in ipairs(m.corners) do c[1].CornerRadius = UDim.new(0, math.max(c.plate and r or r / s, 0)) end
		-- the buttons leave first, then the page comes, the glass of the bar goes last: there is always one closed surface
		m.ghost.GroupTransparency = ramp(across, 0.04, 0.42)
		M.Frame.GroupTransparency = 1 - ramp(down, 0.12, 0.62)
		local gone = ramp(down, 0.4, 0.85)
		if gone ~= m.gone then
			m.gone = gone
			for _, f in ipairs(m.fades) do f[1][f[2]] = 1 - (1 - f[3]) * (1 - gone) end
		end
	end
	self:_setBarHidden(open, true)
	self.Bar.Visible = false
	paint()
	m.conn = RunService.RenderStepped:Connect(function(dt)
		if self._destroyed then
			m.conn:Disconnect()
			return
		end
		-- never more than one normal frame at a time: a long frame (the page was just built, a hitch) makes it a touch later, it never jumps
		dt = math.min(dt, 1 / 60)
		local far = 0
		for i = 1, 4 do -- the exact way of a critically damped spring: just as smooth at every speed and frame rate
			local q = e[i]
			local w = q.w * self.MorphSpeed
			local d = q.p - m.to
			local c, ex = q.v + w * d, math.exp(-w * dt)
			q.p, q.v = m.to + (d + c * dt) * ex, (q.v - w * c * dt) * ex
			far = math.max(far, math.abs(q.p - m.to), math.abs(q.v) / w)
		end
		if far < 0.0025 then
			self:_morphEnd(true)
		else
			paint()
		end
	end)
end

-- feature pages as windows beside the main window: features-only view and monitors tab (the other views show the page themselves)
function RailUI:_besideOk()
	return self.TabView == 3 or self.MainTab == "monitors"
end
function RailUI:_syncNarrow(instant)
	local M = self.Main
	if not M then return end
	local aw = self:_fwAttached()
	local want = self._mainOpen and aw ~= nil and (aw.Custom ~= nil or self:_besideOk())
	self:_setNarrow(want, instant)
end

-- puts the attached window next to the main window (right side, left side if there is no room); dur = tween seconds
function RailUI:_fwBlock(w, least)
	w.BusyUntil = os.clock() + least
	if w.Busy then return end
	w.Busy = true
	local shield = create("TextButton", {
		Name = "Shield", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Active = true, ZIndex = 1000, Parent = w.Frame,
	})
	pcall(function() w.Frame.Interactable = false end)
	local t0 = os.clock()
	task.spawn(function()
		while w.Frame.Parent and not self._destroyed and os.clock() - t0 < 4 do
			task.wait()
			local e = self._glides and self._glides[w.Frame]
			local moving = e ~= nil and (math.abs(e.tx - e.x) > 1 or math.abs(e.ty - e.y) > 1)
			if not moving and os.clock() > w.BusyUntil then break end
		end
		w.Busy = false
		shield:Destroy()
		pcall(function() w.Frame.Interactable = true end)
	end)
end

function RailUI:_placeAttached(dur, slow)
	local aw = self:_fwAttached()
	local M = self.Main
	if not aw or not M then return end
	local before = aw.Side
	local sc = self:_screen()
	local left = sc.X / 2 + M.Rest.X.Offset - M.W / 2
	local top = sc.Y / 2 + M.Rest.Y.Offset - M.H / 2
	-- keeps its side as long as it fits (no flipping while the main window adapts to a monitor). EPS: offsets are whole pixels, half a pixel
	-- too much is no reason to change the side
	local EPS = 2
	if not M.Dragging and not M.Resizing then -- room for the pair, but not where the main window is: it moves aside
		local whole = M.W + 10 + aw.W
		if whole <= sc.X - 12 + EPS and left + whole > sc.X - 6 + EPS and left - aw.W - 10 < 6 - EPS then
			left = math.max(sc.X - 6 - whole, 6)
			M.Rest = UDim2.new(0.5, math.floor(left + M.W / 2 - sc.X / 2), 0.5, M.Rest.Y.Offset)
			if dur and dur > 0 then self:_mainTween({ Position = M.Rest }, dur) else M.Frame.Position = M.Rest end
		end
	end
	local xr, xl = left + M.W + 10, left - aw.W - 10
	local fitsR, fitsL = xr + aw.W <= sc.X - 6 + EPS, xl >= 6 - EPS
	local x
	if fitsL and (aw.Side == -1 or not fitsR) then
		x, aw.Side = xl, -1
	elseif fitsR or left + M.W / 2 <= sc.X / 2 then
		x, aw.Side = xr, 1
	else
		x, aw.Side = xl, -1
	end
	x = math.floor(math.clamp(x, 6 - EPS, math.max(sc.X - aw.W - 6 + EPS, 6)) + 0.5)
	if aw.Custom then
		local h = aw.Collapsed and FW_HEAD or aw.Height()
		top = math.clamp(top, 6, math.max(sc.Y - h - 6, 6))
	end
	if slow or dur and dur > 0 and before ~= aw.Side then self:_fwBlock(aw, dur or 0.3) end
	aw.Home = Vector2.new(x, top)
	local pos = UDim2.fromOffset(x, top)
	if aw.PosTween then
		aw.PosTween:Cancel()
		aw.PosTween = nil
	end
	if dur and dur > 0 then
		self:_glideStop(aw.Frame)
		aw.PosTween = tweenEx(aw.Frame, { Position = pos }, dur)
	elseif M.Dragging then
		self:_glideTo(aw.Frame, pos, slow, M.Frame)
	else
		aw.Frame.Position = pos
	end
end

-- click on a tile: open (attached) / swap the attached one / close it again / focus an already detached one
-- beside: from the monitors tab, in every view
function RailUI:OpenFeatureWindow(id, beside)
	if self._destroyed or not self.Features[id] then return end
	if self.TabView ~= 3 and not (beside and self._mainOpen and self.MainTab == "monitors") then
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

-- narrowest usable main window next to an attached window
function RailUI:_mainMinW()
	local base = self.Main and self.Main.BaseW or 560
	return math.min(self:_besideOk() and GRID_MIN or (self:_sidebarWidth() + 220), base)
end

-- width of a custom window: the wanted one as long as it fits. attached: 388 = comfortable main window in the list views;
-- when not even MinWidth fits next to that, both get as narrow as needed so they never overlap
function RailUI:_customWidth(id, attached)
	local custom = self.CustomWindows[id]
	local sw = self:_screen().X
	local minW = custom.MinWidth or 250
	local want = (custom.ResizeWidth and self.CustomW[id]) or custom.Width or 320
	local room = sw - 24
	if attached then
		room = sw - 28 - 388
		if room < minW then
			return math.floor(math.min(want, math.clamp(sw - 22 - self:_mainMinW(), math.min(200, minW), minW)))
		end
	end
	return math.floor(math.clamp(want, math.min(minW, room), room))
end

-- a window that was opened without the main window and never dragged (Auto) docks to it / goes back to the middle
function RailUI:_dockAuto()
	if self:_fwAttached() then return nil end
	for i = #self._fws, 1, -1 do
		local w = self._fws[i]
		if w.Auto and w.Custom and not w.Closing and w.Frame.Visible then
			w.Attached, w.Side = true, 1
			w.W = self:_customWidth(w.Id, true)
			w.Fit(false)
			self.Main.Narrow = nil -- the main window computes its width for this window
			return w
		end
	end
	return nil
end
function RailUI:_centerAuto(w, dur)
	w.Attached = false
	w.W = self:_customWidth(w.Id, false)
	w.Fit(false)
	local sc = self:_screen()
	local pos = UDim2.fromOffset(math.floor((sc.X - w.W) / 2), math.floor(math.max((sc.Y - w.Height()) / 2, 6)))
	if w.PosTween then
		w.PosTween:Cancel()
		w.PosTween = nil
	end
	if dur then w.PosTween = tweenEx(w.Frame, { Position = pos }, dur) else w.Frame.Position = pos end
end

-- rotation, other window size: fit the main window and every custom window again
function RailUI:_screenChanged()
	local sc = self:_screen()
	if self._lastScreen == sc then return end
	self._lastScreen = sc
	for _, w in ipairs(self._fws) do
		if w.Custom and not w.Closing then
			if w.Auto and not w.Attached then
				self:_centerAuto(w)
			else
				w.W = self:_customWidth(w.Id, w.Attached)
				if not w.Attached then
					local p = w.Frame.Position
					w.Frame.Position = UDim2.fromOffset(math.clamp(p.X.Offset, 0, math.max(sc.X - w.W, 0)), math.clamp(p.Y.Offset, 0, math.max(sc.Y - FW_HEAD, 0)))
				end
			end
		end
	end
	local M = self.Main
	if M then
		M.Narrow = nil
		self:_syncNarrow(true)
	end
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
		end
		M.Narrow = nil
	else -- like beside the main window: one untouched window at a time, dragged ones stay
		for _, x in ipairs(table.clone(self._fws)) do
			if x.Auto and x.Custom then self:_closeWindow(x) end
		end
	end
	local w = self:_newWindow(id, attach, { auto = not attach })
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
		W = self:_customWidth(id, attached)
	end
	local w = {
		Id = id, Attached = attached, Collapsed = opts.collapsed == true, Closing = false, Conns = {},
		Home = Vector2.new(0, 0), Side = 1, W = W, UserH = opts.userH, Custom = custom,
		Auto = opts.auto == true, -- opened without the main window and not dragged yet: docks when it opens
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
	-- what gets pinned: the feature of this window. a custom window has one if a menu entry opens it directly (AddFeature({ Window = id }))
	local pinId = id
	if custom then
		pinId = nil
		for _, fid in ipairs(self.FeatureOrder) do
			if self.Features[fid].Window == id then pinId = fid break end
		end
	end
	-- a long word (German, Russian) does not fit into the button: a pin icon says the same
	local pinIcon = math.max(textWidth(T.pin, 12, Theme.FontBold), textWidth(T.pinned, 12, Theme.FontBold)) > 48
	local pinW = pinIcon and 36 or 52
	w.PinId = pinId
	local pin = create("TextButton", {
		Name = "Pin", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -98, 0, FW_HEAD / 2), Size = UDim2.fromOffset(pinW, 24),
		AutoButtonColor = false, Text = pinIcon and "" or T.pin, TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = 12,
		BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 3,
		Parent = frame,
	}, { corner(UDim.new(1, 0)), stroke(0.86) })
	if pinIcon then
		local holder = iconHolder(pin)
		create("UIScale", { Scale = 0.8, Parent = holder })
		Icons.Pin(holder, Theme.Text)
	end
	interactive(pin, nil, nil, 0.94) -- press scale only: the fill depends on the pinned state, see Redraw
	pin.MouseEnter:Connect(function()
		tween(pin, { BackgroundTransparency = self:IsPinned(pinId) and 0.42 or 0.82 }, 0.12)
	end)
	pin.MouseLeave:Connect(function()
		tween(pin, { BackgroundTransparency = self:IsPinned(pinId) and 0.55 or 0.9 }, 0.12)
	end)
	w.Title.Size = UDim2.new(1, -(16 + 98 + (pinId and pinW + 4 or 0)), 0, FW_HEAD)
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
			w.Title.ZIndex, closeBtn.ZIndex, collapseBtn.ZIndex, lockBtn.ZIndex, pin.ZIndex = 4, 4, 4, 4, 4
			line.Visible = false
		end
		pin.Visible = pinId ~= nil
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

	-- width grip (custom windows with ResizeWidth): two bars on the side away from the main window
	local wgrip
	if custom and custom.ResizeWidth then
		wgrip = create("TextButton", {
			Name = "WidthGrip", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -1, 0, 100), Size = UDim2.fromOffset(16, 56),
			BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 6, Parent = frame,
		})
		Icons.ResizeBarV(iconHolder(wgrip), Theme.SubText)
		interactive(wgrip, 1, 1, 0.9)
	end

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
	-- entry without a page: name and star share the space the buttons leave free
	function w.FitTitle()
		if not w.Star then return end
		local free = w.W - 16 - 24 - 2 - pinW - 98
		local size, need = 16, nil
		repeat
			size -= 1
			need = math.ceil(textWidth(w.Title.Text, size, Theme.FontBold)) + 2
		until need <= free or size <= 12
		w.Title.TextSize = size
		w.Title.Size = UDim2.fromOffset(math.min(need, free), FW_HEAD)
		w.Star.Position = UDim2.fromOffset(16 + math.min(need, free) + 12, FW_HEAD / 2)
	end
	function w.Fit(animate)
		if w.Closing then return end
		w.FitTitle()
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
		if wgrip then
			local leftSide = w.Attached and w.Side == -1 -- attached left of main: the free edge is the left one
			wgrip.AnchorPoint = Vector2.new(leftSide and 0 or 1, 0.5)
			wgrip.Position = UDim2.new(leftSide and 0 or 1, leftSide and 1 or -1, 0, math.floor(FW_HEAD + (full - FW_HEAD) / 2))
		end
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
					if wgrip then wgrip.Visible = false end
				end
			end)
		else
			scroll.Visible = true
			line.Visible = not (custom and custom.FullBleed)
			grip.Visible = true
			if wgrip then wgrip.Visible = true end
		end
	end

	-- icons / pin state (also called when the global lock changes)
	function w.Redraw()
		if w.Closing then return end
		for _, c in ipairs(collapseHolder:GetChildren()) do c:Destroy() end
		if w.Collapsed then Icons.ChevronDown(collapseHolder, Theme.Text) else Icons.ChevronUp(collapseHolder, Theme.Text) end
		for _, c in ipairs(lockHolder:GetChildren()) do c:Destroy() end
		if self.WindowsLocked then Icons.Lock(lockHolder, Theme.Accent) else Icons.Grip(lockHolder, Theme.SubText) end
		if not pinId then return end
		if custom then -- the star of the entry (on a page it stands behind the name as well)
			if w.Star then w.Star:Destroy() end
			w.Star = self:_starButton(frame, pinId, UDim2.fromOffset(0, FW_HEAD / 2), UDim2.fromOffset(24, FW_HEAD - 4))
			w.Star.ZIndex = lockBtn.ZIndex
			w.FitTitle()
		end
		local pinned = self:IsPinned(pinId)
		if not pinIcon then pin.Text = pinned and T.pinned or T.pin end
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
	pin.Activated:Connect(function()
		if pinId then self:SetPinned(pinId, not self:IsPinned(pinId)) end
	end)

	-- drag by the header; the first real move detaches the window from the main window
	local drag
	header.InputBegan:Connect(function(input)
		if not isPress(input) or not self:_onTop(frame, input) then return end
		self:_fwFront(w)
		if self.WindowsLocked or drag or w.Closing or w.Busy then return end -- Busy: on its way to the other side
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
			w.Dragging = true
			w.Auto = false -- the user picked the spot
			if w.PosTween then
				w.PosTween:Cancel()
				w.PosTween = nil
			end
			if w.Attached then
				w.Attached = false
				w.UserH = w.UserH or w.Height() -- keeps its height when the main window changes
				drag.freed = true -- the main window gets wide again at the end: building its page now would make the movement stutter
			end
		end
		local sc = self:_screen()
		self:_glideTo(frame, UDim2.fromOffset(
			math.clamp(drag.ox + d.X, 0, math.max(sc.X - w.W, 0)),
			math.clamp(drag.oy + d.Y, 0, math.max(sc.Y - FW_HEAD, 0))))
	end))
	table.insert(w.Conns, UserInputService.InputEnded:Connect(function(input)
		if not drag then return end
		if input == drag.input or (input.UserInputType == Enum.UserInputType.MouseButton1
			and drag.input.UserInputType == Enum.UserInputType.MouseButton1) then
			local freed = drag.freed
			drag, w.Dragging = nil, nil
			if freed then
				self:_syncNarrow() -- this window is free now
				self:_refreshPages()
			end
		end
	end))

	-- height resize (not affected by the drag lock)
	local rs
	grip.InputBegan:Connect(function(input)
		if not isPress(input) or rs or w.Closing or w.Busy or not self:_onTop(frame, input) then return end
		self:_fwFront(w)
		rs = { input = input, start = Vector2.new(input.Position.X, input.Position.Y), h = frame.Size.Y.Offset }
		w.Dragging = true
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
			rs, w.Dragging = nil, nil
			self:_saveSoon()
		end
	end))

	-- width resize (custom windows with ResizeWidth). attached: grows only into the free room next to the main window
	if wgrip then
		local ws
		wgrip.InputBegan:Connect(function(input)
			if not isPress(input) or ws or w.Closing or w.Busy or not self:_onTop(frame, input) then return end
			self:_fwFront(w)
			ws = { input = input, x = input.Position.X, w = w.W, ox = frame.Position.X.Offset }
			w.Dragging = true
		end)
		table.insert(w.Conns, UserInputService.InputChanged:Connect(function(input)
			if not ws then return end
			if input ~= ws.input and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
			local sc = self:_screen()
			local M = self.Main
			local leftSide = w.Attached and w.Side == -1
			local dx = (input.Position.X - ws.x) * (leftSide and -1 or 1)
			local minW = custom.MinWidth or 250
			local maxW
			if w.Attached and M then
				local left = sc.X / 2 + M.Rest.X.Offset - M.W / 2
				maxW = leftSide and (left - 10 - 6) or (sc.X - 6 - (left + M.W + 10))
			else
				maxW = sc.X - 6 - frame.Position.X.Offset
			end
			local nw = math.floor(math.clamp(ws.w + dx, minW, math.max(maxW, minW)))
			if nw == w.W then return end
			w.W = nw
			w.Fit(false)
			if w.Attached then self:_placeAttached() end
		end))
		table.insert(w.Conns, UserInputService.InputEnded:Connect(function(input)
			if not ws then return end
			if input == ws.input or (input.UserInputType == Enum.UserInputType.MouseButton1
				and ws.input.UserInputType == Enum.UserInputType.MouseButton1) then
				ws, w.Dragging = nil, nil
				self.CustomW[w.Id] = w.W
				self:_saveSoon()
			end
		end))
	end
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
	self:_spotWindow(w)
	if not opts.keepNarrow and self._attLast and self._attLast.id == w.Id then self._attLast = nil end -- closed by you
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
	if not w.Closing then self:_spotWindow(w) end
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
				attached = w.Attached, collapsed = w.Collapsed, userH = w.UserH, auto = w.Auto,
			})
		end
	end
	return out
end

function RailUI:_fwRestore(list)
	for _, s in ipairs(list or {}) do
		local custom = self.CustomWindows[s.id] ~= nil
		local ok = (custom or self.Features[s.id]) and (not s.attached
			or (self._mainOpen and (custom or self:_besideOk()) and not self:_fwAttached()))
		if ok then
			self:_newWindow(s.id, s.attached, { x = s.x, y = s.y, collapsed = s.collapsed, userH = s.userH, auto = s.auto, instant = true })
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
		Name = T.animLabel, Min = 0, Max = 1, Step = 0.05, Reset = 0.45, Default = self.AnimTime, Suffix = " s",
		Callback = function(v)
			self.AnimTime = v
			self:_saveSoon()
		end,
	})
	win:AddToggle({
		Name = T.morph, Default = self.MorphOn,
		Callback = function(on) self:SetMorph(on == true) end,
	})
	win:AddSlider({
		Name = T.morphSpeed, Min = 0.25, Max = 2, Step = 0.05, Reset = 1, Default = self.MorphSpeed, Suffix = "x",
		Callback = function(v) self:SetMorphSpeed(v) end,
	})
	self._scaleEl = win:AddSlider({
		Name = T.barSize, Min = 0.7, Max = 1.4, Step = 0.05, Reset = 1, Default = self.BarScale, Suffix = "x",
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

	win:AddSection(T.viewFeatures)
	win:AddDropdown({
		Name = T.tileLayout, Options = { T.tileAbove, T.tileBeside }, Default = self.TileLayout == "beside" and T.tileBeside or T.tileAbove,
		Callback = function(label) self:SetTiles({ Layout = label == T.tileBeside and "beside" or "above" }) end,
	})
	win:AddSlider({
		Name = T.tileSize, Min = 0.7, Max = 1.5, Step = 0.05, Reset = 1, Default = self.TileSize, Suffix = "x",
		Callback = function(v) self:SetTiles({ Size = v }) end,
	})
	win:AddToggle({
		Name = T.tileCenter, Default = self.TileCenter,
		Callback = function(on) self:SetTiles({ Center = on == true }) end,
	})

	-- colors are baked into the frames, so the UI is rebuilt when a color / the glass transparency is released
	win:AddSection(T.secTheme)
	win:AddColorPicker({
		Name = T.accent, Reset = DEFAULT_THEME.Accent, Default = Theme.Accent,
		OnCommit = function(c) self:SetTheme({ accent = c }) end,
	})
	win:AddColorPicker({
		Name = T.glassTint, Default = Theme.Glass,
		OnCommit = function(c) self:SetTheme({ glass = c }) end,
	})
	win:AddSlider({
		Name = T.glassTransp, Min = 0, Max = 0.8, Step = 0.05, Reset = DEFAULT_THEME.GlassTransparency, Default = Theme.GlassTransparency,
		OnCommit = function(v) self:SetTheme({ glassTransparency = v }) end,
	})
	self._blurEl = win:AddSlider({
		Name = T.blur, Min = 0, Max = 24, Step = 1, Reset = BLUR_DEFAULT_SIZE, Default = self.BlurSize,
		Callback = function(v) self:SetBlur(v, true) end,
	})
	local blurLabels = {}
	for _, m in ipairs(BLUR_ORDER) do table.insert(blurLabels, BLUR_LABELS[m]) end
	self._blurModeEl = win:AddDropdown({
		Name = "Blur mode", Options = blurLabels, Default = BLUR_LABELS[self.BlurAuto and "auto" or self.BlurMode],
		Callback = function(label)
			for _, m in ipairs(BLUR_ORDER) do
				if BLUR_LABELS[m] == label then self:SetBlurMode(m) end
			end
		end,
	})
	self._blurInfoEl = win:AddParagraph("", "Auto picks the blur that fits your device.")
	self:_blurInfo()
	win:AddParagraph("Behind the UI", "Uses DepthOfField on glass parts: only PC clients render it, from graphics level 8. The alignment calibrates itself from the first mouse movement; Blur diagnose prints the details.")
	win:AddSlider({
		Name = "Blur inset", Min = 0, Max = 24, Step = 1, Reset = BLUR_DEFAULT_INSET, Default = self.BlurInset, Suffix = " px",
		Callback = function(v)
			self.BlurInset = v
			self:_saveSoon()
		end,
	})
	win:AddSlider({
		Name = "Blur inset over sky", Min = 0, Max = 40, Step = 1, Reset = BLUR_DEFAULT_INSET_FAR, Default = self.BlurInsetFar, Suffix = " px",
		Callback = function(v)
			self.BlurInsetFar = v
			self:_saveSoon()
		end,
	})
	win:AddSlider({
		Name = "Blur inset sides", Min = 0, Max = 32, Step = 1, Reset = BLUR_DEFAULT_INSET_X, Default = self.BlurInsetX, Suffix = " px",
		Callback = function(v)
			self.BlurInsetX = v
			self:_saveSoon()
		end,
	})
	win:AddToggle({
		Name = "No sun glare", Default = self.BlurSunGuard == true,
		Callback = function(on)
			self.BlurSunGuard = on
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
		Name = "Blur offset X", Min = -200, Max = 200, Step = 1, Reset = 0, Default = self.BlurOffX, Suffix = " px",
		Callback = function(v)
			self.BlurOffX = v
			self:_saveSoon()
		end,
	})
	win:AddSlider({
		Name = "Blur offset Y", Min = -200, Max = 200, Step = 1, Reset = 0, Default = self.BlurOffY, Suffix = " px",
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
	f:AddButton({ Name = T.tourShow, ButtonText = T.start, Callback = function() self:StartTour(true) end })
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
}
local TINT_PRESETS = {
	{ Name = "Midnight", Color = Color3.fromRGB(22, 26, 40) },
	{ Name = "Graphite", Color = Color3.fromRGB(32, 32, 36) },
	{ Name = "Ocean", Color = Color3.fromRGB(14, 34, 60) },
	{ Name = "Plum", Color = Color3.fromRGB(42, 22, 54) },
	{ Name = "Forest", Color = Color3.fromRGB(16, 42, 34) },
	{ Name = "Wine", Color = Color3.fromRGB(56, 20, 34) },
	{ Name = "Black", Color = Color3.fromRGB(8, 8, 10) },
	{ Name = "Oled Black", Color = Color3.fromRGB(0, 0, 0) },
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
		Name = T.accent, Options = ACCENT_PRESETS, Reset = DEFAULT_THEME.Accent, Default = Theme.Accent,
		Callback = function(c) self:SetTheme({ accent = c }) end,
	})
	look:AddColorPicker({
		Name = T.customAccent, Reset = DEFAULT_THEME.Accent, Default = Theme.Accent,
		OnCommit = function(c) self:SetTheme({ accent = c }) end,
	})
	look:AddSwatches({
		Name = T.glassTint, Options = TINT_PRESETS, Default = Theme.Glass,
		Callback = function(c) self:SetTheme({ glass = c }) end,
	})
	look:AddSlider({
		Name = T.glassTransp, Min = 0, Max = 0.8, Step = 0.05, Reset = DEFAULT_THEME.GlassTransparency, Default = Theme.GlassTransparency,
		OnCommit = function(v) self:SetTheme({ glassTransparency = v }) end,
	})
	steps[2] = { kind = "page", title = T.setupLook, subtitle = T.setupLookSub, feat = look }

	local fx = newFeat(3)
	fx:AddToggle({
		Name = T.glassButtons, Default = self.GlassButtons,
		Callback = function(on) self:SetGlassButtons(on) end,
	})
	fx:AddSlider({
		Name = T.blur, Min = 0, Max = 24, Step = 1, Reset = BLUR_DEFAULT_SIZE, Default = self.BlurSize,
		Callback = function(v) self:SetBlur(v) end,
	})
	fx:AddSlider({
		Name = T.animLabel, Min = 0, Max = 1, Step = 0.05, Reset = 0.45, Default = self.AnimTime, Suffix = " s",
		Callback = function(v) self:SetAnimTime(v) end,
	})
	steps[3] = { kind = "page", title = T.setupFx, subtitle = T.setupFxSub, feat = fx }

	local lay = newFeat(4)
	lay:AddSlider({
		Name = T.barSize, Min = 0.7, Max = 1.4, Step = 0.05, Reset = 1, Default = self.BarScale, Suffix = "x",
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
	if self._tour then self:CloseTour(true) end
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
	self:_bleed(S.Overlay, true)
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
		Glyph.put(h, "check-large", Theme.Text, function(p, col)
			stick(p, 12, 4, 11, 24, 45, col)
			stick(p, 24, 4, 24, 20, -45, col)
		end, true, true)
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
		Short = def.Short, Parent = def.Parent, Window = def.Window, LookupKey = def.LookupKey,
		Sort = tonumber(def.Sort) or (def.Internal == true and 2e9 or 1e9),
	}, Feature)
	if not old then
		-- sorted by Sort (same number / none = order of adding): sidebar, tiles, search and popups all follow this list
		local at = #self.FeatureOrder + 1
		while at > 1 and (self.Features[self.FeatureOrder[at - 1]].Sort or 1e9) > f.Sort do at -= 1 end
		table.insert(self.FeatureOrder, at, f.Id)
	end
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
	elseif f.Window then
		self:_openEntryWindow(f.Window)
	else
		self:_open("tab", id)
	end
end

--// favorites, last used, renamed ids ---------------------------------------------------------------------
function RailUI:IsFavorite(id)
	return table.find(self.Favorites, id) ~= nil
end

function RailUI:SetFavorite(id, on)
	local i = table.find(self.Favorites, id)
	if on and not i then
		table.insert(self.Favorites, id)
	elseif not on and i then
		table.remove(self.Favorites, i)
	else
		return
	end
	self:_save()
	self:_refreshPages()
end

-- remembers what the user opened / switched. the "last used" group is fixed while the main window is open (nothing
-- moves away under the finger) and follows the next time it opens
function RailUI:_touchRecent(id)
	local i = table.find(self.Recent, id)
	if i == 1 then return end
	if i then table.remove(self.Recent, i) end
	table.insert(self.Recent, 1, id)
	while #self.Recent > 12 do table.remove(self.Recent) end
	self:_saveSoon()
end

function RailUI:_snapRecent()
	self._recentShown = {}
	for _, id in ipairs(self.Recent) do
		local f = self.Features[id]
		if f and not f.Internal and not self:IsFavorite(id) and #self._recentShown < 4 then table.insert(self._recentShown, id) end
	end
end

-- the host renamed / moved a feature: pins, favorites and last used of the old id go to the new one
function RailUI:MigrateId(old, new)
	if old == new then return end
	local changed = false
	for _, list in ipairs({ self.Pinned, self.Favorites, self.Recent }) do
		local i = table.find(list, old)
		if i then
			changed = true
			if table.find(list, new) then table.remove(list, i) else list[i] = new end
		end
	end
	if changed then self:_saveSoon() end
end

-- entry that is a window of its own: open / close; a window that was dragged away comes to the front
function RailUI:_openEntryWindow(id)
	if not self.CustomWindows[id] then return end
	self:_openStatusWindow(id)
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
	local active = (self._mainOpen or self._setup ~= nil or os.clock() < (self._blurPreviewUntil or 0)) and self.Gui ~= nil and self.Gui.Enabled -- hidden UI: no blur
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
local BLUR_STEPS = 9 -- slices per rounded corner (0.30.2: 5 -> 9, the steps left small sharp wedges in the corners)
local BLUR_PART_T = 0.98
-- 0.30.2 sun guard: DepthOfField blurs in HDR, the sun disc is many times brighter than white, so blurring it spreads
-- that light into a big white glare behind the panel. a panel the sun (not hidden by the world) sits behind, or close
-- to, is left out of the blur for that moment: there the sun is sharp like without blur
local function sunOnScreen(self, cam)
	local okL, Lighting = pcall(game.GetService, game, "Lighting")
	if not okL then return nil end
	local okD, dir = pcall(function() return Lighting:GetSunDirection() end)
	if not okD or typeof(dir) ~= "Vector3" or dir.Y < -0.05 then return nil end -- below the horizon
	local origin = cam.CFrame.Position
	local v, on = cam:WorldToViewportPoint(origin + dir * 5000)
	if not on or v.Z <= 0 then return nil end
	local now = os.clock()
	if not self._sunAt or now - self._sunAt > 0.12 then -- ray towards the sun, ~8x per second is plenty
		self._sunAt = now
		local params = self._sunParams
		if not params then
			params = RaycastParams.new()
			params.FilterType = Enum.RaycastFilterType.Exclude
			self._sunParams = params
		end
		local lp = Players.LocalPlayer
		params.FilterDescendantsInstances = { cam, lp and lp.Character }
		local okR, hit = pcall(function() return workspace:Raycast(origin, dir * 5000, params) end)
		self._sunHidden = okR and hit ~= nil
	end
	if self._sunHidden then return nil end
	return Vector2.new(v.X, v.Y)
end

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
	p.Transparency = BLUR_PART_T
	p.Reflectance = 0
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
			local seen, radius = self:_monSeen(m)
			table.insert(out, { frame = seen, alpha = m.Grouped and 1 - m.Fade.GroupTransparency or 1, radius = radius * (m.Frame.AbsoluteSize.X / math.max(m.W, 1)) })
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
		part.Transparency = self.BlurDebug and 0.55 or BLUR_PART_T
		part.Color = self.BlurDebug and Color3.fromRGB(255, 40, 40) or Color3.new(0, 0, 0)
		part.Size = Vector3.new(math.max(math.abs(d:Dot(right)), 0.001), math.max(math.abs(d:Dot(up)), 0.001), 0.001)
		part.CFrame = CFrame.fromMatrix((a + b) / 2, right, up)
	end
end

-- every frame (bound right after the camera): keeps the glass parts on top of the UI rectangles.
-- BlurInset shrinks every rectangle on all sides: DepthOfField bleeds past the edge of the parts, so parts that
-- are exactly as big as the UI blur a ring around it. BlurOffX / BlurOffY only shift the whole thing.
-- every 3 s: graphics level -> "Auto" blur (fps is only for the diagnose report)
function RailUI:_gfxStep()
	local frame = time()
	if frame == self._gfxTick then return end -- called twice per frame (both blur bindings)
	self._gfxTick = frame
	local now = os.clock()
	if not self._gfxFrom then self._gfxFrom, self._gfxFrames = now, 0 end
	self._gfxFrames += 1
	local dt = now - self._gfxFrom
	if dt < 3 then return end
	local fps = self._gfxFrames / dt
	self._gfxFrom, self._gfxFrames, self.Fps = now, 0, fps
	local lvl = graphicsLevel()
	if lvl and lvl > 0 then
		self._gfxHigh = lvl >= 8
	else
		self._gfxHigh = true -- Automatic: the real level is not readable
	end
	if not self.BlurAuto then return end
	local mode = autoBlurMode(self._gfxHigh, self.HideKeyRows)
	if mode ~= self.BlurMode then
		self.BlurMode = mode
		if mode ~= "region" then self:_blurClear() end
		self:_applyBlur()
		if self._popup == "pos" then self:_refreshPos() end
	end
	self:_blurInfo()
end

-- one line below "Blur mode": which blur is used right now and why
function RailUI:_blurInfo()
	if not self._blurInfoEl then return end
	local able, text = not self.HideKeyRows and rendersDof(), nil
	if not self.BlurAuto then
		text = (self.BlurMode == "region" and not able) and "This device does not render the blur behind the UI. Pick Auto or Full screen."
			or "Your own choice. Auto picks the blur that fits your device."
	elseif self.BlurMode == "region" then
		text = "Auto uses: Behind the UI."
	else
		text = "Auto uses: Full screen. " .. (able and "The blur behind the UI needs graphics level 8 or higher." or "This device does not render the blur behind the UI.")
	end
	self._blurInfoEl:SetText(text) -- changes nothing when the text is the same
end

-- which sides of a panel have far background (sky / scenery past the in-focus range) right next to them.
-- 3 rays a few px outside every side, refreshed ~6x per second per panel; returns { l, r, t, b } booleans
local BLUR_FOCUS_END = 3000 -- studs: nothing hit up to here = open sky
function RailUI:_blurFarSides(rec, pos, size, cam)
	local now = os.clock()
	if rec.far and rec.farAt and now - rec.farAt < 0.16 then return rec.far end
	rec.farAt = now
	local params = self._farParams
	if not params then
		params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		self._farParams = params
	end
	local lp = Players.LocalPlayer
	params.FilterDescendantsInstances = { cam, lp and lp.Character }
	local function far(x, y)
		local ray = cam:ViewportPointToRay(x, y)
		local ok, hit = pcall(function() return workspace:Raycast(ray.Origin, ray.Direction * BLUR_FOCUS_END, params) end)
		return ok and hit == nil
	end
	local o = 8 -- px outside the edge
	local x0, y0, x1, y1 = pos.X, pos.Y, pos.X + size.X, pos.Y + size.Y
	local function side(ax, ay, bx, by)
		for _, k in ipairs({ 0.1, 0.5, 0.9 }) do
			if far(ax + (bx - ax) * k, ay + (by - ay) * k) then return true end
		end
		return false
	end
	rec.far = {
		l = side(x0 - o, y0, x0 - o, y1), r = side(x1 + o, y0, x1 + o, y1),
		t = side(x0, y0 - o, x1, y0 - o), b = side(x0, y1 + o, x1, y1 + o),
	}
	return rec.far
end

function RailUI:_blurStep()
	if self._destroyed then return end
	self:_gfxStep()
	local b = self._blur
	if b and b.Parent ~= workspace.CurrentCamera and workspace.CurrentCamera then
		-- the camera got replaced while the full screen blur is on: it moves along (or starts again if it went with the old camera)
		if not pcall(function() b.Parent = workspace.CurrentCamera end) then self._blur = nil self:_applyBlur() end
	end
	if self.BlurMode ~= "region" or self.BlurSize <= 0 or not self.Gui or not self.Gui.Enabled then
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
	local insX = ins + math.floor((self.BlurInsetX or BLUR_DEFAULT_INSET_X) * base + 0.5) -- sides bleed more (0.30.2)
	local sunPt = self.BlurSunGuard == true and sunOnScreen(self, cam) or nil
	local sunM = 30 + 70 * base -- px around a panel in which the sun still glares into it
	local farEx = math.floor((self.BlurInsetFar or BLUR_DEFAULT_INSET_FAR) * base + 0.5)
	local off = Vector2.new(self.BlurOffX + insX, self.BlurOffY + ins) + self:_viewportShift(cam)
	for _, t in ipairs(self:_blurTargets()) do
		local f = t.frame
		local pos = f.AbsolutePosition + off
		local size = f.AbsoluteSize - Vector2.new(insX * 2, ins * 2)
		local radius = math.max(t.radius - ins, 0)
		local nearSun = sunPt ~= nil and sunPt.X > pos.X - sunM and sunPt.X < pos.X + size.X + sunM and sunPt.Y > pos.Y - sunM and sunPt.Y < pos.Y + size.Y + sunM
		if not nearSun and t.alpha > 0.03 and size.X > 2 and size.Y > 2 and pos.Y + size.Y > 0 and pos.Y < vp.Y and pos.X + size.X > 0 and pos.X < vp.X then
			used[f] = true
			maxA = math.max(maxA, t.alpha)
			local rec = self._blurRecs[f]
			if not rec then
				rec = { parts = {}, key = "" }
				self._blurRecs[f] = rec
			end
			if farEx > 0 then
				local fs = self:_blurFarSides(rec, pos, size, cam)
				local l, r, tp, bt = fs.l and farEx or 0, fs.r and farEx or 0, fs.t and farEx or 0, fs.b and farEx or 0
				if l + r + tp + bt > 0 and size.X - l - r > 2 and size.Y - tp - bt > 2 then
					pos = pos + Vector2.new(l, tp)
					size = size - Vector2.new(l + r, tp + bt)
				end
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
	add("mode:", self.BlurMode, "| size:", self.BlurSize, "| align:", self.BlurAlign, "| inset:", self.BlurInset, "| inset sides:", self.BlurInsetX, "| inset over sky:", self.BlurInsetFar,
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
	add("graphics quality level:", lvl or "?", "(DepthOfField needs 8+, 0 = Automatic) | device renders it:", not self.HideKeyRows and rendersDof(), "| auto:", self.BlurAuto, "| high:", self._gfxHigh, "| fps:", math.floor(self.Fps or 0))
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
	self.BlurAuto = mode == "auto"
	self.BlurMode = self.BlurAuto and autoBlurMode(self._gfxHigh, self.HideKeyRows) or mode
	self._blurTouched = true -- the user chose a mode: it overrides the automatic default from now on
	if self.BlurMode ~= "region" then self:_blurClear() end
	self:_applyBlur() -- screen mode: BlurEffect while the main UI is open; the other modes remove it
	if self._blurModeEl and self._blurModeEl.Value ~= BLUR_LABELS[mode] then
		self._blurModeEl:Set(BLUR_LABELS[mode], true)
	end
	self:_blurInfo()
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
	if noRebuild or self._rebuildWait then return end
	self._rebuildWait = true
	task.delay(0.1, function() -- a typed value: you may be in the next field already (0.4 s: or on the way there) or on a slider. the colors come when you are done
		local function busy()
			if self:_typingBox() then self._typedAt = os.clock() end
			return os.clock() - (self._typedAt or -1) < 0.4 or self._sliderActive and os.clock() - (self._sliderSince or 0) < 15
		end
		while not self._destroyed and busy() do task.wait(0.1) end
		self._rebuildWait = false
		self:_rebuild()
	end)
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
	if self._mainOpen then self:_spotMain(true) end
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
	if M and (not mainOpen or M.Morph or M.Scale.Scale ~= 1 or next(self._holds)) then keep["main.content"], keep["main.list"], keep["main.grid"] = nil, nil, nil end
	self._keepScroll = keep
	table.clear(self._holds)
	local tour = self._tour
	if tour then self:_tourDrop() end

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
	if self.Main and self.Main.StatusHost then
		for _, c in ipairs(self.Main.StatusHost.Conns) do c:Disconnect() end
	end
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
	if tour then self:_tourAgain(tour) end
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
	local tour = self._tour
	if tour then
		self:_tourDrop()
		self:_tourAgain(tour)
	end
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
local MON_HEAD, MON_MIN_W, MON_MIN_H = 40, 180, 120 -- smallest size (AddMonitor({ MinSize = ... }) may go below it)
local MON_PAD = 8 -- distance between the glass frame and the content (left / right / bottom)
local MON_SIDES = { "Auto", "Above", "Below", "Left", "Right" } -- "Position at bar"
local MON_FLIP = MON_HEAD + 6 - MON_PAD -- header at the bottom: the frame moves down by this, the content stays
local MON_MAGNET = 30 -- released this close to a screen edge: the content goes flush to it

local MON_NEXT = 4 -- gap between two monitors
local MON_KEEP = 90 -- a monitor at the bar only moves on for a place that is this much closer (px)
local MON_MENU = { "Auto", "Stay", "Hide" } -- while the main window is open
local MON_NEAR = 12 -- released this close to a neighbour: edge to edge / in line with it
local MON_HOT = 2.5 -- seconds the small buttons stay after a touch
local MON_FITS = { 1, 0.85, 0.7, 0.62, 0.55, 0.47, 0.4 } -- no room: the steps down, see _monShrunk

local function monUDim(m, p) return UDim2.fromOffset(p.X, p.Y + (m.Flip and MON_FLIP or 0)) end
-- what a monitor that belongs to p takes up: its frame. in full screen and once it was in the grid only the content
local function monSpace(m, p, flip)
	if m.Full or m.Tile then return { x = p.X + MON_PAD, y = p.Y + MON_HEAD + 6, w = m.W - 2 * MON_PAD, h = m.H - MON_HEAD - 6 - MON_PAD } end
	return { x = p.X, y = p.Y + (flip and MON_FLIP or 0), w = m.W, h = m.H }
end
local function monPos(m)
	local p = m.Frame.Position
	return Vector2.new(p.X.Offset, p.Y.Offset - (m.Flip and MON_FLIP or 0))
end
local MON_OPPOSITE = { Above = "Below", Below = "Above", Left = "Right", Right = "Left" }
local MON_GAP, MON_EDGE = 10, 6
local MON_GAP_MAX = 24 -- the widest gap of the grid (SetMonitorGap)
local MON_IN, MON_IN_H = 32, 84 -- the header inside the window: its height, and how high the content has to be so that it stays there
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
	if self.Img then self.Img.ScaleType = MON_FIT_SCALE[fit] end
	if self.FitEl and self.FitEl.Value ~= fit then self.FitEl:Set(fit, true) end
	self.Rail:_monStore(self)
	self.Rail:_saveSoon()
end

function Monitor:SetSize(w, h, key) -- key: which of its three sizes that is, nil = your own one
	self.WantW = math.max(tonumber(w) or self.WantW, self.MinW)
	self.WantH = math.max(tonumber(h) or self.WantH, self.MinH)
	self.SizeKey = key or "own"
	if not key then self.OwnW, self.OwnH = self.WantW, self.WantH end
	if self.Rail.MonGrid then
		self.Rail:_tileResize(self)
	else
		self.Rail._packSig = nil -- the same size again while it is smaller for lack of room: find a place again, too
		self.W, self.H = self.WantW, self.WantH -- at the bar it may get smaller for a while when there is no room for it
		self.Rail:_monSized(self)
	end
	self.Rail:_monStore(self)
	self.Rail:_saveSoon()
end

function Monitor:SetMode(mode)
	if not MODE_KEYS[mode] or self.Mode == mode then return end
	local rail = self.Rail
	self.Mode = mode
	if mode == "lock" and rail.MonGrid and not rail.MonLayout and self.Spot and self.Frame and not self.Closing then rail:_tileKeep({ [self] = true }) end -- exactly here, as big as it is right now
	rail:_monRefreshHandle(self)
	if self.ModeEl then self.ModeEl:Set(rail:_t()[MODE_KEYS[mode]], true) end
	if isSnap(mode) and rail:_monFree(self) and self.Frame and self.Cur then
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

-- lock to bar: always beside / above / below the bar, cannot be dragged away until switched off. in the grid it only goes there once
function Monitor:SetBarLock(on)
	on = on == true
	if (self.BarLock == true) == on then return end
	local rail = self.Rail
	if rail.MonGrid then return rail:_tileTo(self, rail:_monLockTarget(self)) end
	if on then rail:_tileSet(self, false) end
	self.BarLock, self.LockSide = on, nil
	self.Docked, self.BarDocked = false, false
	if on and rail.MonLayout then self.Out = true end -- its own place instead of the arrangement
	if not on and self.Cur then rail:_monSetFrac(self, self.Cur) end -- stays where it is
	if self.LockEl then self.LockEl:Set(on, true) end
	rail:_monRefreshHandle(self)
	rail:_monStore(self)
	rail:_saveSoon()
end

-- side of the bar; picking one also switches the lock on
function Monitor:SetBarSide(side)
	if not table.find(MON_SIDES, side) or (self.BarSide == side and self.BarLock) then return end
	self.BarSide, self.LockSide = side, nil
	if self.SideEl and self.SideEl.Value ~= side then self.SideEl:Set(side, true) end
	if self.BarLock then
		self.Rail:_monStore(self)
		self.Rail:_saveSoon()
	else
		self:SetBarLock(true)
	end
end

-- to the bar / back to the toggle that controls it
function Monitor:DockBar()
	if self.Rail.MonGrid then return self.Rail:_tileTo(self, self.Rail:_monBarTarget(self)) end
	self:SetBarLock(false)
	self.Rail:_tileSet(self, false)
	if self.Rail.MonLayout then self.Out = true end
	self.Docked, self.BarDocked, self.Placed = false, true, nil -- follows the bar until it is dragged away
	self.Rail:_monStore(self)
	self.Rail:_saveSoon()
end

function Monitor:Dock()
	if self.Rail.MonGrid then return self.Rail:_tileTo(self, self.Rail:_monDockTarget(self)) end
	self:SetBarLock(false)
	self.Rail:_tileSet(self, false)
	if self.Rail.MonLayout then self.Out = true end
	self.Docked, self.BarDocked, self.Placed = true, false, nil
	self.Rail:_monStore(self)
	self.Rail:_saveSoon()
end

-- while the main window is open: "Auto" (beside it if there is room, else what hangs on the bar goes away with the bar), "Stay" (always there) or "Hide"
function Monitor:SetMenuMode(mode)
	if not table.find(MON_MENU, mode) then return end
	self.MenuMode = mode
	if self.MenuEl and self.MenuEl.Value ~= mode then self.MenuEl:Set(mode, true) end
	self.Rail:_monStore(self)
	self.Rail:_saveSoon()
end

-- "S" | "M" | "L" = one of its three sizes, "own" = the one you pulled it to
function Monitor:SetSizeKey(key)
	if key == "own" then
		self:SetSize(self.OwnW or self.Def.Size and self.Def.Size.X, self.OwnH or self.Def.Size and self.Def.Size.Y)
	elseif key == "S" or key == "M" or key == "L" then
		if self.SizeKey == "own" then self.OwnW, self.OwnH = self.WantW, self.WantH end
		local s = self.Rail:_monSizeOf(self, key)
		self:SetSize(s.X, s.Y, key)
	end
end

-- only the content: no header, no frame. tap it: the round button that leads back appears for a moment (pull that button = move the monitor)
function Monitor:SetContentOnly(on)
	self.WantFull = on == true
	if self.Full == self.WantFull then self.HeldAt = os.clock() end -- its header is gone already for lack of room
	self.Rail:_monSetFull(self, on == true)
	self.Rail:_monFSIcon(self)
	self.Rail:_monStore(self)
	self.Rail:_saveSoon()
end
function Monitor:IsTouched() return self.Hot == true end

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

-- the bar where it belongs, not where it is on its way there: what hangs on it moves together with it. also while it is hidden
function RailUI:_barRest()
	local k = self:_k()
	return { x = self._pos.X, y = self._pos.Y, w = self._barW * k, h = 44 * k, isBar = true }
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
	local barRect = (self.Bar and not self._barHidden) and self:_barRest() or nil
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

-- along the bar: same edge as the bar's half of the screen, else centered
local function monAlign(pos, len, own, screen)
	local c = pos + len / 2
	if math.abs(c - screen / 2) < screen * 0.08 then return c - own / 2 end
	return c < screen / 2 and pos or (pos + len - own)
end

-- "Lock to bar": on the chosen side of the bar, or (Auto / side does not fit) where the most space is left.
-- the content box is what touches the bar (header and frame may overlap it). nil while there is no bar
function RailUI:_monLockTarget(m)
	if not self.Bar then return nil end
	local sc, bar = self:_screen(), self:_barRest()
	local il, it = MON_PAD, MON_HEAD + 6 -- frame around the content
	local head = (m.Full or m.Tile) and 0 or it
	local w, h = m.W - 2 * MON_PAD, m.H - it - MON_PAD
	local slack = {
		Above = bar.y - MON_GAP - MON_EDGE - head - h,
		Below = sc.Y - MON_EDGE - (bar.y + bar.h + MON_GAP) - h,
		Left = bar.x - MON_GAP - MON_EDGE - w,
		Right = sc.X - MON_EDGE - (bar.x + bar.w + MON_GAP) - w,
	}
	local best = "Below"
	for _, k in ipairs({ "Above", "Right", "Left" }) do
		if slack[k] > slack[best] then best = k end
	end
	local side = m.BarSide
	if side == "Auto" then
		local last = m.LockSide -- keeps its side unless another one has clearly more room (no flicker)
		side = (last and slack[last] >= 0 and slack[best] - slack[last] < 60) and last or best
	elseif slack[side] < 0 then
		local other = MON_OPPOSITE[side]
		side = slack[other] >= 0 and other or best
	end
	m.LockSide = side
	local x, y
	if side == "Above" or side == "Below" then
		x = monAlign(bar.x, bar.w, w, sc.X)
		y = side == "Below" and (bar.y + bar.h + MON_GAP) or (bar.y - MON_GAP - h)
	else
		x = side == "Right" and (bar.x + bar.w + MON_GAP) or (bar.x - MON_GAP - w)
		y = monAlign(bar.y, bar.h, h, sc.Y)
	end
	x = math.clamp(x, MON_EDGE, math.max(sc.X - w - MON_EDGE, MON_EDGE))
	y = math.clamp(y, MON_EDGE + head, math.max(sc.Y - h - MON_EDGE, MON_EDGE + head)) -- header stays reachable
	m.LastDock = Vector2.new(x - il, y - it)
	return m.LastDock
end

--// position helpers (free placement is stored as a fraction of the free travel range, like the bar) -------------
-- under / over the bar, on the bar's side. nil while there is no bar on screen
function RailUI:_monBarTarget(m)
	if not self.Bar then return nil end
	local sc, bar = self:_screen(), self:_barRest()
	local it = MON_HEAD + 6
	local w, h = m.W - 2 * MON_PAD, m.H - it - MON_PAD
	local left = (bar.x + bar.w / 2) < sc.X / 2
	local x = math.clamp(left and bar.x or (bar.x + bar.w - w), MON_EDGE, math.max(sc.X - w - MON_EDGE, MON_EDGE))
	local top = MON_EDGE + ((m.Full or m.Tile) and 0 or it)
	local y = math.clamp(monClearBar(x, bar.y, w, h, bar, sc.Y), top, math.max(sc.Y - h - MON_EDGE, top))
	m.LastDock = Vector2.new(x - MON_PAD, y - it)
	return m.LastDock
end

-- something of Roblox that is gone, or somewhere else, for a moment only (you respawn, a menu opens): it counts where it was until it has stayed like
-- that. hold: do not even look, it is hidden on purpose right now
function RailUI:_monStill(key, r, hold)
	local sc = self:_screen()
	local at = sc.X * 10000 + sc.Y
	self._still = self._still or {}
	local s = self._still[key]
	local function same(a, b)
		if not a or not b then return a == b end
		return math.abs(a.x - b.x) + math.abs(a.y - b.y) + math.abs(a.w - b.w) + math.abs(a.h - b.h) < 1
	end
	if not s or s.at ~= at then
		s = { at = at, r = r }
		self._still[key] = s
	elseif hold or same(s.r, r) then
		s.since = nil
	elseif not s.since or not same(s.new, r) then
		s.new, s.since = r, os.clock()
	elseif os.clock() - s.since > 0.6 then
		s.r, s.since = r, nil
	end
	return s.r and { x = s.r.x, y = s.r.y, w = s.r.w, h = s.r.h } or nil
end

-- what a monitor keeps clear of: the Roblox top bar buttons (left and right of TopbarInset) and the Rail bar. always: also a hidden bar
function RailUI:_monObstacles(noBar, always)
	local out = {}
	local sc = self:_screen()
	local origin = monGuiOrigin(self.Gui)
	local left, right
	pcall(function()
		local inset = GuiService:GetGuiInset()
		local free = GuiService.TopbarInset
		local ox, oy = origin.X + inset.X, origin.Y + inset.Y -- gui position in screen pixels
		local bottom = math.max(free.Max.Y, inset.Y) - oy
		if bottom <= 0 or free.Width <= 0 then return end
		local l, r = free.Min.X - ox, free.Max.X - ox
		if l > 0 then left = { x = 0, y = 0, w = l, h = bottom } end
		if r < sc.X then right = { x = r, y = 0, w = sc.X - r, h = bottom } end
	end)
	local hold = self._rbx ~= nil -- we have hidden the top bar ourselves: it comes back
	left, right = self:_monStill("left", left, hold), self:_monStill("right", right, hold)
	if left then table.insert(out, left) end
	if right then table.insert(out, right) end
	if self.Bar and (always or not self._barHidden) and not noBar then table.insert(out, self:_barRest()) end
	return out
end

-- nearest position to p where the content box overlaps nothing (header / frame may); lines up with the bar's edges when close
function RailUI:_monAvoid(m, p, noBar, always)
	local obs = self:_monObstacles(noBar, always)
	if #obs == 0 then return p end
	local x0, x1, y0, y1 = self:_monRange(m)
	-- from here on in content coordinates
	local inset = Vector2.new(MON_PAD, MON_HEAD + 6)
	local w, h = m.W - 2 * MON_PAD, m.H - inset.Y - MON_PAD
	x0, x1, y0, y1 = x0 + inset.X, x1 + inset.X, y0 + inset.Y, y1 + inset.Y
	local frameP = p
	p = p + inset
	local xs, ys = { p.X }, { p.Y }
	local px = p.X
	for _, o in ipairs(obs) do
		table.insert(xs, o.x - MON_GAP - w)
		table.insert(xs, o.x + o.w + MON_GAP)
		table.insert(ys, o.y - MON_GAP - h)
		table.insert(ys, o.y + o.h + MON_GAP)
		if o.isBar then
			for _, edge in ipairs({ o.x, o.x + o.w - w }) do
				if math.abs(p.X - edge) <= 14 then px = math.clamp(edge, x0, x1) end
			end
		end
	end
	table.insert(xs, px)
	local function free(x, y)
		for _, o in ipairs(obs) do
			local g = MON_GAP - 1
			if x < o.x + o.w + g and x + w > o.x - g and y < o.y + o.h + g and y + h > o.y - g then return false end
		end
		return true
	end
	if free(px, p.Y) then return Vector2.new(px, p.Y) - inset end
	local best, dist = p, math.huge
	for _, x in ipairs(xs) do
		for _, y in ipairs(ys) do
			if x >= x0 and x <= x1 and y >= y0 and y <= y1 and free(x, y) then
				local d = (Vector2.new(x, y) - p).Magnitude
				if d < dist then best, dist = Vector2.new(x, y), d end
			end
		end
	end
	if dist == math.huge then return frameP end
	return best - inset
end

-- more things a monitor keeps clear of (buttons of the hub in other guis). a destroyed one is forgotten by itself
function RailUI:AddObstacle(obj)
	self._solid = self._solid or setmetatable({}, { __mode = "k" })
	self._solid[obj] = true
end

-- buttons nothing should lie on: the ones of Roblox in the top bar and what the hub registered with AddObstacle
function RailUI:_monButtons()
	local out = self:_monObstacles(true)
	local origin = monGuiOrigin(self.Gui)
	for obj in pairs(self._solid or {}) do
		if not obj.Parent then
			self._solid[obj] = nil
		else
			local gui = obj:FindFirstAncestorOfClass("ScreenGui")
			if obj.Visible and gui and gui.Enabled then
				local r, k = monRect(obj, origin), obj:FindFirstChildOfClass("UIScale")
				if k and k.Scale > 0.5 and k.Scale < 1 then -- a finger is on it, for a moment it is a touch smaller: nobody has to move because of that
					local w, h, a = r.w / k.Scale, r.h / k.Scale, obj.AnchorPoint
					r.x, r.y, r.w, r.h = r.x - (w - r.w) * a.X, r.y - (h - r.h) * a.Y, w, h
				end
				table.insert(out, r)
			end
		end
	end
	return out
end

-- the jump button of the phone controls (looked up again every few seconds until it is there)
function RailUI:_monJump()
	local b = self._jumpBtn
	if not b or not b.Parent then
		b, self._jumpBtn = nil, nil
		if os.clock() - (self._jumpAt or -9) > 3 then
			self._jumpAt = os.clock()
			pcall(function()
				local touch = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"):FindFirstChild("TouchGui")
				b = touch and touch:FindFirstChild("JumpButton", true)
				self._jumpBtn = b
			end)
		end
	end
	local ok, r = pcall(function()
		return b and b.Visible and b.AbsoluteSize.X > 10 and b:FindFirstAncestorOfClass("ScreenGui").Enabled and monRect(b, monGuiOrigin(self.Gui)) or nil
	end)
	r = ok and r or nil
	return self:_monStill("jump", r, r == nil) -- gone: it always comes back to the same place
end

-- the open windows: they come and go with the menu
function RailUI:_monWindows()
	local out = {}
	local M, sc = self.Main, self:_screen()
	if self._mainOpen and M and M.Rest then
		table.insert(out, { x = sc.X * M.Rest.X.Scale + M.Rest.X.Offset - M.W / 2, y = sc.Y * M.Rest.Y.Scale + M.Rest.Y.Offset - M.H / 2, w = M.W, h = M.H })
	end
	for _, w in ipairs(self._fws) do
		if not w.Closing and w.Frame.Visible then
			if w.Attached and w.Home then
				table.insert(out, { x = w.Home.X, y = w.Home.Y, w = w.W, h = w.Frame.Size.Y.Offset })
			elseif not w.Attached then
				table.insert(out, monRect(w.Frame, monGuiOrigin(self.Gui)))
			end
		end
	end
	return out
end

-- what counts like the edge of the screen for a free monitor
-- all: every other monitor counts (the one in your hand gives way to all of them)
function RailUI:_monSolid(m, all)
	local fixed = self:_monButtons()
	if self.Bar then table.insert(fixed, self:_barRest()) end -- also while the menu is open: it comes back
	local before = true -- of two free monitors the one that was moved last gives way
	for _, o in ipairs(self._mons) do
		if o == m then
			before = false
		elseif o.Frame and o.Base and not o.NoRoom and not o.Closing and not o.Drag then
			local a, b = o.DropAt or 0, m.DropAt or 0
			if all or not self:_monFree(o) or a < b or a == b and before then
				local r = monSpace(o, o.Base, o.BaseFlip)
				r.mon = true
				table.insert(fixed, r)
			end
		end
	end
	return fixed
end

-- true while nothing is dragged and everything has come to rest: a monitor never runs away from something that is just passing by
function RailUI:_monCalm(m, fixed)
	local sum = m.WantW * 3.1 + m.WantH * 5.3
	for j, o in ipairs(fixed) do sum += (o.x * 1.7 + o.y * 2.9 + o.w * 4.3 + o.h * 7.1) * (j + 0.37) end
	local now = os.clock()
	if m.Around == nil or math.abs(sum - m.Around) > 0.5 then m.Around, m.AroundAt = sum, now end
	local M = self.Main
	if self._drag or M and (M.Dragging or M.Resizing or M.Morph) then return false end
	for _, w in ipairs(self._fws) do if w.Busy or w.Dragging then return false end end
	for _, o in ipairs(self._mons) do if o ~= m and (o.Drag or o.Resize) then return false end end
	return now - m.AroundAt > 0.12
end

-- the nearest place where nothing lies on the content. the header may touch something: it turns to the other side (_monWantFlip)
function RailUI:_monYield(m, p, obs, strict) -- strict: nil instead of a place where the frame lies on something
	local x0, x1, y0, y1 = self:_monRange(m)
	local ix, iy = MON_PAD, MON_HEAD + 6
	local w, h = m.W - 2 * MON_PAD, m.H - iy - MON_PAD
	x0, x1, y0, y1 = x0 + ix, x1 + ix, y0 + iy, y1 + iy
	local px, py = p.X + ix, p.Y + iy
	local sc = self:_screen()
	local function clear(x, y, bw, bh, mons) -- mons: only other monitors. between two of them the whole frames count
		for _, o in ipairs(obs) do
			if (not mons or o.mon) and x < o.x + o.w - 0.5 and x + bw > o.x + 0.5 and y < o.y + o.h - 0.5 and y + bh > o.y + 0.5 then return false end
		end
		return true
	end
	local function free(x, y, loose) -- the content and the header on one of its two sides
		if not clear(x, y, w, h) then return false end
		if loose or m.Full or m.Tile then return true end
		local top, low = y - iy, y + h
		return top >= -0.5 and clear(x - ix, top, m.W, MON_HEAD) and clear(x - ix, top, m.W, m.H, true)
			or low + MON_HEAD <= sc.Y + 0.5 and clear(x - ix, low, m.W, MON_HEAD) and clear(x - ix, y - MON_PAD, m.W, m.H, true)
	end
	if free(px, py) then return p end
	local xs, ys = { px }, { py }
	for _, y in ipairs({ iy, sc.Y - h - MON_HEAD }) do if y >= y0 and y <= y1 then table.insert(ys, y) end end
	for _, o in ipairs(obs) do
		for _, x in ipairs({ o.x - MON_GAP - w, o.x + o.w + MON_GAP, o.x - MON_GAP - w - ix, o.x + o.w + MON_GAP + ix }) do if x >= x0 and x <= x1 then table.insert(xs, x) end end
		for _, y in ipairs({ o.y - MON_GAP - h, o.y + o.h + MON_GAP, o.y - MON_GAP - h - MON_HEAD, o.y + o.h + MON_GAP + iy }) do if y >= y0 and y <= y1 then table.insert(ys, y) end end
	end
	for _, loose in ipairs(strict and { false } or { false, true }) do -- second try: at least nothing on the content
		if loose and clear(px, py, w, h) then return p end
		local best, dist = nil, math.huge
		for _, x in ipairs(xs) do
			for _, y in ipairs(ys) do
				local d = (x - px) ^ 2 + (y - py) ^ 2
				if d < dist and free(x, y, loose) then best, dist = Vector2.new(x - ix, y - iy), d end
			end
		end
		if best then return best end
	end
	return nil -- no room anywhere
end

-- a free place near at(): no room = smaller, as long as that is so. nil = nowhere. sets m.W, m.H
function RailUI:_monRoom(m, at, obs)
	local sc = self:_screen()
	local only = m.Full or m.Tile
	local mw, mh = sc.X + (only and 2 * MON_PAD or 0), sc.Y + (only and MON_HEAD + 6 + MON_PAD or 0) -- never bigger than the screen
	for _, k in ipairs(MON_FITS) do
		local w, h = self:_monShrunk(m, Vector2.new(m.WantW, m.WantH), k)
		m.W, m.H = math.max(math.min(w, mw), m.MinW), math.max(math.min(h, mh), m.MinH)
		local home = at()
		local p = self:_monYield(m, home, obs, true)
		if p then return p, home end
	end
	return nil
end

-- the bar without what makes it wide for a moment only (search, "+", the name of a shortcut). nil = it is like that right now
function RailUI:_barSlim()
	local extra = 0
	for _, o in ipairs({ self.PlusBtn, self.SearchFrame }) do if o.Visible then extra += math.max(o.Size.X.Offset - 32, 0) end end
	for _, chip in pairs(self._chips) do extra += math.max(chip.btn.Size.X.Offset - 32, 0) end
	if extra < 1 then return nil end
	local w, was, k = self:_contentWidth() - extra, self._barW, self:_k()
	self._barW = w
	local p = self:_posFromFrac()
	self._barW = was
	return { x = p.X, y = p.Y, w = w * k, h = 44 * k, isBar = true }
end

-- where a free monitor belongs and on which side its header is. something moves right now: where it is
function RailUI:_monSettle(m)
	local fixed = self:_monSolid(m)
	if not self:_monCalm(m, fixed) then return m.Base, m.BaseFlip end
	local home = self:_monFreePos(m)
	if m.Base and m.SettleKey == m.Around + home.X * 11.3 + home.Y * 13.7 + (m.Full and not m.Tile and 0.5 or 0) then return m.Base, m.BaseFlip end
	-- its place is where the slim bar leaves room. while the bar is wide it only steps aside and comes back
	local slim, rest = self:_barSlim(), fixed
	if slim then
		rest = {}
		for i, o in ipairs(fixed) do rest[i] = o.isBar and slim or o end
	end
	local w, h, p = m.W, m.H, nil
	p, home = self:_monRoom(m, function() return self:_monFreePos(m) end, rest)
	if not p then -- no place of its own: all free ones together make room for it (_monPack)
		m.W, m.H = w, h
		self._crowd = self:_monCrowd()
		m.SettleKey = nil
		return m.Base or self:_monFreePos(m), m.BaseFlip
	end
	if m.W ~= w or m.H ~= h then self:_monSized(m, not self._noIntro and m.Base and 0.3 or nil) end
	if p ~= home then -- something stays there: this is its new place, it does not jump back later
		self:_monSetFrac(m, p)
		self:_monStore(m)
		self:_saveSoon()
		home = self:_monFreePos(m)
	end
	m.SettleKey = m.Around + home.X * 11.3 + home.Y * 13.7 + (m.Full and not m.Tile and 0.5 or 0)
	if m.Again ~= m.SettleKey and (m.W ~= m.WantW or m.H ~= m.WantH) then -- smaller: from its new place it may fit completely, once more
		m.Again = m.SettleKey
		m.SettleKey = nil
	end
	if slim then p = self:_monYield(m, p, fixed, true) or p end
	return p, self:_monHead(m, p, fixed)
end

-- the header of a free monitor: where it lies on nothing. room on both sides: where it is less in the way. true = below the content
function RailUI:_monHead(m, p, obs)
	if m.Tile then return m.Low == true end -- see _tileHeads
	if m.Full then return m.Flip == true end
	local sc = self:_screen()
	local function clear(y, h, mons)
		for _, o in ipairs(obs) do
			if (not mons or o.mon) and p.X < o.x + o.w - 0.5 and p.X + m.W > o.x + 0.5 and y < o.y + o.h - 0.5 and y + h > o.y + 0.5 then return false end
		end
		return true
	end
	local low = p.Y + m.H - MON_PAD
	local up = p.Y >= -0.5 and clear(p.Y, MON_HEAD) and clear(p.Y, m.H, true)
	local down = low + MON_HEAD <= sc.Y + 0.5 and clear(low, MON_HEAD) and clear(p.Y + MON_FLIP, m.H, true)
	if up ~= down then return down end
	return self:_monWantFlip(m, p)
end

function RailUI:_monRange(m)
	local s = self:_screen()
	-- the outer frame stops at the screen edge, so the content always keeps MON_PAD (at the top the header flips below)
	local y0 = -MON_FLIP
	return 0, math.max(s.X - m.W, 0), y0, math.max(s.Y - m.H, y0)
end

function RailUI:_monFreePos(m)
	local x0, x1, y0, y1 = self:_monRange(m)
	return Vector2.new(math.floor(x0 + (x1 - x0) * m.Frac.x + 0.5), math.floor(y0 + (y1 - y0) * m.Frac.y + 0.5)) -- whole pixels: nothing on each other, sharp text
end

function RailUI:_monSetFrac(m, p)
	local x0, x1, y0, y1 = self:_monRange(m)
	m.Frac = {
		x = x1 > x0 and math.clamp((p.X - x0) / (x1 - x0), 0, 1) or 0.5,
		y = y1 > y0 and math.clamp((p.Y - y0) / (y1 - y0), 0, 1) or 0.5,
	}
end

-- header above or below the content (the content does not move inside the screen)
function RailUI:_monLayout(m)
	local U = m.UI
	if not U or not m.Frame then return end
	local f = m.Flip == true
	local y = f and 1 or 0 -- header relative to the bottom / top of the frame
	local inside = m.HeadIn == true and not m.Full -- a strip on the upper edge of the content
	local fix = inside and m.HeadFix == true -- it stays there, the content begins below it. otherwise it lies on the content for a moment
	local own = inside and self.MonInside
	local HEAD, side = own and MON_IN or MON_HEAD, own and 4 or 0
	local over = m.HeadOver == true and not m.Full and not inside -- on its neighbours for a moment: as dense as that strip, their texts do not shine through
	local top, pad, cut = inside and MON_HEAD + 6 or f and -MON_HEAD or 0, (inside or over) and MON_PAD or 0, over and 3 or 0
	U.Header.Position, U.Header.Size = UDim2.new(0, pad, y, top + (f and 0 or cut)), UDim2.new(1, -2 * pad, 0, HEAD - cut)
	U.Header.BackgroundColor3, U.Header.BackgroundTransparency, U.Header.ZIndex = Theme.Glass, (inside and not fix or over) and 0.15 or 1, inside and not fix and 3 or 2
	local edge = U.Body:FindFirstChildOfClass("UIStroke")
	if edge then edge.Enabled = not m.Full and not inside end -- there the glass has its own rim
	U.Handle.Position = UDim2.new(0, 8 + side, y, top + (HEAD - 36) / 2)
	local ix = U.Icon and 25 or 0
	U.Title.Position = UDim2.new(0, 38 + ix + side, y, top)
	if U.Icon then U.Icon.Position = UDim2.new(0, 48 + side, y, top + HEAD / 2) end
	U.Close.Position = UDim2.new(1, -8 - side, y, top + HEAD / 2)
	U.Line.Position = UDim2.new(0, 12 + side, y, f and (-MON_HEAD - 1) or top + HEAD)
	U.Line.Size = UDim2.new(1, -2 * (12 + side), 0, 1)
	local bodyY = f and MON_PAD or (MON_HEAD + 6)
	U.Body.Position, U.Body.Size = UDim2.fromOffset(MON_PAD, bodyY + (fix and HEAD + 1 or 0)), UDim2.new(1, -2 * MON_PAD, 1, -(MON_HEAD + 6 + MON_PAD) - (fix and HEAD + 1 or 0))
	U.FS.Position = m.Full and UDim2.new(1, -11, 0, bodyY + 3) or UDim2.new(1, -38 - side, y, top + (HEAD - 28) / 2)
	U.Title.Size = UDim2.new(1, -(38 + ix + 74 + 2 * side), 0, HEAD)
	if U.Icon then U.Title.TextTransparency = textWidth(m.Name, 14, Theme.FontBold) <= m.W - 38 - ix - 74 - 2 * side and 0 or 1 end
	U.Grip.Position = UDim2.new(1, -6, 1, f and (-6 - MON_FLIP) or -6)
	local G = U.Glass
	if not G then return end
	-- the glass: the whole frame, only the content (it keeps tint, transparency and rim), or in the grid close around both: two neighbours do not touch
	local at, size, round = UDim2.new(), UDim2.fromScale(1, 1), 22
	if m.Full or inside then
		at, size, round = UDim2.fromOffset(MON_PAD, bodyY), UDim2.new(1, -2 * MON_PAD, 1, -(MON_HEAD + 6 + MON_PAD)), 14
	elseif m.Tile then
		local d = MON_PAD - math.min(3, math.floor(self.MonGap / 2)) -- two neighbours do not touch
		at, size, round = UDim2.fromOffset(d, f and d or 0), UDim2.new(1, -2 * d, 1, -d), 17
	end
	G.Position, G.Size = at, size
	if m.Round ~= round then
		m.Round = round
		for _, c in ipairs(G:GetDescendants()) do if c:IsA("UICorner") then c.CornerRadius = UDim.new(0, round) end end
	end
end
function RailUI:_monSeen(m) -- what is really there of it, and how round that is
	if m.HeadIn and m.HeadFix and not m.Full and m.UI.Glass then return m.UI.Glass, 14 elseif m.Full or m.HeadIn then return m.Body, 14 elseif m.Tile and m.UI.Glass then return m.UI.Glass, 17 end
	return m.Frame, 22
end

-- true when the header overlaps less below the content (screen edge, bar, Roblox buttons, monitors)
function RailUI:_monIn(m) -- belongs to the arrangement of all monitors
	return self.MonLayout ~= nil and not m.Out and not self.MonGrid
end
function RailUI:_monFree(m) -- docked to nothing: it only moves when you move it
	return not (m.Docked or m.BarDocked or m.BarLock or self:_monIn(m) or self.MonGrid)
end

function RailUI:_monWantFlip(m, p)
	local sc = self:_screen()
	local obs = self:_monButtons()
	if self.Bar then table.insert(obs, self:_barRest()) end
	for _, o in ipairs(self._mons) do
		if o ~= m and o.Frame and o.Base and not o.NoRoom and not o.Closing then table.insert(obs, monSpace(o, o.Base, o.BaseFlip)) end
	end
	local function covered(y)
		local x, w, hh = p.X, m.W, MON_HEAD + 6
		local seenW = math.max(math.min(x + w, sc.X) - math.max(x, 0), 0)
		local seenH = math.max(math.min(y + hh, sc.Y) - math.max(y, 0), 0)
		local a = w * hh - seenW * seenH -- off screen counts double: the grip must be reachable
		a *= 2
		for _, r in ipairs(obs) do
			a += math.max(math.min(x + w, r.x + r.w) - math.max(x, r.x), 0) * math.max(math.min(y + hh, r.y + r.h) - math.max(y, r.y), 0)
		end
		return a
	end
	return covered(p.Y + m.H - MON_PAD) + 40 < covered(p.Y)
end

--// several monitors at once -------------------------------------------------------------------------------------------
-- the best place for m. g: bar = its rectangle (nil: does not count), block = what is taken already, soft = better not on these ({ cost }),
-- wish = where it would stand alone, side = the side of the bar you picked, home = as close as possible to this place instead of the bar,
-- keep = where it stands (it stays unless another place is clearly closer). nil = no room. loose: something always comes out
-- cost(x, y, w, h) = a place of an arrangement instead: the smallest number wins. area { l, t, r, b } = only in here, gap = between two monitors,
-- xs, ys = more lines to try
function RailUI:_monFind(m, g, loose)
	local sc, bar = self:_screen(), g.bar
	local full, cost = m.Full or m.Tile, g.cost
	local w, h = full and m.W - 2 * MON_PAD or m.W, full and m.H - MON_HEAD - 6 - MON_PAD or m.H
	local gap, off = g.gap or MON_NEXT, cost and 6 or 1.5
	local function free(x, y)
		if bar and monOverlap(x - off, y - off, w + 2 * off, h + 2 * off, bar) then return false end
		for _, o in ipairs(g.block) do
			if monOverlap(x - gap + 0.5, y - gap + 0.5, w + 2 * gap - 1, h + 2 * gap - 1, o) then return false end
		end
		return true
	end
	local function share(x, y, o) -- how much of the smaller one is covered
		local a = rectHit({ x = x, y = y, w = w, h = h }, o)
		return a > 0 and a / math.min(w * h, o.w * o.h) or 0
	end
	-- 1) where it would stand alone
	if g.wish then
		for _, flip in ipairs(full and { m.PackFlip == true } or { false, true }) do
			local r = monSpace(m, g.wish, flip)
			local ok = r.x >= -2.5 and r.y >= -0.5 and r.x + w <= sc.X + 2.5 and r.y + h <= sc.Y + 2.5 and free(r.x, r.y)
			if ok then
				for _, o in ipairs(g.soft) do
					if o.cost >= 300 and share(r.x, r.y, o) > 0.02 then -- a button, or a monitor you put there yourself
						ok = false
						break
					end
				end
			end
			if ok then return g.wish, flip end
		end
	end
	-- 2) all places in line with something: the bar, the others, the edges of the screen
	local l, t, r1, b1 = -2, -2, sc.X + 2, sc.Y + 2
	if g.area and not loose then l, t, r1, b1 = g.area.l - 0.5, g.area.t - 0.5, g.area.r + 0.5, g.area.b + 0.5 end
	local xs, ys, hasX, hasY = {}, {}, {}, {}
	local function X(x)
		x = math.floor(x + 0.5)
		if x >= l and x + w <= r1 and not hasX[x] then
			hasX[x] = true
			xs[#xs + 1] = x
		end
	end
	local function Y(y)
		y = math.floor(y + 0.5)
		if y >= t and y + h <= b1 and not hasY[y] then
			hasY[y] = true
			ys[#ys + 1] = y
		end
	end
	local function lines(o, d)
		X(o.x - d - w)
		X(o.x + o.w + d)
		X(o.x)
		X(o.x + o.w - w)
		Y(o.y - d - h)
		Y(o.y + o.h + d)
		Y(o.y)
		Y(o.y + o.h - h)
	end
	if g.area then
		X(g.area.l)
		X(g.area.r - w)
		Y(g.area.t)
		Y(g.area.b - h)
		for _, x in ipairs(g.xs or {}) do X(x) end
		for _, y in ipairs(g.ys or {}) do Y(y) end
	end
	if not g.area or loose then
		X(2)
		X(sc.X - 2 - w)
		Y(2)
		Y(sc.Y - 2 - h)
	end
	local ax, ay
	if bar then
		lines(bar, (full or cost) and MON_GAP or MON_GAP - MON_PAD)
		-- along the bar: the content lines up like the one of a single monitor
		local cw, ch = m.W - 2 * MON_PAD, m.H - MON_HEAD - 6 - MON_PAD
		local top = MON_EDGE + (full and 0 or MON_HEAD + 6)
		local cx = math.clamp(monAlign(bar.x, bar.w, cw, sc.X), MON_EDGE, math.max(sc.X - cw - MON_EDGE, MON_EDGE))
		local cy = math.clamp(monAlign(bar.y, bar.h, ch, sc.Y), top, math.max(sc.Y - ch - MON_EDGE, top))
		ax, ay = full and cx or cx - MON_PAD, full and cy or cy - MON_HEAD - 6
		X(ax)
		Y(ay)
	end
	for _, o in ipairs(g.block) do lines(o, gap) end
	local home = g.home and monSpace(m, g.home, m.PackFlip)
	local keep = {}
	for _, p in ipairs(g.keep or {}) do
		local r = monSpace(m, p, m.PackFlip)
		keep[#keep + 1] = r
		X(r.x)
		Y(r.y)
	end
	for _, r in ipairs({ home, g.wish and monSpace(m, g.wish, false), g.wish and monSpace(m, g.wish, true) }) do
		X(r.x)
		Y(r.y)
	end
	local best, bx, by = math.huge, nil, nil
	for _, x in ipairs(xs) do
		for _, y in ipairs(ys) do
			local c = 0
			if cost then
				c = cost(x, y, w, h)
			elseif home then
				c = math.sqrt((x - home.x) ^ 2 + (y - home.y) ^ 2)
			elseif bar then
				local dx = math.max(bar.x - x - w, x - bar.x - bar.w, 0)
				local dy = math.max(bar.y - y - h, y - bar.y - bar.h, 0)
				c = math.sqrt(dx * dx + dy * dy) + math.min(math.min(dx, dy) * 2, 25) -- not across the corner
				if dx < 0.5 then c += math.abs(x - ax) * 0.08 elseif dy < 0.5 then c += math.abs(y - ay) * 0.08 end
				local s = g.side
				if s and (s == "Left" and x + w > bar.x + 1 or s == "Right" and x < bar.x + bar.w - 1 or s == "Above" and y + h > bar.y + 1 or s == "Below" and y < bar.y + bar.h - 1) then
					c += 1000 -- not the side you picked
				end
			end
			local stay = 0
			for _, r in ipairs(keep) do stay = math.max(stay, 1 - math.sqrt((x - r.x) ^ 2 + (y - r.y) ^ 2) / 40) end
			c -= MON_KEEP * stay
			if c < best then
				local ok = free(x, y)
				if not ok and loose then
					ok = true
					if bar then c += 6e4 * share(x, y, bar) end -- the bar last of all
					for _, o in ipairs(g.block) do c += 3000 * share(x, y, o) end
				end
				if ok then
					for _, o in ipairs(g.soft) do
						local part = share(x, y, o)
						if part > 0 then c += o.cost * (0.35 + 0.65 * part) end
					end
					if c < best then best, bx, by = c, x, y end
				end
			end
		end
	end
	if not bx then
		if loose then return g.wish or g.home or m.Pack or self:_monFreePos(m), m.PackFlip == true end
		return nil
	end
	if full then return Vector2.new(bx - MON_PAD, by - MON_HEAD - 6), m.PackFlip == true end
	-- the header: under the bar it is at the bottom (the content is next to the bar), else at the top. it does not turn while the monitor stays
	local flip = bar ~= nil and by >= bar.y + bar.h - 1 and bx < bar.x + bar.w and bx + w > bar.x
	for _, r in ipairs(keep) do
		if math.abs(r.x - bx) < 1.5 and math.abs(r.y - by) < 1.5 then flip = m.PackFlip == true end
	end
	return Vector2.new(bx, by - (flip and MON_FLIP or 0)), flip
end

-- the frame gets the size m.W, m.H. dur: glides there
function RailUI:_monSized(m, dur)
	local f = m.Frame
	if m.SizeTween then
		m.SizeTween:Cancel()
		m.SizeTween = nil
	end
	if not f then return end
	local size = UDim2.fromOffset(m.W, m.H)
	if f.Size ~= size then
		if dur and dur > 0 then m.SizeTween = tweenEx(f, { Size = size }, dur) else f.Size = size end
	end
	self:_monLayout(m)
end

--// arrangements -------------------------------------------------------------------------------------------------------
-- one place for each monitor, for as many as there are. whoever is switched on later joins in, the bar moves: they make room.
-- bar = next to the bar (they follow it), side = which side of it. cost(e, i) = a function that says how good a place is for the i-th one.
-- rects(e, list) = the places themselves. size(e, i, m) = another size than the chosen one.
-- e: l, t, r, b = the usable area, w = widths, total = all of them in one row, mid = middle of the screen, right / low = where the bar is
local function monColumn(e, right) -- from top to bottom along one side, then the next column
	return function(x, y, w) return (right and e.r - x - w or x - e.l) * 3 + y - e.t end
end
local function monRow(e, right, low) -- along the upper / lower edge, then the next row
	return function(x, y, w, h) return (low and e.b - y - h or y - e.t) * 6 + (right and e.r - x - w or x - e.l) end
end
local function monMiddle(e, i, low) -- the same, but around the middle: between the bar and the buttons if there is room for all, else below them
	local total, at, high, half = -e.gap, 0, 0, nil
	for k, w in ipairs(e.w) do
		if k < i then at += w + e.gap end
		total += w + e.gap
		high = math.max(high, e.h[k])
	end
	half = total / 2
	local level, x0 = low and e.b or e.t, nil
	for _ = 1, 4 do
		local cuts = {}
		for _, o in ipairs(e.stop) do
			if low and o.y < level and o.y + o.h > level - high - e.gap or not low and o.y + o.h > level and o.y < level + high + e.gap then cuts[#cuts + 1] = o end
		end
		if #cuts == 0 then
			x0 = math.max(e.mid - half, e.l) -- wider than the screen: the last ones go into the next row
			break
		end
		table.sort(cuts, function(p, q) return p.x < q.x end)
		local best, from = e.mid * 0.45, e.l
		local function piece(l, r)
			if r - l < total then return end
			local x = math.clamp(e.mid - half, l, r - total)
			if math.abs(x + half - e.mid) < best then best, x0 = math.abs(x + half - e.mid), x end
		end
		for _, o in ipairs(cuts) do
			piece(from, o.x - e.gap)
			from = math.max(from, o.x + o.w + e.gap)
		end
		piece(from, e.r)
		if x0 then break end
		for _, o in ipairs(cuts) do level = low and math.min(level, o.y - e.gap) or math.max(level, o.y + o.h + e.gap) end
	end
	local slot = (x0 or e.l) + at
	return function(x, y, w, h)
		local off = low and level - y - h or y - level
		return math.abs(off) * 6 + (off < -0.5 and 600 or 0) + math.abs(x - slot)
	end, slot, low and level - e.h[i] or level
end
local function monGrid(e, n, l, t, r, b) -- n fields of the same shape, as close to 3 : 2 as it gets. a last row that is not full gets wider ones
	local best, cols = math.huge, 1
	for c = 1, n do
		local rows = math.ceil(n / c)
		local w, h = (r - l - (c - 1) * e.gap) / c, (b - t - (rows - 1) * e.gap) / rows
		local off = math.abs(math.log(math.max(w, 1) / math.max(h, 1) / 1.5)) + math.log(c / (n - (rows - 1) * c)) * 0.5 -- and no lonely one in the last row
		if off < best then best, cols = off, c end
	end
	local rows, out = math.ceil(n / cols), {}
	local h = (b - t - (rows - 1) * e.gap) / rows
	for i = 1, n do
		local row = (i - 1) // cols
		local here = math.min(cols, n - row * cols)
		local w = (r - l - (here - 1) * e.gap) / here
		out[i] = { x = l + ((i - 1) % cols) * (w + e.gap), y = t + row * (h + e.gap), w = w, h = h }
	end
	return out
end
local function monBeside(e, l, t, r, b) -- the part of an area above / below the bar (the bigger one), if the bar lies in it
	local bar = e.bar
	if not bar or bar.x > r or bar.x + bar.w < l or bar.y > b or bar.y + bar.h < t then return l, t, r, b end
	if b - bar.y - bar.h >= bar.y - t then return l, bar.y + bar.h + MON_GAP, r, b end
	return l, t, r, bar.y - MON_GAP
end
local MON_LAYOUTS = {
	{ id = "bar", bar = true }, { id = "below", bar = true, side = "Below" }, { id = "leftOf", bar = true, side = "Left" },
	{ id = "rightOf", bar = true, side = "Right" }, { id = "above", bar = true, side = "Above" },
	{ id = "right", cost = function(e) return monColumn(e, true) end, area = { 0.42, 0, 1, 1 } },
	{ id = "left", cost = function(e) return monColumn(e, false) end, area = { 0, 0, 0.58, 1 } },
	{ id = "both", cost = function(e, i) return monColumn(e, i % 2 == 1) end },
	{ id = "top", cost = function(e) return monRow(e, true) end, area = { 0, 0, 1, 0.62 } },
	{ id = "middle", cost = function(e, i) return monMiddle(e, i) end, area = { 0, 0, 1, 0.62 } },
	{ id = "bottom", cost = function(e, i) return monMiddle(e, i, true) end, area = { 0, 0.38, 1, 1 } },
	{ id = "corners", cost = function(e, i)
		local k = (i - 1) % 4
		local right, low = k == 0 or k == 2, k >= 2
		return function(x, y, w, h) return (right and e.r - x - w or x - e.l) + (low and e.b - y - h or y - e.t) end
	end },
	{ id = "angleRight", cost = function(e, i) return i % 2 == 1 and monColumn(e, true) or monRow(e, true) end },
	{ id = "angleLeft", cost = function(e, i) return i % 2 == 1 and monColumn(e, false) or monRow(e, false) end },
	{ id = "compact", small = true, cost = function(e)
		return function(x, y, w, h)
			local dx, dy = e.right and e.r - x - w or x - e.l, e.low and e.b - y - h or y - e.t
			return math.max(dx + w, dy + h) * 2 + (dx + dy) * 0.3
		end
	end },
	{ id = "big", cost = function(e, i) return monColumn(e, i == 1 == e.right) end, size = function(e, i, m, self)
		if i > 1 then return self:_monSizeOf(m, "S") end
		local s = self:_monSizeOf(m, "L")
		local _, t, _, b = monBeside(e, e.right and e.mid or e.l, e.t, e.right and e.r or e.mid, e.b)
		local ox, oy = (m.Full or m.Tile) and 2 * MON_PAD or 0, (m.Full or m.Tile) and MON_HEAD + 6 + MON_PAD or 0
		local k = math.min((e.r - e.l) * 0.46 / (s.X - ox), (b - t) / (s.Y - oy), 1.6)
		return Vector2.new(math.floor((s.X - ox) * k) + ox, math.floor((s.Y - oy) * k) + oy)
	end },
	{ id = "half", rects = function(e, list)
		local right = e.right
		return monGrid(e, #list, monBeside(e, right and e.mid + 4 or e.l, e.t, right and e.r or e.mid - 4, e.b))
	end },
	{ id = "full", rects = function(e, list) return monGrid(e, #list, monBeside(e, e.l, e.t, e.r, e.b)) end },
}
local MON_LAYOUT = {}
for _, def in ipairs(MON_LAYOUTS) do MON_LAYOUT[def.id] = def end
RailUI.MonitorLayouts, RailUI._layById = MON_LAYOUTS, MON_LAYOUT

-- no room: how big it may be at step k. all of them come down together: large (1), medium (0.7), small (0.55), as small as it gets (0.4). whoever is
-- smaller than that already stays as he is. so "Large" never ends up smaller than "Medium" would
function RailUI:_monShrunk(m, want, k)
	local l, n, s = self:_monSizeOf(m, "L"), self:_monSizeOf(m, "M"), self:_monSizeOf(m, "S")
	local function side(w, large, medium, small, least)
		local top = math.max(w, large)
		local most
		if k >= 0.7 then
			most = medium + (top - medium) * (k - 0.7) / 0.3
		elseif k >= 0.55 then
			most = small + (medium - small) * (k - 0.55) / 0.15
		else
			most = least + (small - least) * math.max(k - 0.4, 0) / 0.15
		end
		return math.max(math.floor(math.min(w, most) + 0.5), least)
	end
	return side(want.X, l.X, n.X, s.X, m.MinW), side(want.Y, l.Y, n.Y, s.Y, m.MinH)
end

-- a place for everyone in `list` (monitors or stand-ins of them), in this order. they get smaller until it fits.
-- c: bar, hidden, drag, soft, block = taken already, layout = the arrangement (nil = everyone where he hangs), side = { the side of the bar they had },
-- keep(m), fit = only try this size, strict = nil instead of a place on something, gap = between two monitors of an arrangement
-- result: list of { p, flip, w, h, side }
function RailUI:_monSolve(list, c)
	local bar, hidden, drag, soft, lay, sc = c.bar, c.hidden, c.drag, c.soft, c.layout, self:_screen()
	local e
	if lay then
		local function rim(d) return d >= 5 and d <= 17 and math.floor(d) or 10 end -- in line with the bar when it is at this edge
		e = {
			l = rim(bar.x), t = rim(bar.y), r = sc.X - rim(sc.X - bar.x - bar.w), b = sc.Y - rim(sc.Y - bar.y - bar.h), mid = sc.X / 2, gap = c.gap or 8, bar = bar,
			right = bar.x + bar.w / 2 >= sc.X / 2, low = bar.y + bar.h / 2 > sc.Y / 2, w = {}, h = {}, stop = { bar },
		}
		for _, o in ipairs(soft) do if o.cost >= 700 then table.insert(e.stop, o) end end
	end
	for _, def in ipairs(lay and lay.rects and { lay, MON_LAYOUT.full } or {}) do -- fields. too small for someone: the whole screen
		local out, ok = {}, true
		for i, r in ipairs(def.rects(e, list)) do
			local m = list[i]
			local ox, oy = (m.Full or m.Tile) and MON_PAD or 0, (m.Full or m.Tile) and MON_HEAD + 6 or 0
			local w, h = math.floor(r.w) + 2 * ox, math.floor(r.h) + ((m.Full or m.Tile) and oy + MON_PAD or 0)
			ok = ok and w >= m.MinW and h >= m.MinH
			for _, o in ipairs(c.block or {}) do ok = ok and not monOverlap(r.x, r.y, r.w, r.h, o) end
			out[i] = { p = Vector2.new(math.floor(r.x) - ox, math.floor(r.y) - oy), flip = false, w = w, h = h }
		end
		if ok then return out end
	end
	if lay and lay.rects then lay = MON_LAYOUT.top end -- still too small, or somebody stands there: in rows
	local function want(i, m)
		if lay and lay.size then return lay.size(e, i, m, self) end
		if lay and lay.small then return self:_monSizeOf(m, "S") end
		return Vector2.new(m.WantW, m.WantH)
	end
	local function wishOf(i, m)
		if lay or m.Kind == 6 then return nil end
		m.LockSide = c.side and c.side[i] or nil
		if m.Kind <= 2 then return self:_monLockTarget(m) end
		local p = m.Kind == 3 and self:_monBarTarget(m) or m.Kind == 4 and self:_monDockTarget(m) or m.Pack or self:_monFreePos(m)
		return self:_monAvoid(m, p, false, m.Kind == 3)
	end
	local function run(fit, loose, all) -- a place for everyone, nil = no room. all: the whole screen, not only the part the arrangement likes
		local block, out = c.block and table.clone(c.block) or {}, {}
		local function sized(i, m, s)
			if drag then return end
			m.W, m.H = self:_monShrunk(m, want(i, m), s)
		end
		if lay then
			for i, m in ipairs(list) do
				sized(i, m, fit)
				e.w[i], e.h[i] = (m.Full or m.Tile) and m.W - 2 * MON_PAD or m.W, (m.Full or m.Tile) and m.H - MON_HEAD - 6 - MON_PAD or m.H
			end
		end
		for i, m in ipairs(list) do
			local p, flip
			for step = 0, lay and 0 or 4 do -- the ones that come later give in first
				if not lay then sized(i, m, fit * (1 - step * 0.1)) end
				local wish = wishOf(i, m)
				local g = {
					bar = (lay or m.Kind < 4 or not hidden) and bar or nil, block = block, soft = soft, wish = wish, keep = c.keep and c.keep(m) or nil,
					side = lay and lay.side or m.Kind == 1 and m.LockSide or nil, home = not lay and m.Kind == 4 and wish or nil, gap = lay and e.gap or nil,
				}
				if not lay and m.Kind == 6 then g.home = self:_monFreePos(m) end -- free ones in a crowd: as close as possible to where you put them
				if lay and lay.cost then
					local a, slot, level = not all and lay.area or { 0, 0, 1, 1 }, nil, nil
					g.cost, slot, level = lay.cost(e, i)
					g.xs, g.ys = { slot }, { level }
					g.area = { l = math.max(e.l, a[1] * sc.X), t = math.max(e.t, a[2] * sc.Y), r = math.min(e.r, a[3] * sc.X), b = math.min(e.b, a[4] * sc.Y) }
				end
				p, flip = self:_monFind(m, g, loose)
				if p or drag or m.W <= m.MinW and m.H <= m.MinH then break end
			end
			if not p then return nil end
			out[i] = { p = p, flip = flip, w = m.W, h = m.H, side = m.LockSide }
			block[#block + 1] = monSpace(m, p, flip)
		end
		return out
	end
	if drag then return run(1) or run(1, true) end -- the bar is in your hand: the sizes stay
	local area = lay ~= nil and lay.area ~= nil
	if c.fit then return run(c.fit) or area and c.fit <= 0.7 and run(c.fit, false, true) or nil end
	for _, all in ipairs(area and { false, true } or { false }) do -- a bit smaller, but where the arrangement wants them. only then all over the screen
		for _, fit in ipairs(MON_FITS) do
			if not area or all and fit <= 0.7 or not all and fit >= 0.55 then
				local out = run(fit, false, all)
				if out then return out end
			end
		end
	end
	if c.strict then return nil end
	return run(MON_FITS[#MON_FITS], true)
end

-- several groups one after the other: each one makes room for those before it, all of them get smaller together until everyone fits.
-- groups: { { list, layout, side } }. result: one list per group
function RailUI:_monSolveAll(groups, c)
	local used = 0
	for _, g in ipairs(groups) do if #g.list > 0 then used += 1 end end
	local function take(g, got, block)
		for j, m in ipairs(g.list) do
			m.W, m.H, m.LockSide = got[j].w, got[j].h, got[j].side
			if block then block[#block + 1] = monSpace(m, got[j].p, got[j].flip) end
		end
	end
	local function try(fit)
		local block, res = {}, {}
		for k, g in ipairs(groups) do
			res[k] = {}
			if #g.list > 0 then
				local o = table.clone(c)
				o.block, o.layout, o.side, o.fit = block, g.layout, g.side, fit
				local got = self:_monSolve(g.list, o)
				if not got then return nil end
				take(g, got, block)
				res[k] = got
			end
		end
		return res
	end
	if c.drag then return try(nil) end
	if used > 1 then
		for _, fit in ipairs(MON_FITS) do
			local res = try(fit)
			if res then return res end
		end
	else
		for k, g in ipairs(groups) do
			if #g.list > 0 then
				local o = table.clone(c)
				o.layout, o.side, o.strict = g.layout, g.side, true
				local got, res = self:_monSolve(g.list, o), {}
				if not got then break end
				take(g, got)
				for i in ipairs(groups) do res[i] = i == k and got or {} end
				return res
			end
		end
	end
	-- no room for all of them like that: everyone gets a field of the same size
	local list, res = {}, {}
	for k, g in ipairs(groups) do
		res[k] = {}
		for j, m in ipairs(g.list) do list[#list + 1] = { m = m, k = k, j = j } end
	end
	local sc, bar = self:_screen(), c.bar
	local best, most = nil, 0.6 -- a touch smaller than it should be is better than on each other
	for up = 0, #list do -- so many of them above the bar, the rest below it
		local fields, worst = {}, math.huge
		if up > 0 then table.move(monGrid({ gap = MON_NEXT + 1 }, up, 4, 4, sc.X - 4, bar.y - MON_GAP), 1, up, 1, fields) end
		if up < #list then table.move(monGrid({ gap = MON_NEXT + 1 }, #list - up, 4, bar.y + bar.h + MON_GAP, sc.X - 4, sc.Y - 4), 1, #list - up, up + 1, fields) end
		for i, r in ipairs(fields) do
			local m = list[i].m
			local ox, oy = (m.Full or m.Tile) and 2 * MON_PAD or 0, (m.Full or m.Tile) and MON_HEAD + 6 + MON_PAD or 0
			worst = math.min(worst, (r.w + ox) / m.MinW, (r.h + oy) / m.MinH)
		end
		if worst > most then best, most = fields, worst end
	end
	for i, r in ipairs(best or {}) do
		local m = list[i].m
		local ox, oy = (m.Full or m.Tile) and 2 * MON_PAD or 0, (m.Full or m.Tile) and MON_HEAD + 6 + MON_PAD or 0
		local w, h = math.min(math.floor(r.w) + ox, m.WantW), math.min(math.floor(r.h) + oy, m.WantH)
		local x = r.x + (r.x + r.w / 2 > sc.X / 2 and r.w - w + ox or 0) -- towards the edge of the screen
		res[list[i].k][list[i].j] = { p = Vector2.new(math.floor(x) - ox / 2, math.floor(r.y) - ((m.Full or m.Tile) and MON_HEAD + 6 or 0)), flip = false, w = w, h = h }
	end
	if not best then return try(nil) end
	for k, g in ipairs(groups) do take(g, res[k]) end
	return res
end

-- what is on the screen and better not covered: buttons, the jump button, the free monitors, your character. lay: an arrangement is made
function RailUI:_monSoft(free, lay)
	local sc, soft = self:_screen(), self:_monButtons()
	for _, o in ipairs(soft) do o.cost = 900 end
	local jump = self:_monJump()
	if jump then
		jump.cost = 700
		soft[#soft + 1] = jump
		if lay then soft[#soft + 1] = { x = 0, y = sc.Y * 0.55, w = sc.X * 0.3, h = sc.Y * 0.45, cost = 150 } end -- the thumb that walks
	end
	for _, o in ipairs(free or self._mons) do -- the free ones would have to give way
		if o.Frame and o.Base and not o.Kind and not o.Closing and not o.NoRoom then
			local r = monSpace(o, o.Base, o.BaseFlip)
			r.cost, r.free = 320, o
			soft[#soft + 1] = r
		end
	end
	soft[#soft + 1] = { x = sc.X / 2 - 55, y = sc.Y / 2 - 65, w = 110, h = 130, cost = 70 } -- your character
	return soft
end

-- a free monitor found no place of its own: then all of them are placed together (kind 6) until something changes. who and what that is
function RailUI:_monCrowd()
	local bar, sc = self:_barRest(), self:_screen()
	local out = { sc.X, sc.Y, self.MonLayout or "", math.floor(self.Frac.x * 500), math.floor(self.Frac.y * 500), math.floor(bar.h) }
	for _, m in ipairs(self._mons) do
		if m.Frame and not m.Closing then
			out[#out + 1] = table.concat({ m.Id, m.WantW, m.WantH, tostring(m.Tile or m.Full), tostring(m.DropAt), tostring(m.BarLock), tostring(m.BarDocked), m.BarSide, tostring(m.Out) }, "|") -- not where it is: that changes by itself
		end
	end
	return table.concat(out, " ")
end

-- is there room for every free monitor where you put it? worked out before anybody moves. yes: they go there. no: nothing has happened
function RailUI:_monSpread()
	local obs, list = self:_monButtons(), {}
	if self.Bar then table.insert(obs, self:_barSlim() or self:_barRest()) end
	for i, m in ipairs(self._mons) do
		if m.Frame and not m.Closing and not m.NoRoom then
			if self:_monFree(m) and (m.Placed or not self:_monInMain(m)) then
				list[#list + 1] = { m = m, i = i, w = m.W, h = m.H }
			elseif m.Base then
				local r = monSpace(m, m.Base, m.BaseFlip)
				r.mon = true
				table.insert(obs, r)
			end
		end
	end
	table.sort(list, function(a, b) -- like _monSolid: the one that was moved last gives way
		local x, y = a.m.DropAt or 0, b.m.DropAt or 0
		if x ~= y then return x < y end
		return a.i < b.i
	end)
	for k, e in ipairs(list) do
		local m = e.m
		e.p, e.home = self:_monRoom(m, function() return self:_monFreePos(m) end, obs)
		if not e.p then
			for j = 1, k do list[j].m.W, list[j].m.H = list[j].w, list[j].h end
			return false
		end
		e.flip = self:_monHead(m, e.p, obs)
		local r = monSpace(m, e.p, e.flip)
		r.mon = true
		table.insert(obs, r)
	end
	for _, e in ipairs(list) do
		local m = e.m
		if e.p ~= e.home then
			self:_monSetFrac(m, e.p)
			self:_monStore(m)
			self:_saveSoon()
		end
		m.Base, m.BaseFlip, m.Pack, m.PackRel, m.SettleKey, m.Again = e.p, e.flip, nil, nil, nil, nil
		if m.W ~= e.w or m.H ~= e.h then self:_monSized(m, not self._noIntro and 0.3 or nil) end
	end
	return true
end

-- does everyone in the crowd stand well right where he is? bar = where it is now
function RailUI:_monStands(list, bar)
	local sc, taken = self:_screen(), {}
	if not self._barHidden then table.insert(taken, bar) end
	for _, m in ipairs(list) do
		local p = m.Pack or m.Kind == 6 and m.Base
		if not p or m.Kind == 4 then return false end
		local flip = m.BaseFlip == true
		if m.Pack then flip = m.PackFlip == true end
		local r = monSpace(m, p, flip)
		if r.x < -2.5 or r.y < -2.5 or r.x + r.w > sc.X + 2.5 or r.y + r.h > sc.Y + 2.5 then return false end
		for _, o in ipairs(taken) do
			if monOverlap(r.x + 1, r.y + 1, r.w - 2, r.h - 2, o) then return false end
		end
		taken[#taken + 1] = r
	end
	return true
end

--// grid ---------------------------------------------------------------------------------------------------------------
-- like the widgets on the home screen of a phone: the contents of all monitors lie on fields of about 50 x 50 px with a gap between them. only the
-- content counts, header and frame come on top. a span = { c, r, w, h }: column and row of its first field (from 0), how many fields.
-- m.Cell = where a monitor belongs (saved, with the size of the grid it was meant for), m.Spot = where it is right now. they only differ while something
-- is in the way: the bar, a button, one more monitor. that is worked out from the cells every time, so everyone is back when the reason is gone.
-- m.Guest = it has no fields of its own but stands here, for example where one belongs that is switched off. it stays there until that one comes back
-- m.Tile = it was in the grid: only its content counts and the header goes wherever there is room for it, also after the grid was switched off
local FIELD = 60 -- one field and the gap behind it
local Tile = {}

-- the bar has a row of its own: exactly as high as it is. the rows above and below start one gap away from it. when nothing fits above it (or below it)
-- this row is a grid of its own, too: its columns are spread over what the bar and the buttons of Roblox leave free, so that the gap beside them is the same
-- one again, and only monitors one field high lie in it. with the bar in the middle of the screen the others may lie across that row, beside the bar.
-- X, Xe = where the columns begin and end, Y, Ye = the rows, B, Be = the columns of the bar's own row, shut = the fields in it that are taken. b = the row of
-- the bar, own = it has its own columns, lo, K = the first and the number of the other rows. n, k = all columns, rows. px, py = from one field to the next.
-- how many fields there are does not depend on the gap: another gap moves nobody to other fields
function Tile.make(W, H, gap, bar, solid)
	local rim = math.max(gap, MON_GAP) -- to the edge of the screen never less than usual: without the grid nothing can lie closer to it
	local T = { W = W, H = H, gap = gap, lo = 0, X = {}, Xe = {}, Y = {}, Ye = {} }
	local function lines(S, E, from, at, p, n) for i = 0, n - 1 do S[from + i], E[from + i] = at + i * p, at + (i + 1) * p - gap end end
	local function axis(len)
		len = math.floor(len)
		local n = math.max(math.floor((len - MON_GAP) / FIELD + 0.5), 1)
		local p = math.floor((len - 2 * rim + gap) / n)
		return math.floor((len - n * p + gap) / 2), p, n, math.floor((len - MON_GAP) / n)
	end
	local function fields(len) -- in a stretch of this length
		return len < 40 and 0 or math.max(math.min(math.floor((len + MON_GAP) / FIELD + 0.5), math.floor((len + MON_GAP) / 50)), 1)
	end
	T.x, T.px, T.n, T.qx = axis(W)
	lines(T.X, T.Xe, 0, T.x, T.px, T.n)
	local top, low = bar and math.floor(bar.y + 0.5), bar and math.floor(bar.y + bar.h + 0.5)
	local a, b = 0, 0
	if bar then a, b = fields(top - 2 * MON_GAP), fields(math.floor(H) - low - 2 * MON_GAP) end
	if a + b == 0 then
		T.y, T.py, T.k, T.qy = axis(H)
		T.K = T.k
		lines(T.Y, T.Ye, 0, T.y, T.py, T.k)
		return T
	end
	local pa, pb = a > 0 and math.floor((top - rim) / a) or 0, b > 0 and math.floor((math.floor(H) - low - rim) / b) or 0
	lines(T.Y, T.Ye, 0, top - a * pa, pa, a)
	T.Y[a], T.Ye[a] = top, low
	lines(T.Y, T.Ye, a + 1, low + gap, pb, b)
	T.b, T.k, T.own, T.y = a, a + 1 + b, a == 0 or b == 0, T.Y[0]
	T.lo, T.K = a == 0 and 1 or 0, T.own and T.k - 1 or T.k
	T.py = b >= a and pb or pa
	local qa, qb = a > 0 and math.floor((top - MON_GAP) / a) or 0, b > 0 and math.floor((math.floor(H) - low - MON_GAP) / b) or 0
	T.qy, T.qm = b >= a and qb or qa, math.max(qa, qb)
	if not T.own then return T end

	T.B, T.Be, T.shut = {}, {}, {}
	local left, right = T.X[0], T.Xe[T.n - 1]
	local on = { { bar.x - gap, bar.x + bar.w + gap } }
	for _, o in ipairs(solid) do
		local d = o.y <= 0 and 0 or gap -- the ones at the top have their own margin
		if o.y < low and o.y + o.h > top then on[#on + 1] = { o.x - d, o.x + o.w + d } end
	end
	table.sort(on, function(p, q) return p[1] < q[1] end)
	on[#on + 1] = { right, right }
	local free, at, sum = {}, left, 0
	for _, o in ipairs(on) do
		local x0, x1 = math.ceil(at), math.min(math.floor(o[1]), right)
		local n = low - top >= 30 and fields(x1 - x0) or 0
		if n > 0 then free[#free + 1], sum = { x0, x1, n }, sum + n end
		at = math.max(at, o[2])
	end
	local function most(list, i) local m for _, s in ipairs(list) do if s[3] > (m and m[3] or 0) then m = s end end return m end
	local shut, all, x = nil, nil, nil
	repeat -- free stretches and what lies between them. all of it together: as many columns as everywhere
		shut, all, x = {}, {}, left
		for _, s in ipairs(free) do
			if s[1] > x + gap then shut[#shut + 1] = { x, s[1], 1, true } all[#all + 1] = shut[#shut] end
			all[#all + 1], x = s, s[2]
		end
		if #shut == 0 or x < right - 1 then shut[#shut + 1] = { x, math.max(right, x), 1, true } all[#all + 1] = shut[#shut] end
		local over = sum + #shut - T.n
		if over > 0 then
			local s = most(free)
			s[3], sum = s[3] - 1, sum - 1
			if s[3] == 0 then table.remove(free, table.find(free, s)) end
		end
	until over <= 0
	local wide = shut[1]
	for _, s in ipairs(shut) do if s[2] - s[1] > wide[2] - wide[1] then wide = s end end
	wide[3] += T.n - sum - #shut
	local c = 0
	for _, s in ipairs(all) do
		local g = s[4] and 0 or gap
		local p = (s[2] - s[1] + g) / s[3]
		for i = 0, s[3] - 1 do T.B[c + i], T.Be[c + i] = math.floor(s[1] + i * p + 0.5), math.floor(s[1] + (i + 1) * p - g + 0.5) end
		if s[4] then T.shut[#T.shut + 1] = { c = c, r = T.b, w = s[3], h = 1 } end
		c += s[3]
	end
	return T
end
-- the grid of right now. fresh: once per frame (_tilePack). the bar somewhere else, another button beside it: when it stays like that for a moment, and not
-- while the bar or a monitor is in your hand
function RailUI:_tiles(fresh)
	local sc, T = self:_screen(), self._tileSize
	local same = T ~= nil and T.W == sc.X and T.H == sc.Y and T.gap == self.MonGap
	if same and self.MonGrid and (not fresh and #self._mons > 0 or self._dragging or self._tileHand) then return T end
	local bar, solid = self.Bar and (self:_barSlim() or self:_barRest()) or nil, {}
	local key = { sc.X, sc.Y, self.MonGap }
	if bar then
		local function note(o) key[#key + 1] = string.format("%.0f %.0f %.0f %.0f", o.x, o.y, o.w, o.h) end
		note(bar)
		for _, o in ipairs(self:_monButtons()) do
			if o.y < bar.y + bar.h and o.y + o.h > bar.y then
				solid[#solid + 1] = o
				note(o)
			end
		end
	end
	key = table.concat(key, "|")
	if same and T.key == key then
		self._tileNext = nil
		return T
	end
	if same and fresh then
		if self._tileNext ~= key then self._tileNext, self._tileNextAt = key, os.clock() end
		if os.clock() - self._tileNextAt <= 0.12 then return T end
	end
	T = Tile.make(sc.X, sc.Y, self.MonGap, bar, solid)
	T.key, self._tileSize, self._tileNext = key, T, nil
	return T
end
function Tile.cols(T, r) if T.own and r == T.b then return T.B, T.Be end return T.X, T.Xe end
local function tileAt(S, E, a, b, gap, i) return i > b and E[b] + gap or S[i] end
function Tile.line(S, E, a, b, gap, v) -- which line is at v, with parts of a field. outside it goes on like the last field
	local i = a
	while i < b and v >= S[i + 1] do i += 1 end
	local p = S[i]
	return i + (v - p) / (tileAt(S, E, a, b, gap, i + 1) - p)
end
function Tile.pos(S, E, a, b, gap, v) -- the other way round
	local i = math.clamp(math.floor(v), a, b)
	return S[i] + (v - i) * (tileAt(S, E, a, b, gap, i + 1) - S[i])
end
function Tile.col(T, r, x)
	local X, Xe = Tile.cols(T, r)
	return Tile.line(X, Xe, 0, T.n - 1, T.gap, x)
end
function Tile.row(T, y) return Tile.line(T.Y, T.Ye, T.lo, T.lo + T.K - 1, T.gap, y) end -- the row of the bar counts only when others may lie across it
function Tile.xy(T, c, r) -- the upper left corner of a field, also between two
	local X, Xe = Tile.cols(T, r)
	return Tile.pos(X, Xe, 0, T.n - 1, T.gap, c), T.own and r == T.b and T.Y[r] or Tile.pos(T.Y, T.Ye, T.lo, T.lo + T.K - 1, T.gap, r)
end
function Tile.ok(T, s) -- on the screen, and not across the row of the bar
	return s.c >= 0 and s.r >= 0 and s.c + s.w <= T.n and s.r + s.h <= T.k and not (T.own and s.h > 1 and s.r <= T.b and s.r + s.h > T.b)
end

function Tile.least(def, tile) -- the smallest frame of a monitor. in the grid it may be a touch smaller: whole fields
	local least = typeof(def.MinSize) == "Vector2" and def.MinSize or Vector2.new(MON_MIN_W, MON_MIN_H)
	return math.max(least.X, 132) - (tile and 10 or 0), math.max(least.Y, 84) - (tile and 4 or 0) -- header with grip, icon and two buttons, one line of content
end
function Tile.count(T, m, w, h) -- as many fields as come closest to a frame of w x h, never much smaller than that. 3, 4: as few as it can take
	local lw, lh = Tile.least(m.Def, true)
	local function side(len, p, least, most, big) -- big: the rows above and below the bar are not equally high
		local k = math.floor((len + MON_GAP) / p + 0.5)
		if k * (big or p) - MON_GAP < 0.85 * len then k += 1 end
		return math.clamp(k, least, most)
	end
	local ox, oy = 2 * MON_PAD, MON_HEAD + 6 + MON_PAD -- what the frame has around the content
	lw, lh = math.min(math.ceil((lw - ox + MON_GAP) / T.qx), T.n), math.clamp(math.ceil((lh - oy + MON_GAP) / T.qy - 0.05), 1, T.K)
	return side(w - ox, T.qx, lw, T.n), side(h - oy, T.qy, lh, T.K, T.qm), lw, lh
end
function Tile.box(T, s)
	local X, Xe = Tile.cols(T, s.r)
	return { x = X[s.c], y = T.Y[s.r], w = Xe[s.c + s.w - 1] - X[s.c], h = T.Ye[s.r + s.h - 1] - T.Y[s.r] }
end
function Tile.frame(T, s) -- the monitor whose content lies there: its place, width, height
	local b = Tile.box(T, s)
	return Vector2.new(b.x - MON_PAD, b.y - MON_HEAD - 6), b.w + 2 * MON_PAD, b.h + MON_HEAD + 6 + MON_PAD
end
function Tile.want(T, s) -- the size you chose, when it is these fields: as if the gap was the usual one and all rows equally high
	return s.w * T.qx - MON_GAP + 2 * MON_PAD, s.h * T.qy - MON_GAP + MON_HEAD + 6 + MON_PAD
end
function Tile.inside(w, h, p) return monSpace({ Full = true, W = w, H = h }, p) end -- the content of a frame
function Tile.on(T, r, d, row) -- the fields a rectangle lies on or comes closer to than d. nil = none. row: the ones in the bar's own row, otherwise the others
	local function side(S, E, a, b, p, q)
		local i, j = nil, nil
		for n = a, b do if E[n] > p and S[n] < q then i, j = i or n, n end end
		return i, j
	end
	local X, Xe = T.X, T.Xe
	if row then X, Xe = Tile.cols(T, T.b) end
	local c0, c1 = side(X, Xe, 0, T.n - 1, r.x - d, r.x + r.w + d)
	local r0, r1 = side(T.Y, T.Ye, row and T.b or T.lo, row and T.b or T.lo + T.K - 1, r.y - d, r.y + r.h + d)
	return c0 and r0 and { c = c0, r = r0, w = c1 - c0 + 1, h = r1 - r0 + 1 } or nil
end
function Tile.ons(T, r, d) -- all of them
	local out = {}
	out[1] = Tile.on(T, r, d)
	if T.own then out[#out + 1] = Tile.on(T, r, d, true) end
	return out
end
function Tile.hit(a, b) return a.c < b.c + b.w and a.c + a.w > b.c and a.r < b.r + b.h and a.r + a.h > b.r end
function Tile.free(s, taken)
	for _, o in ipairs(taken) do if Tile.hit(s, o) then return false end end
	return true
end
function Tile.same(a, b) return a ~= nil and b ~= nil and a.c == b.c and a.r == b.r and a.w == b.w and a.h == b.h end
function Tile.here(T, c) return c.n == T.n and c.k == T.k and c.b == T.b end -- a place in a grid like this one
function Tile.cell(T, s, old) -- a span as it is saved. nothing new: the old one stays
	if old and Tile.here(T, old) and Tile.same(s, old) then return old end
	return { c = s.c, r = s.r, w = s.w, h = s.h, n = T.n, k = T.k, b = T.b }
end
function Tile.exact(T, r) -- the fields a content lies on exactly. nil = somewhere between them
	local function find(S, n, v) for i = 0, n - 1 do if math.abs(S[i] - v) < 0.6 then return i end end return nil end
	local q, q1 = find(T.Y, T.k, r.y), find(T.Ye, T.k, r.y + r.h)
	if not q or not q1 then return nil end
	local X, Xe = Tile.cols(T, q)
	local c, c1 = find(X, T.n, r.x), find(Xe, T.n, r.x + r.w)
	local s = c and c1 and { c = c, r = q, w = c1 - c + 1, h = q1 - q + 1 }
	return s and s.w > 0 and s.h > 0 and Tile.ok(T, s) and Tile.cell(T, s) or nil
end
function Tile.read(v) -- from the file
	if type(v) ~= "table" then return nil end
	for _, k in ipairs({ "c", "r", "w", "h", "n", "k" }) do if type(v[k]) ~= "number" or v[k] % 1 ~= 0 then return nil end end
	if v.w < 1 or v.h < 1 or v.c < 0 or v.r < 0 or v.c + v.w > v.n or v.r + v.h > v.k then return nil end
	local b = type(v.b) == "number" and v.b % 1 == 0 and v.b >= 0 and v.b < v.k and v.k > 1 and v.b or nil
	return { c = v.c, r = v.r, w = v.w, h = v.h, n = v.n, k = v.k, b = b }
end
function Tile.sized(id) -- an arrangement that chooses the sizes itself
	local lay = id and MON_LAYOUT[id]
	return lay ~= nil and (lay.size or lay.small or lay.rects) ~= nil
end
function Tile.part(at, len, all) return all > len and math.clamp(at / (all - len), 0, 1) or 0.5 end -- 0 = at the left / upper edge, 1 = at the other one. with another size or another screen it stays at its edge
function Tile.parts(T, r) -- the same for a rectangle on the screen, across and down
	local a, z = T.Y[T.lo], T.Ye[T.lo + T.K - 1]
	return Tile.part(r.x - T.X[0], r.w, T.Xe[T.n - 1] - T.X[0]), Tile.part(r.y - a, r.h, z - a)
end
function Tile.frac(T, c) -- and for a place, also one from another grid. third: it lies in the row of the bar
	local n, k, b = c.n or T.n, c.k or T.k, T.b
	if c.n then b = c.b end
	local own = b ~= nil and (b == 0 or b == k - 1)
	if own and c.r <= b and c.r + c.h > b then return Tile.part(c.c, c.w, n), b == 0 and 0 or 1, c.h == 1 end
	return Tile.part(c.c, c.w, n), Tile.part(c.r - (own and b == 0 and 1 or 0), c.h, own and k - 1 or k), false
end
function Tile.home(T, fx, fy, w, h, bar) -- column and row for w x h that belongs there, with parts of a field
	if bar and T.own and h == 1 then return fx * (T.n - w), T.b end
	return fx * (T.n - w), T.lo + fy * (T.K - h)
end
function Tile.fit(T, c, w, h) -- a saved place in the grid of right now
	w, h = math.min(w or c.w, T.n), math.min(h or c.h, T.K)
	local fx, fy, bar = Tile.frac(T, c)
	local x, y = Tile.home(T, fx, fy, w, h, bar)
	return { c = math.floor(x + 0.5), r = math.floor(y + 0.5), w = w, h = h }
end

-- the nearest free fields for w x h around the point x, y: column, row, how far away (px, squared). nil = none.
-- soft: better not on these (cost for each field), unless it belongs exactly there. always: not even then.
-- where: true = it belongs into the row of the bar, nil = it does not: there only when nothing else is near. "bar" / "rest" = only there, nowhere there
function Tile.near(T, x, y, w, h, taken, soft, always, where)
	local best, bc, br = math.huge, nil, nil
	for r = 0, T.k - h do
		local row = T.own and r <= T.b and r + h > T.b
		local dy = (T.Y[r] - y) ^ 2 + (row and where == nil and 1600 or 0)
		if dy < best and not (row and (h > 1 or where == "rest")) and (row or where ~= "bar") then
			local X = row and T.B or T.X
			for c = 0, T.n - w do
				local d = dy + (X[c] - x) ^ 2
				if d < best then
					for _, o in ipairs(taken) do
						if c < o.c + o.w and c + w > o.c and r < o.r + o.h and r + h > o.r then
							d = math.huge
							break
						end
					end
					if soft and d < best and (d > 1 or always) then
						for _, o in ipairs(soft) do
							local a, b = math.min(c + w, o.c + o.w) - math.max(c, o.c), math.min(r + h, o.r + o.h) - math.max(r, o.r)
							if a > 0 and b > 0 then d += o.cost * a * b end
						end
					end
					if d < best then best, bc, br = d, c, r end
				end
			end
		end
	end
	return bc, br, best
end

-- a place for everyone in `list` in size number i, as close as possible to where he belongs. several orders, the shortest ways win. nil = no room
function Tile.place(T, list, i, taken, soft)
	local covered, room = {}, T.n * T.k
	for _, o in ipairs(taken) do
		for c = o.c, o.c + o.w - 1 do
			for r = o.r, o.r + o.h - 1 do
				if not covered[r * T.n + c] then covered[r * T.n + c], room = true, room - 1 end
			end
		end
	end
	for _, e in ipairs(list) do room -= e.sizes[i][1] * e.sizes[i][2] end
	if room < 0 then return nil end
	local best, low = nil, math.huge
	local function try(order) -- nil = everyone has one, a number = this one found none
		local out, sum, t = {}, 0, table.clone(taken)
		for at, e in ipairs(order) do
			local w, h = e.sizes[i][1], e.sizes[i][2]
			local x, y = Tile.xy(T, Tile.home(T, e.fx, e.fy, w, h, e.bar))
			local c, r, d = Tile.near(T, x, y, w, h, t, soft, e.new, e.bar and h == 1 or nil)
			if not c then return at end
			local s = { c = c, r = r, w = w, h = h }
			out[e], t[#t + 1] = s, s
			sum += math.sqrt(d)
		end
		if sum < low - 0.01 then best, low = out, sum end
		return nil
	end
	local order = table.clone(list)
	for _ = 1, #list + 2 do -- whoever finds none chooses first the next time
		local bad = try(order)
		if not bad then break end
		table.insert(order, 1, table.remove(order, bad))
	end
	if #list == 1 then return best end
	local rank = {}
	for k, e in ipairs(list) do rank[e] = k end
	order = table.clone(list)
	table.sort(order, function(a, b) -- the big ones first
		local x, y = a.sizes[i][1] * a.sizes[i][2], b.sizes[i][1] * b.sizes[i][2]
		if x ~= y then return x > y end
		return rank[a] < rank[b]
	end)
	try(order)
	for k = 2, #list <= 8 and #list or 0 do -- each one as the first
		order = table.clone(list)
		table.insert(order, 1, table.remove(order, k))
		try(order)
	end
	return best
end

-- the last try before they lie on each other: as small as they get, field by field from the upper left corner, one step back when it does not work out.
-- it gives up after 1000 steps, so it never takes long. nil = no room, or not found in time
function Tile.fill(T, list, fixed)
	local i, on, room = #list[1].sizes, {}, T.n * T.k
	local out, used, steps = {}, {}, 0
	for _, o in ipairs(fixed) do
		for c = o.c, o.c + o.w - 1 do
			for r = o.r, o.r + o.h - 1 do
				if not on[r * T.n + c] then on[r * T.n + c], room = true, room - 1 end
			end
		end
	end
	for _, e in ipairs(list) do room -= e.sizes[i][1] * e.sizes[i][2] end
	if room < 0 then return nil end
	local function each(c, r, z, fn) for y = r, r + z[2] - 1 do for x = c, c + z[1] - 1 do fn(y * T.n + x) end end end
	local function go(at, left, waste) -- waste = as many fields may stay empty
		if left == 0 then return true end
		steps += 1
		while on[at] do at += 1 end
		if at >= T.n * T.k or steps > 1000 then return false end
		local c, r, tried = at % T.n, at // T.n, {}
		for _, e in ipairs(list) do
			local z = e.sizes[i]
			if not used[e] and not tried[z[1] * 100 + z[2]] and Tile.ok(T, { c = c, r = r, w = z[1], h = z[2] }) then
				tried[z[1] * 100 + z[2]] = true
				local free = true
				each(c, r, z, function(k) free = free and not on[k] end)
				if free then
					each(c, r, z, function(k) on[k] = true end)
					used[e], out[e] = true, { c = c, r = r, w = z[1], h = z[2] }
					if go(at + 1, left - 1, waste) then return true end
					each(c, r, z, function(k) on[k] = nil end)
					used[e] = nil
				end
			end
		end
		if waste == 0 then return false end
		on[at] = true
		local ok = go(at + 1, left, waste - 1)
		on[at] = nil
		return ok
	end
	return go(0, #list, room) and out or nil
end

-- places for all of them: sets e.s. who comes first in the list matters most. e: fx, fy = where it belongs (see Tile.part), sizes = the size it has and
-- the steps down when there is no room, W, H = the size you chose, bar = in the row of the bar, pin = exactly there, new = no place yet, late = 1: a guest,
-- 2: new. block = taken anyway.
-- who can stay where he belongs stays, the others take the nearest free fields. no room: all of them move a little, then the ones without a place get
-- smaller, then everyone (alike: everyone at once). whoever had to get smaller takes the free fields around him. result: false = some lie on each other
function Tile.solve(T, list, block, soft, alike)
	local fixed, loose = table.clone(block), {}
	local function home(e, any) -- any = one without fields of its own (or from another screen) does not go onto the jump button by itself
		local w, h = e.sizes[1][1], e.sizes[1][2]
		local c, r = Tile.home(T, e.fx, e.fy, w, h, e.bar)
		local s = { c = math.floor(c + 0.5), r = math.floor(r + 0.5), w = w, h = h }
		if any and (e.new or math.abs(s.c - c) + math.abs(s.r - r) > 0.01) then
			for _, o in ipairs(soft) do if o.cost > 1e5 and Tile.hit(s, o) then return nil end end
		end
		return s
	end
	for _, e in ipairs(list) do e.s = nil end
	for _, wish in ipairs({ false, true }) do -- a locked one that just got another size comes last: it does not push the other locked ones away
		for _, e in ipairs(list) do
			local s = e.pin and (e.wish == true) == wish and home(e)
			if s and Tile.free(s, fixed) then e.s, fixed[#fixed + 1] = s, s end
		end
	end
	for _, e in ipairs(list) do if not e.s then loose[#loose + 1] = e end end
	local function grow() -- whoever had to get smaller takes the free fields around him, up to the size you chose
		for _, e in ipairs(list) do
			if e.s and (e.s.w < e.W or e.s.h < e.H) then
				local all = table.clone(block)
				for _, o in ipairs(list) do if o ~= e and o.s then all[#all + 1] = o.s end end
				for _, o in ipairs(soft) do if o.cost > 1e5 and not Tile.hit(e.s, o) then all[#all + 1] = o end end
				repeat
					local was = e.s
					for _, d in ipairs({ { 0, 0, 1, 0 }, { -1, 0, 1, 0 }, { 0, 0, 0, 1 }, { 0, -1, 0, 1 } }) do
						local s = { c = e.s.c + d[1], r = e.s.r + d[2], w = e.s.w + d[3], h = e.s.h + d[4] }
						local ok = (d[3] == 0 or s.w <= e.W) and (d[4] == 0 or s.h <= e.H) and Tile.ok(T, s)
						if ok and Tile.free(s, all) then e.s = s end
					end
				until e.s == was
			end
		end
	end
	local pinned, taken, movers = {}, nil, nil
	for _, e in ipairs(list) do pinned[e] = e.s end
	local function start(big) -- big: the ones at home have the size you chose before the others look for a place, not only what is left of it
		taken, movers = table.clone(fixed), {}
		for _, e in ipairs(list) do e.s = pinned[e] end
		for pass = 0, 2 do
			for _, e in ipairs(loose) do
				if (e.late or 0) == pass then
					local s = home(e, true)
					if s and Tile.free(s, taken) then e.s, taken[#taken + 1] = s, s else movers[#movers + 1] = e end
				end
			end
			if big and pass < 2 then
				grow()
				taken = table.clone(block)
				for _, e in ipairs(list) do if e.s then taken[#taken + 1] = e.s end end
			end
		end
		return #movers == 0 and {} or Tile.place(T, movers, 1, taken, soft)
	end
	local got = start(true) or start(false)
	local who = movers
	if not got then who, got = loose, Tile.place(T, loose, 1, fixed, soft) end
	local function smaller(l, last, on)
		for i = 2, last do
			local new = false
			for _, e in ipairs(l) do new = new or e.sizes[i][1] ~= e.sizes[i - 1][1] or e.sizes[i][2] ~= e.sizes[i - 1][2] end
			local out = new and Tile.place(T, l, i, on, soft)
			if out then return l, out end
		end
		return l, nil
	end
	if not got and not alike then who, got = smaller(movers, 5, taken) end -- 5 = "small"
	if not got then who, got = smaller(loose, #list[1].sizes, fixed) end
	if not got then who, got = loose, Tile.fill(T, loose, fixed) end
	if not got then -- far too many: as small as they get, on each other as little as possible
		local on = {}
		local function add(s, cost) on[#on + 1] = { c = s.c, r = s.r, w = s.w, h = s.h, cost = cost } end
		for _, o in ipairs(fixed) do add(o, 1e8) end
		for _, e in ipairs(loose) do
			local z = e.sizes[#e.sizes]
			local x, y = Tile.xy(T, Tile.home(T, e.fx, e.fy, z[1], z[2], e.bar))
			local c, r = Tile.near(T, x, y, z[1], z[2], {}, on, true, e.bar and z[2] == 1 or nil)
			e.s = { c = c, r = r, w = z[1], h = z[2] }
			add(e.s, 1e7)
		end
		return false
	end
	for _, e in ipairs(who) do e.s = got[e] end
	grow()
	return true
end

-- a monitor (or a stand-in) for Tile.solve. c = its place. how: "size" = the size you chose, not the one it has there. "cell" = exactly the one it has there
function RailUI:_tileEntry(T, m, c, how)
	local want = Vector2.new(m.WantW, m.WantH)
	local W, H, lw, lh = Tile.count(T, m, want.X, want.Y)
	local e = { m = m, W = W, H = H, pin = m.Mode == "lock", new = c == nil, late = m.Cell and 0 or c and 1 or 2 }
	local w, h = W, H
	if c then
		e.fx, e.fy, e.bar = Tile.frac(T, c)
		if how == "cell" then
			w, h = math.clamp(c.w, 1, T.n), math.clamp(c.h, 1, T.K)
			e.W, e.H = w, h
		elseif how ~= "size" then
			w, h = math.clamp(c.w, lw, W), math.clamp(c.h, lh, H)
			if e.pin then e.W, e.H = w, h end -- a locked one stays as big as it is, also when there is more room now
		end
	end
	e.sizes = { { w, h } }
	for i = 2, #MON_FITS do
		local a, b = self:_monShrunk(m, want, MON_FITS[i])
		a, b = Tile.count(T, m, a, b)
		e.sizes[i] = { math.min(a, w), math.min(b, h) }
	end
	e.sizes[#e.sizes + 1] = { math.min(lw, w), math.min(lh, h) }
	return e
end

-- the fields nobody lies on: the bar, the buttons of Roblox and of the hub. they count when they stay like that for a moment: not what only passes by,
-- not the bar while it is in your hand. result: spans, a name for them, true = nothing moves. now: the ones of this moment, for a picture
function RailUI:_tileBlocks(T, now, bar)
	local out, key = {}, {}
	local function add(r, d)
		local s = d == nil and r or Tile.on(T, r, d)
		if s then out[#out + 1], key[#key + 1] = s, s.c * 1e6 + s.r * 1e4 + s.w * 100 + s.h end
	end
	local d = math.min(5, T.gap / 2)
	if T.own then
		for _, s in ipairs(T.shut) do add(s) end
		if not now and self:_barSlim() then -- wide for a moment, because you search
			local s = Tile.on(T, self:_barRest(), d, true)
			if s then add(s) end
		end
	elseif self.Bar then add(bar or self:_barRest(), d) end
	for _, r in ipairs(self:_monButtons()) do add(r, r.y <= 0 and 0 or d) end -- the ones at the top have their own margin
	if now then return out end
	key = table.concat(key, " ")
	local B = self._tileBlock
	if not B or B.T ~= T then
		B = { T = T, key = key, list = out }
		self._tileBlock = B
	elseif B.key == key then
		B.new = nil
	elseif B.new ~= key then
		B.new, B.at = key, os.clock()
	elseif not self._dragging and os.clock() - B.at > 0.12 then
		B.key, B.list, B.new = key, out, nil
	end
	return B.list, B.key, B.new == nil and self._tileNext == nil and not self._dragging
end
function RailUI:_tileSoft(T) -- better not on these: the jump button, your character
	local out, sc = {}, self:_screen()
	local function add(r, cost)
		local s = r and Tile.on(T, r, 0)
		if s then
			s.cost = cost
			out[#out + 1] = s
		end
	end
	add(self:_monJump(), 1e6)
	add({ x = sc.X / 2 - 55, y = sc.Y / 2 - 65, w = 110, h = 130 }, 1e4)
	return out
end

-- an arrangement in the grid: worked out like without it, only that everyone is as big as his fields. then he takes the fields that are closest to it.
-- list = monitors or stand-ins in their order. result: a span for each
function RailUI:_tilePlan(T, lay, list, bar)
	local copies, es = {}, {}
	local function size(w, h) return Vector2.new(w * T.px - T.gap + 2 * MON_PAD, h * T.py - T.gap + MON_HEAD + 6 + MON_PAD) end
	for i, m in ipairs(list) do
		local sizes = {}
		for _, k in ipairs({ "S", "M", "L" }) do
			local s = self:_monSizeOf(m, k)
			sizes[k] = size(Tile.count(T, m, s.X, s.Y))
		end
		local w, h, lw, lh = Tile.count(T, m, m.WantW, m.WantH)
		local want, least = size(w, h), size(lw, lh)
		copies[i] = {
			Id = m.Id, Def = setmetatable({ Sizes = sizes }, { __index = m.Def }), Full = true, Kind = 5, BarSide = "Auto", Frac = { x = 0.5, y = 0.5 },
			W = want.X, H = want.Y, WantW = want.X, WantH = want.Y, MinW = least.X, MinH = least.Y,
		}
	end
	local got = self:_monSolveAll({ { list = copies, side = {}, layout = lay } }, { bar = bar, hidden = false, soft = self:_monSoft({}, lay), gap = T.gap })[1]
	for i, m in ipairs(list) do
		local o = got[i]
		local r = Tile.inside(o.w, o.h, o.p)
		local w, h, lw, lh = Tile.count(T, m, math.floor((r.w + T.gap) / T.px * T.qx + 0.5) - MON_GAP + 2 * MON_PAD, math.floor((r.h + T.gap) / T.py * T.qy + 0.5) - MON_GAP + MON_HEAD + 6 + MON_PAD)
		local c, q = Tile.col(T, nil, r.x), Tile.row(T, r.y)
		if lay.rects then -- side by side: from line to line, so that nothing stays empty between them
			c, q = math.floor(c + 0.5), math.floor(q + 0.5)
			w = math.clamp(math.floor(Tile.col(T, nil, r.x + r.w + T.gap) + 0.5) - c, lw, T.n)
			h = math.clamp(math.floor(Tile.row(T, r.y + r.h + T.gap) + 0.5) - q, lh, T.K)
		end
		local e = { fx = Tile.part(c, w, T.n), fy = Tile.part(q - T.lo, h, T.K), W = w, H = h, sizes = { { w, h } }, new = not lay.rects } -- new: rather beside the jump button
		for j = 2, #MON_FITS do e.sizes[j] = { math.max(math.floor(w * MON_FITS[j] + 0.5), math.min(lw, w)), math.max(math.floor(h * MON_FITS[j] + 0.5), math.min(lh, h)) } end
		e.sizes[#e.sizes + 1] = { math.min(lw, w), math.min(lh, h) }
		es[i] = e
	end
	if #es > 0 then Tile.solve(T, es, self:_tileBlocks(T, true, bar), self:_tileSoft(T), true) end
	local out = {}
	for i, e in ipairs(es) do out[i] = e.s end
	return out
end

-- from now on only the content of a monitor counts (on), or the whole frame again
function RailUI:_tileSet(m, on)
	if (m.Tile == true) == on then return end
	m.Tile, m.Head, m.HeadNew, m.Low, m.HeadIn, m.HeadOver, m.HeadFix = on, nil, nil, nil, nil, nil, nil
	m.MinW, m.MinH = Tile.least(m.Def, on)
	if not on then
		m.WantW, m.WantH = math.max(m.WantW, m.MinW), math.max(m.WantH, m.MinH)
		m.W, m.H = math.max(m.W, m.MinW), math.max(m.H, m.MinH)
		if m.Full and not m.WantFull then self:_monSetFull(m, false, true) end
	end
	self:_monSized(m)
end

-- without a cell: where it would like to be, as parts of the grid. that is its free place (m.Frac), so it is saved like that
function RailUI:_tileFrom(T, m)
	local f = { W = m.WantW, H = m.WantH, Frac = m.Frac }
	local r = Tile.inside(f.W, f.H, self:_monFreePos(f))
	return Tile.parts(T, r)
end
function RailUI:_tileEnter(m) -- in the grid nothing hangs on the bar or beside a toggle: it is a free one that would like to be there
	if m.Docked or m.BarDocked or m.BarLock or m.Out or not m.Placed then
		local p = m.BarLock and self:_monLockTarget(m) or m.BarDocked and self:_monBarTarget(m) or m.Docked and self:_monDockTarget(m)
		if p and not m.Cell then self:_monSetFrac(m, p) end
		m.Docked, m.BarDocked, m.BarLock, m.Out, m.Placed, m.LockSide = false, false, false, false, true, nil
		if m.LockEl then m.LockEl.Value = false end
		self:_monRefreshHandle(m)
		self:_monStore(m)
	end
	self:_tileSet(m, true)
end

function RailUI:_tileShow(T, list, hold) -- everyone glides to his fields. hold = it is under your finger: it stays there and keeps its size
	self._tileShown = T -- m.Spot are fields of this one
	for _, e in ipairs(list) do
		local m = e.m
		local p, w, h = Tile.frame(T, e.s)
		m.Spot, m.Pack, m.PackRel, m.Jump = e.s, p, nil, nil
		m.NewOn = not m.Cell and (m.NewOn or T) or nil
		if m.Cell then m.Guest = nil end
		if m ~= hold and (m.W ~= w or m.H ~= h) then
			m.W, m.H = w, h
			self:_monSized(m, m.Cur and not self._noIntro and 0.3 or nil)
		end
	end
end
-- the fields of those that are only switched off: they come back to them
function RailUI:_tileGone(T, own)
	for _, d in ipairs(self:_monEntries()) do
		local m, st = self:GetMonitor(d.Id), self.MonState[d.Id]
		local c = m and (not m.Frame or m.Closing) and m.Cell or not m and type(st) == "table" and Tile.read(st.cell) or nil
		if c and Tile.here(T, c) then own[#own + 1] = c end
	end
	return own
end
-- everyone belongs to where he is right now. mine = the ones you have just moved or sized: then the others still belong to their own fields, also when they
-- are not there because the bar or a button is in the way or the screen is another one, unless somebody else lives there now. and whoever is only a guest in
-- the fields of one that is switched off stays a guest
function RailUI:_tileKeep(mine)
	if self._tileShown ~= self:_tiles() then self:_tilePack(true) end -- first everyone gets his fields on this screen
	local T, lay = self:_tiles(), self.MonLayout
	local list, away, sized = {}, {}, Tile.sized(lay)
	local function keep(m)
		away[m], m.Cell, m.Guest = nil, Tile.cell(T, m.Spot, m.Cell), nil
		if sized then
			m.WantW, m.WantH = Tile.want(T, m.Spot)
			m.OwnW, m.OwnH, m.SizeKey = m.WantW, m.WantH, "own"
		end
		self:_monStore(m)
	end
	for _, m in ipairs(self._mons) do if m.Spot and m.Frame and not m.Closing then list[#list + 1] = m end end
	local gone = self:_tileGone(T, {})
	for _, m in ipairs(list) do
		if mine and not mine[m] and not lay and (m.Cell or not Tile.free(m.Spot, gone)) then away[m] = true else keep(m) end
	end
	self.MonLayout = nil
	-- worked out from there everyone has to be exactly where he is now. otherwise somebody would move as soon as you let go, or after a new start. so whoever
	-- would be somewhere else belongs here from now on, one after the other: often the next ones are right then
	local block, soft = self:_tileBlocks(T), self:_tileSoft(T)
	while next(away) do
		local who, wrong = nil, false
		for _, m in ipairs(list) do
			local c = away[m] and m.Cell
			if c and Tile.here(T, c) then
				for _, o in ipairs(list) do if o ~= m and not away[o] and Tile.hit(c, o.Cell) then who = who or m end end
			end
		end
		if not who then
			for _, e in ipairs(self:_tileWork(T, list, block, soft)) do
				if not Tile.same(e.s, e.m.Spot) then
					wrong = true
					who = who or away[e.m] and e.m
				end
			end
			if not wrong then break end
		end
		for _, m in ipairs(list) do who = who or away[m] and m end
		keep(who)
	end
	self:_saveSoon()
end

-- everyone in the grid gets his fields: m.Spot, m.Pack. works only when something changed
function RailUI:_tilePack(force)
	local T, list = self:_tiles(true), {}
	for i, m in ipairs(self._mons) do
		m.Kind = nil
		if m.Frame and not m.Closing then
			m.Kind, m.Index = 7, i
			list[#list + 1] = m
		end
	end
	self._crowd, self._crowdWho, self._packSig, self._packCalm = nil, nil, nil, nil
	local h = self._tileHand
	if h then
		if self:_tileHeld(h, T, list) then
			if h.r and h.block ~= self:_tileBlocks(T) then -- the bar or a button is somewhere else now
				local s = self:_tileHover(h.m, h.r, h.size, h.tab)
				if s and h.m.GhostTarget then self:_tileGhost(h.m, s) end
			end
			if h.list and not h.shown and os.clock() - h.at > 0.12 then -- it stays over these fields: the others make room
				h.shown = true
				self:_tileShow(T, h.list, not h.tab and h.m or nil)
			end
			return
		end
		self:_tileLetGo()
	end
	if #list == 0 then return end
	local block, key, calm = self:_tileBlocks(T)
	local soft, wish = self:_tileSoft(T), self._tileWish
	local lay, slim = self.MonLayout and MON_LAYOUT[self.MonLayout] or nil, self:_barSlim()
	local ready = calm
	calm = calm and slim == nil -- the bar is not wide for a moment only

	-- the same as last time: nothing to do
	local sig, n, same = self._tileSig, 0, force ~= true and not wish
	if not sig then
		sig = {}
		self._tileSig = sig
	end
	local function note(v)
		n += 1
		if sig[n] ~= v then sig[n], same = v, false end
	end
	note(T)
	note(key)
	note(lay or false)
	if lay then -- it follows the bar, but not while that is in your hand or wide for a moment only
		if ready or not self._tileBar then self._tileBar = slim or self:_barRest() end -- together with the fields it lies on: everyone glides once
		for _, k in ipairs({ "x", "y", "w", "h" }) do note(math.floor(self._tileBar[k] + 0.5)) end
	else
		note(calm)
	end
	for _, o in ipairs(soft) do note(o.c * 1e6 + o.r * 1e4 + o.w * 100 + o.h) end
	for _, m in ipairs(list) do
		note(m)
		note(m.WantW)
		note(m.WantH)
		note(m.Mode == "lock")
		note(m.Since or 0)
		note(self:_monRank(m))
		note(not lay and m.Cell or false)
		if not m.Pack then same = false end
	end
	if sig.n ~= n then sig.n, same = n, false end
	if same then
		if self._tileNew and calm and os.clock() - self._tileNew > 2.5 then self:_tileOwn(T, list, block, soft) end
		return
	end
	self._tileWish, self._tileNew = nil, nil

	if lay then -- an arrangement gives everyone his place
		local order = table.clone(list)
		table.sort(order, function(a, b)
			local x, y = self:_monRank(a), self:_monRank(b)
			if x ~= y then return x < y end
			return a.Index < b.Index
		end)
		for i, s in ipairs(self:_tilePlan(T, lay, order, self._tileBar)) do
			local m = order[i]
			local c = Tile.cell(T, s, m.Cell)
			if c ~= m.Cell then
				m.Cell = c
				self:_monStore(m)
				self:_saveSoon()
			end
		end
	end
	local rank = self:_tileOrder(T, list)
	for _, m in ipairs(list) do
		self:_tileEnter(m)
		if m.Cell and rank[m] == 2 then -- somebody else lives there now: it only would like to be there
			local p, w, h = Tile.frame(T, m.Cell)
			local f = { W = w, H = h }
			self:_monSetFrac(f, p)
			m.Frac, m.Cell = f.Frac, nil
			self:_monStore(m)
		end
	end
	self:_tileShow(T, self:_tileWork(T, list, block, soft, lay, wish))
	if lay then return end
	if wish then self:_tileKeep(wish) end
	for _, m in ipairs(list) do if not m.Cell then self._tileNew = os.clock() end end
end
function RailUI:_tileWork(T, list, block, soft, lay, wish) -- a list of { m, s = its fields }. wish = these just got another size: they choose first
	self:_tileOrder(T, list)
	local es, rest, new = {}, {}, 0
	for _, m in ipairs(list) do
		local wished = wish ~= nil and wish[m] == true
		local e = self:_tileEntry(T, m, m.Cell or m.Guest, lay and "cell" or wished and "size" or nil)
		if e.new then e.fx, e.fy = self:_tileFrom(T, m) end
		if wished then e.late, e.wish = 0, true end
		if e.new or wished then new += 1 end
		table.insert(wished and es or rest, e)
	end
	table.move(rest, 1, #rest, #es + 1, es)
	Tile.solve(T, es, block, soft, lay ~= nil or new > 1)
	return es
end

-- new ones have been there for a moment and nobody else came: the place they found is their own now. not at once: after a new start the others are only
-- just coming back. not where one belongs that is switched off: then they are guests (m.Guest). only if nobody has to move because of it, and only on the
-- screen where they appeared: a phone that is turned for a moment is not where they live
function RailUI:_tileOwn(T, list, block, soft)
	self._tileNew = nil
	local rank, own = self:_tileOrder(T, list)
	local there, was, ok = table.clone(own), {}, true
	self:_tileGone(T, own)
	for _, m in ipairs(list) do
		local on = m.Guest or m.NewOn or T
		if rank[m] == 2 and m.Spot and Tile.here(T, on) then
			local c = Tile.cell(T, m.Spot)
			if Tile.free(c, own) then
				was[m], m.Cell, own[#own + 1] = m.Guest or false, c, c
			elseif not m.Guest or not Tile.free(m.Guest, there) then
				was[m], m.Guest = m.Guest or false, c
			end
		elseif rank[m] == 2 and not m.Guest then -- another screen since it appeared. half a minute like that: this is the one it lives on
			m.NewOn, self._tileNew = T, os.clock() + 27.5
		end
	end
	if next(was) == nil then return end
	for _, e in ipairs(self:_tileWork(T, list, block, soft)) do ok = ok and Tile.same(e.s, e.m.Spot) end
	for m, guest in pairs(was) do
		if not ok then m.Cell, m.Guest = nil, guest or nil elseif m.Cell then m.Guest = nil end
		self:_monStore(m)
	end
	self:_saveSoon()
end

-- who chooses first: the locked ones, then in the order of the tab. always the same, also after a new start: so everyone finds his fields again.
-- result: 2 = has no place yet, or one that somebody took while it was off: comes last. 1 = has one, but from a screen of another size. and all places
-- that belong to somebody
function RailUI:_tileOrder(T, list)
	local own, rank = {}, {}
	local function by(key)
		table.sort(list, function(a, b)
			if (a.Mode == "lock") ~= (b.Mode == "lock") then return a.Mode == "lock" end
			local x, y = rank[a] or 0, rank[b] or 0
			if x == y then x, y = key(a), key(b) end
			if x ~= y then return x < y end
			return a.Index < b.Index
		end)
	end
	by(function(m) return m.Since or 0 end) -- of two with the same place it belongs to the one that was there first
	for _, m in ipairs(list) do
		local c = m.Cell
		local here = c ~= nil and Tile.here(T, c)
		rank[m] = (not c or here and not Tile.free(c, own)) and 2 or here and 0 or 1
		if rank[m] == 0 then own[#own + 1] = c end
	end
	by(function(m) return self:_monRank(m) end)
	return rank, own
end

-- another size in the grid: the others make room for it (_tilePack)
function RailUI:_tileResize(m)
	if m.Frame and not m.Closing then
		self._tileWish = self._tileWish or {}
		self._tileWish[m] = true
	elseif m.Cell then
		local T = self:_tiles()
		local w, h = Tile.count(T, m, m.WantW, m.WantH)
		m.Cell = Tile.cell(T, Tile.fit(T, m.Cell, w, h))
	end
end
function RailUI:_tileTo(m, p) -- to the bar, to its toggle: in the grid it only goes there once
	if not p or not m.Spot or not m.Frame or m.Closing then return end
	if self.MonLayout then self:_tileKeep() end
	local T, r = self:_tiles(), Tile.inside(m.W, m.H, p)
	local s = { w = m.Spot.w, h = m.Spot.h }
	s.c = math.floor(math.clamp(Tile.col(T, nil, r.x), 0, T.n - s.w) + 0.5)
	s.r = math.floor(math.clamp(Tile.row(T, r.y), T.lo, T.lo + T.K - s.h) + 0.5)
	m.Cell = Tile.cell(T, s)
	self:_tileResize(m)
end

-- a monitor in your hand, on the screen or on the small one of the tab: free under the finger. where it would land and how the others make room is worked
-- out from where everyone was when you took it: nobody runs away from it, whoever it only passes by is back where he was
function RailUI:_tileHeld(h, T, list) -- is everything like it was when you took it?
	local ok = h.T == T and #list == h.count
	for _, o in ipairs(list) do ok = ok and h.from[o] ~= nil end
	return ok and self:_tileHolds(h)
end
function RailUI:_tileHolds(h) -- is it still in your hand?
	if not h.tab then return h.m.Drag ~= nil or h.m.Resize ~= nil end
	local P = self.Main and self.Main.Mon
	return P ~= nil and P.Drag ~= nil and P.Drag.m == h.m
end
function RailUI:_tileLetGo() -- nothing is in your hand any more, everyone goes back to his fields
	local h = self._tileHand
	self._tileHand, self._tileSig = nil, nil
	if h and h.m.GhostTarget then self:_monHideGhost(h.m) end
end
function RailUI:_tileHover(m, r, size, tab) -- r = its content right under the finger. size: the corner is in your hand. result: the fields it gets
	local T, h = self:_tiles(), self._tileHand
	local block = self:_tileBlocks(T)
	if h and h.m ~= m and self:_tileHolds(h) then return nil end -- one in each hand: one after the other
	if not h or h.m ~= m or h.T ~= T then
		if not m.Spot or m.Closing or self._tileShown ~= T then return nil end
		h = { m = m, size = size, tab = tab, T = T, from = {}, count = 0, to = m.Spot, box = m.Spot, block = block }
		for _, o in ipairs(self._mons) do if o.Frame and not o.Closing and o.Spot then h.from[o], h.count = o.Spot, h.count + 1 end end
		self._tileHand = h
	end
	local f, now, to, other = h.from[m], h.to, nil, h.block ~= block -- other: something else is in the way than before
	h.r, h.block = r, block
	if other then h.no = nil end
	local fixed = table.clone(block)
	for o, s in pairs(h.from) do if o ~= m and o.Mode == "lock" then fixed[#fixed + 1] = s end end
	if size then
		local function pick(v, at) return math.abs(v - at) < 0.62 and at or math.floor(v + 0.5) end -- it does not jump to and fro on the line between two fields
		local _, _, lw, lh = Tile.count(T, m, m.WantW, m.WantH)
		local b = Tile.box(T, f)
		local tall = T.own and f.r == T.b and 1 or Tile.row(T, b.y + r.h + T.gap) - f.r
		local w, k = math.clamp(pick(Tile.col(T, f.r, b.x + r.w + T.gap) - f.c, now.w), lw, math.max(T.n - f.c, lw)), math.clamp(pick(tall, now.h), lh, math.max(T.k - f.r, lh))
		for a = lw, w do
			for b = lh, k do -- as far as nothing is in the way that cannot move
				local s = { c = f.c, r = f.r, w = a, h = b }
				if (not to or a * b > to.w * to.h) and Tile.ok(T, s) and Tile.free(s, fixed) then to = s end
			end
		end
	else
		local function gone(s) -- how far its content is away from there
			local b = Tile.box(T, s)
			return b.x - r.x, b.y - r.y
		end
		local W, H, lw, lh = Tile.count(T, m, m.WantW, m.WantH)
		local was, bar = T.own and f.r == T.b, T.own and now.r == T.b
		if T.own and lh == 1 and #self._mons > 0 then -- its upper edge (the lower one, when the bar is at the bottom) is nearer to the bar's row: one field high in there
			local over
			if T.b == 0 then over = (T.Y[0] + T.Y[1]) / 2 - r.y else over = r.y + r.h - (T.Ye[T.b - 1] + T.Ye[T.b]) / 2 end
			if over > (bar and -6 or 6) then
				for w = f.w, lw, -1 do
					local a, b, d = Tile.near(T, r.x, T.Y[T.b], w, 1, fixed, nil, nil, "bar")
					if a and d < (0.9 * T.px) ^ 2 then
						to = { c = a, r = b, w = w, h = 1 }
						if bar and now.w == w and Tile.free(now, fixed) and math.abs(gone(now)) - math.sqrt(d) < 14 then to = now end
						break
					end
				end
			end
		end
		if not to then
			local w, h = was and W or f.w, was and H or f.h -- out of the bar's row: the size you chose is back
			local x, y = 1e3, 1e3
			if not bar then x, y = gone(now) end
			if other or bar or math.abs(x) > 0.62 * T.px or math.abs(y) > 0.62 * T.py then
				local a, b, d = Tile.near(T, r.x, r.y, w, h, fixed, nil, nil, "rest")
				to = a and { c = a, r = b, w = w, h = h }
				-- over the bar two places can be about equally near: it keeps the one it has until the other one is clearly nearer
				if to and not bar and Tile.free(now, fixed) and math.sqrt(x * x + y * y) - math.sqrt(d) < 14 then to = now end
			end
		end
	end
	if not to or Tile.same(to, now) and not other or Tile.same(to, h.no) then return h.box end
	local rest, es, how = {}, {}, Tile.sized(self.MonLayout) and "cell" or nil -- the arrangement chose the sizes: everyone keeps his
	for o in pairs(h.from) do if o ~= m then rest[#rest + 1] = o end end
	self:_tileOrder(T, rest)
	local mine = self:_tileEntry(T, m, to, "cell")
	mine.pin = true
	if not size and not how then mine.W, mine.H = Tile.count(T, m, m.WantW, m.WantH) end -- more room here than where it came from
	es[1] = mine
	for i, o in ipairs(rest) do es[i + 1] = self:_tileEntry(T, o, not self.MonLayout and o.Cell or h.from[o], how) end -- as close as possible to where he belongs
	if Tile.same(to, f) then -- back where you took it: nothing has happened
		for _, e in ipairs(es) do e.s = h.from[e.m] end
	elseif not Tile.solve(T, es, block, self:_tileSoft(T)) then -- no room for the others
		h.no = to
		return h.box
	end
	h.to, h.list, h.box, h.at, h.shown, h.no = to, es, mine.s, os.clock(), false, nil
	if size and not tab then -- the size follows the finger field by field
		local _, w, k = Tile.frame(T, to)
		m.W, m.H = w, k
		self:_monSized(m, 0.16)
	end
	return h.box
end
function RailUI:_tileDrop(m) -- you let go: everyone stays like that
	local h = self._tileHand
	if h and h.m ~= m then return end -- the other hand still holds one, that one came first
	self:_tileLetGo()
	if not h or not h.list then return end
	local moved = false
	for _, e in ipairs(h.list) do moved = moved or not Tile.same(e.s, h.from[e.m]) end
	self:_tileShow(h.T, h.list)
	if not moved then return end
	m.Head, m.HeadNew = nil, nil -- its header finds its side at once
	if h.size and not Tile.same(h.to, h.from[m]) then
		m.WantW, m.WantH = Tile.want(h.T, h.to)
		m.OwnW, m.OwnH, m.SizeKey = m.WantW, m.WantH, "own"
	end
	self:_tileKeep({ [m] = true })
	self:_monTabLit()
end
function RailUI:_tileGhost(m, s) -- the outline of the fields it lands on
	local g = m.Ghost
	if not g or m.GhostTarget == s then return end
	local b = Tile.box(self:_tiles(), s)
	local to = { Position = UDim2.fromOffset(b.x, b.y), Size = UDim2.fromOffset(b.w, b.h) }
	if m.GhostTarget then
		tweenEx(g, to, 0.22)
	else
		m.GhostToken = (m.GhostToken or 0) + 1
		g.Position, g.Size, g.Visible = to.Position, to.Size, true
		tweenEx(g, to, 0.03) -- ends a glide that is still on its way
		g:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 14)
		tween(g, { BackgroundTransparency = 0.86 }, 0.18)
		tween(g:FindFirstChildOfClass("UIStroke"), { Transparency = 0.35 }, 0.18)
	end
	m.GhostTarget = s
end

-- monitors that are or were in the grid: the header lies above the content, or below it, wherever there is room. on none of the sides: it is gone, a tap
-- on the monitor brings it back for a moment. then it lies on the neighbours, or, with the bar or the edge of the screen on both sides, on its own content.
-- it only depends on what is there right now, so it is back above when the bar is somewhere else again (while the main window is open the bar counts, too: it
-- comes back). m.Head: 0 = no room, 1 = above, 2 = below. m.HeadIn = on its content, m.HeadOver = on its neighbours
function RailUI:_tileHeads()
	local any = false
	for _, m in ipairs(self._mons) do any = any or m.Tile and m.Frame ~= nil and not m.Closing end
	if not any then return end
	local sc, now, at, list = self:_screen(), os.clock(), {}, {}
	local taken = self:_monButtons()
	if self.Bar then taken[#taken + 1] = self:_barRest() end
	for _, r in ipairs(self:_monWindows()) do taken[#taken + 1] = r end
	for _, m in ipairs(self._mons) do
		if m.Frame and m.Base and not m.Closing and not m.InWay and not m.NoRoom then
			local p = m.Drag and m.Pack or m.Aside or m.Base
			local r = monSpace(m, p, m.Aside and m.AsideFlip or not m.Aside and m.BaseFlip)
			r.m, r.p, at[m] = m, p, r
			taken[#taken + 1] = r
		end
	end
	local function strip(r, low) return { x = r.x - 3, y = low and r.y + r.h or r.y - MON_HEAD - 6, w = r.w + 6, h = MON_HEAD + 6, m = r.m } end
	local function hit(s, o) return s.x < o.x + o.w - 0.5 and s.x + s.w > o.x + 0.5 and s.y < o.y + o.h - 0.5 and s.y + s.h > o.y + 0.5 end
	local function free(r, low, any) -- any: it may lie on other monitors, but its buttons can be used
		local s = strip(r, low)
		if s.y < -0.5 or s.y + s.h > sc.Y + 0.5 then return false end
		for _, o in ipairs(taken) do
			if o.m ~= r.m and not (any and o.m) and hit(s, o) then return false end
		end
		return true
	end
	for i, m in ipairs(self._mons) do
		local r = m.Tile and at[m]
		if r then
			r.i, r.n = i, m.WantFull and 0 or (free(r, false) and 1 or 0) + (free(r, true) and 1 or 0)
			list[#list + 1] = r
		end
	end
	table.sort(list, function(a, b) -- whoever has no choice first
		if a.n ~= b.n then return a.n < b.n end
		return a.i < b.i
	end)
	local inside = self.MonInside == true
	for _, r in ipairs(list) do
		local m, over = r.m, false -- over: it lies on its neighbours, above them
		if inside then m.Low = false end
		if m.WantFull then
			m.HeadFix = nil
		else
			local fix, stay = m.HeadFix == true, inside and m.H - MON_HEAD - 6 - MON_PAD >= MON_IN_H -- high enough: it stays on the upper edge of the window
			local head = not inside and (free(r, false) and 1 or free(r, true) and 2) or 0
			if not inside and m.Head and head ~= m.Head and now > (m.HeadFrom or 0) then -- not for something that only passes by
				if m.HeadNew ~= head then m.HeadNew, m.HeadAt = head, now end
				if self._dragging or now - m.HeadAt < 0.15 then head = m.Head else m.HeadNew = nil end
			else
				m.HeadNew = nil
			end
			m.Head = head
			local held, was = stay or m.Drag ~= nil or m.Resize ~= nil or m.MenuOpen == true or now < (m.HeldAt or 0) + MON_HOT, m.HeadIn == true
			local dense = m.HeadOver == true
			if head > 0 then
				m.Low, m.HeadIn = head == 2, false
				taken[#taken + 1] = strip(r, m.Low)
			elseif inside then
				if held and (m.Full or not was) then m.HeadInAt = now end
				m.Low, m.HeadIn, m.HeadFix = false, held or was, stay or nil
			elseif held then
				local up, down = free(r, false, true), free(r, true, true)
				local fine = not m.Full and m.Low ~= nil and (m.Drag ~= nil or was and not up and not down or not was and (m.Low and down or not m.Low and up))
				if not fine then -- it comes, or something else is there now
					m.HeadIn, m.HeadInAt = not up and not down, now
					if up and down then m.Low = self:_monWantFlip(m, r.p) else m.Low = down end
				end
			end
			over = head == 0 and held and not m.HeadIn
			if not m.Drag then m.HeadOver = over end -- in your hand it stays like it is
			self:_monSetFull(m, head == 0 and not held, true)
			if (was ~= (m.HeadIn == true) or dense ~= (m.HeadOver == true) or fix ~= (m.HeadFix == true)) and not m.Full then self:_monLayout(m) end
		end
		m.BaseFlip, m.AsideFlip = m.Low == true, m.Low == true
		local z = (m.Def.KeepVisible and 8 or 5) + ((over or m.Drag) and 1 or 0) -- in front of its neighbours, below the bar
		if m.Frame.ZIndex ~= z then m.Frame.ZIndex = z end
	end
end

-- a place in the grid as a free one: for the file and for your own arrangements. st.at = where it was right then, while something was in the way at home
function RailUI:_tileOut(st)
	local c = Tile.read(st.at) or Tile.read(st.cell)
	if c then
		local T = self:_tiles()
		local p, w, h = Tile.frame(T, Tile.fit(T, c))
		local f = { W = w, H = h }
		self:_monSetFrac(f, p)
		st.x, st.y, st.w, st.h, st.ow, st.oh, st.size = f.Frac.x, f.Frac.y, w, h, w, h, nil
		st.tile, st.placed, st.docked, st.bar, st.lock, st.out = true, true, false, false, false, nil
	end
	st.cell, st.at, st.guest = nil, nil, nil
	return st
end

-- on: everyone gets the fields closest to where he is, as big as fits the size you chose. off: everyone stays exactly like that and is free again
function RailUI:SetMonitorGrid(on)
	on = on == true
	if self.MonGrid == on then return end
	self:_tileLetGo()
	local P = self.Main and self.Main.Mon
	if P and P.Drag then
		P.Drag = nil
		P.Land.Visible = false
		self:_monTabHold(false)
	end
	local T, out = self:_tiles(), false
	for _, m in ipairs(self._mons) do
		if m.Drag then
			m.Drag = nil
			if m.GhostTarget then self:_monHideGhost(m) end
		end
		m.Resize = nil
		local there = m.Frame ~= nil and not m.Closing
		out = out or there and m.Out
		local s = not on and (there and m.Spot and (self._tileShown == T and m.Spot or Tile.fit(T, Tile.cell(self._tileShown, m.Spot))) or m.Cell and Tile.fit(T, m.Cell)) or nil -- everyone stays where he is
		local still = on and there and m.Tile and m.Base and Tile.exact(T, Tile.inside(m.W, m.H, m.Base)) or nil -- off and on again: it has not moved
		if s then
			local p, w, h = Tile.frame(T, s)
			local pulled = there and (m.W ~= w or m.H ~= h) -- its corner is in your hand
			m.W, m.H, m.WantW, m.WantH, m.OwnW, m.OwnH, m.SizeKey = w, h, w, h, w, h, "own"
			if pulled then self:_monSized(m, 0.2) end
			m.Docked, m.BarDocked, m.BarLock, m.Out, m.Placed = false, false, false, false, true
			self:_tileSet(m, true)
			m.MinW, m.MinH = math.min(m.MinW, w), math.min(m.MinH, h) -- in the row of the bar it may be lower than otherwise
			self:_monSetFrac(m, p)
			if there then m.Base = p end
			m.DropAt = os.clock()
		elseif on and there and m.Base then -- from here it looks for its fields
			local f = { W = m.WantW, H = m.WantH }
			self:_monSetFrac(f, m.Base)
			m.Frac, m.Docked, m.BarDocked, m.BarLock, m.Placed = f.Frac, false, false, false, true
			if still then
				m.WantW, m.WantH = Tile.want(T, still)
				m.OwnW, m.OwnH, m.SizeKey = m.WantW, m.WantH, "own"
			end
		end
		m.Cell, m.Guest, m.Spot, m.NewOn, m.Pack, m.PackRel, m.Kind, m.Around, m.SettleKey, m.Again = nil, still, nil, nil, nil, nil, nil, nil, nil, nil
		if m.GridEl then m.GridEl.Value = on end
		if m.LockEl and not m.BarLock then m.LockEl.Value = false end
		self:_monRefreshHandle(m)
	end
	self.MonGrid = on
	if not on or out then self.MonLayout = nil end -- one of them had left the arrangement: then the places of right now count
	for id, st in pairs(self.MonState) do
		if type(st) == "table" and not self:GetMonitor(id) then if on then st.cell, st.guest = nil, nil else self:_tileOut(st) end end
	end
	for _, m in ipairs(self._mons) do self:_monStore(m) end
	self._tileSig, self._tileWish, self._tileNew, self._tileBlock, self._tileBar, self._crowd, self._packSig = nil, nil, nil, nil, nil, nil, nil
	self:_saveSoon()
	self:_monTabRefresh()
	if self._monMenu then self:_refreshMonMenu() end
end
function RailUI:GetMonitorGrid() return self.MonGrid == true end
-- px between two monitors in the grid, and between them and the bar. everyone keeps his fields, only the space between them changes
function RailUI:SetMonitorGap(px)
	px = math.clamp(math.floor((tonumber(px) or MON_GAP) + 0.5), 0, MON_GAP_MAX)
	if self.MonGap == px then return end
	self.MonGap = px
	for _, m in ipairs(self._mons) do if m.Frame then self:_monLayout(m) end end -- the glass stays inside of it
	self:_saveSoon()
end
function RailUI:GetMonitorGap() return self.MonGap end

-- true: the six dots, the title and the buttons of a monitor lie in the window itself, on its upper edge, the content below them. a low one shows them
-- for a moment after a tap. false: they are outside of the window, above or below it
function RailUI:SetMonitorInside(on)
	on = on == true
	if self.MonInside == on then return end
	self.MonInside = on
	for _, m in ipairs(self._mons) do
		if on then
			self:_tileSet(m, true)
		elseif not self.MonGrid and not self:_monFree(m) then
			self:_tileSet(m, false) -- the arrangement makes room for the headers again
		end
		m.Head, m.HeadNew, m.HeadIn, m.HeadFix, m.HeadOver, m.SettleKey = nil, nil, nil, nil, nil, nil
		if m.Frame and not m.Closing then
			if not m.Tile then self:_monSetFull(m, m.WantFull, true) end
			self:_monLayout(m)
		end
		self:_monStore(m)
	end
	self._packSig, self._awaySig = nil, nil
	self:_saveSoon()
	self:_monTabRefresh()
end
function RailUI:GetMonitorInside() return self.MonInside == true end

-- everyone that hangs on the bar (or beside its toggle) or belongs to an arrangement gets a place of its own: m.Pack, m.PackFlip. at the bar the one
-- that was there first stands where it would stand alone, the next one as close to the bar as there is room. no room for all of them: they get smaller
-- until it fits (m.W, m.H) and grow back as soon as they can (m.WantW, m.WantH = the size you chose). works only when something changed
function RailUI:_monPack(force)
	if self.MonGrid then return self:_tilePack(force) end
	local list, wait, fresh = {}, false, force == true
	local lay = self.MonLayout and MON_LAYOUT[self.MonLayout] or nil
	if self._crowd then
		local M, hand = self.Main, self._dragging == true -- something is in your hand: when you have let go of it
		hand = hand or M ~= nil and (M.Dragging or M.Resizing) or false
		for _, m in ipairs(self._mons) do hand = hand or m.Drag ~= nil and m.Drag.moved or m.Resize ~= nil end
		local now = not hand and self:_monCrowd() or self._crowd
		if now ~= self._crowd then -- something is different: is there room for each on its own now?
			self._crowd = not self:_monSpread() and now or nil
		end
	end
	for i, m in ipairs(self._mons) do
		local kind
		if m.Frame and not m.Closing and not m.NoRoom then
			if lay and not m.Out then
				kind = 5
			elseif m.BarLock then
				kind = m.BarSide ~= "Auto" and 1 or 2
			elseif m.BarDocked then
				kind = 3
			elseif m.Docked or not m.Placed and self:_monInMain(m) then
				kind = 4
			elseif self._crowd then
				kind = 6
			end
		end
		if m.Drag and m.Drag.moved or m.Resize then wait = true end -- one is in your hand: the others wait
		m.Kind = kind
		if kind then
			m.Index = i
			list[#list + 1] = m
			if not m.Pack then fresh = true end
		elseif not m.Closing then
			m.Pack = nil -- free: _monSettle knows its size and its place
		end
	end
	if #list == 0 then return end
	local M = self.Main
	if M and (M.Dragging or M.Resizing or M.Morph and not self._mainOpen) then wait = true end -- closing: they come back when the bar is there again
	for _, w in ipairs(self._fws) do if w.Busy or w.Dragging then wait = true end end
	local hidden, drag = self._barHidden == true, self._dragging == true
	if drag and lay and not lay.bar then wait = true end -- the bar only passes by
	if wait and not fresh then return end

	local bar, sc = self:_barRest(), self:_screen()
	local soft = self:_monSoft(nil, lay)

	-- the same as last time: nothing to do
	local sig, n, same = self._packSig, 0, not fresh
	if not sig then
		sig = {}
		self._packSig = sig
	end
	local function note(v)
		n += 1
		if sig[n] ~= v then sig[n], same = v, false end
	end
	local function noteRect(r)
		note(math.floor(r.x + 0.5))
		note(math.floor(r.y + 0.5))
		note(math.floor(r.w + 0.5))
		note(math.floor(r.h + 0.5))
	end
	note(sc.X)
	note(sc.Y)
	note(hidden)
	note(drag)
	note(lay)
	noteRect(bar)
	for _, m in ipairs(list) do
		note(m.Id)
		note(m.Kind)
		note(m.WantW)
		note(m.WantH)
		note((m.Tile or m.Full) == true)
		note(m.BarSide)
		note(m.Since or 0)
		note(lay and self:_monRank(m) or 0)
		if m.Kind == 6 then
			note(math.floor(m.Frac.x * 500))
			note(math.floor(m.Frac.y * 500))
		end
		if m.Kind == 4 then -- its toggle moves with the page
			local p = self:_monDockTarget(m) or Vector2.new()
			note(math.floor(p.X + 0.5))
			note(math.floor(p.Y + 0.5))
		end
	end
	for _, o in ipairs(soft) do
		if o.free then -- only when you move it. it gives way by itself: whoever answers to that would never come to rest
			note(o.free.Id)
			note(o.free.DropAt or 0)
			note(o.free.WantW)
			note(o.free.WantH)
			note((o.free.Tile or o.free.Full) == true)
		else
			noteRect(o)
		end
	end
	if sig.n ~= n then sig.n, same = n, false end
	if same then return end

	-- a crowd: the same monitors as before, the same bar, and everyone stands well (only one of them was moved): all of them stay
	if self._crowd then
		local who = { sc.X, sc.Y, tostring(hidden), math.floor(bar.x + 0.5), math.floor(bar.y + 0.5), math.floor(bar.w + 0.5), math.floor(bar.h + 0.5) }
		who[#who + 1] = lay and lay.id or ""
		for _, o in ipairs(soft) do
			if o.cost >= 700 then who[#who + 1] = math.floor(o.x + 0.5) .. "," .. math.floor(o.y + 0.5) .. "," .. math.floor(o.w + 0.5) .. "," .. math.floor(o.h + 0.5) end
		end
		for _, m in ipairs(list) do who[#who + 1] = table.concat({ m.Id, m.Kind, m.WantW, m.WantH, m.BarSide, tostring(m.Tile or m.Full), lay and self:_monRank(m) or 0 }, "|") end
		who = table.concat(who, " ")
		if who == self._crowdWho and self:_monStands(list, bar) then
			for _, m in ipairs(list) do
				if not m.Pack then
					m.Pack, m.PackFlip = m.Base, m.BaseFlip == true
					m.PackRest, m.PackRel, m.PackRight = m.Pack, m.Pack - Vector2.new(bar.x, bar.y), m.Pack.X - bar.x - bar.w
				end
			end
			return
		end
		self._crowdWho = who
	else
		self._crowdWho = nil
	end

	if lay then -- in your order
		table.sort(list, function(a, b)
			if a.Kind ~= b.Kind then return a.Kind > b.Kind end
			local x, y = self:_monRank(a), self:_monRank(b)
			if x ~= y then return x < y end
			return a.Index < b.Index
		end)
	else
		table.sort(list, function(a, b) -- a side that you picked, locked, docked, beside a toggle. then: who was there first
			if a.Kind ~= b.Kind then return a.Kind < b.Kind end
			if (a.Since or 0) ~= (b.Since or 0) then return (a.Since or 0) < (b.Since or 0) end
			return a.Index < b.Index
		end)
	end
	-- the places only depend on the bar and the monitors: the same spot of the bar always looks the same. but while the bar is in your hand or
	-- only got wider for a moment (search, name of a shortcut) everyone stays beside it like he is
	local who = { sc.X, sc.Y, self.Frac.x, self.Frac.y, lay and lay.id or "" }
	for _, m in ipairs(list) do who[#who + 1] = table.concat({ m.Id, m.Kind, m.WantW, m.WantH, m.BarSide, tostring(m.Tile or m.Full) }, "|") end
	who = table.concat(who, " ")
	local calm = self._packCalm
	local stay = (drag or calm ~= nil and calm.who == who and math.abs(calm.w - bar.w) > 0.6) and not (lay and not lay.bar)
	if not stay then self._packCalm = { who = who, w = bar.w } end
	local old, sides = {}, {}
	for i, m in ipairs(list) do
		old[i] = { w = m.W, h = m.H }
		sides[i] = stay and m.LockSide or nil
	end
	-- what is locked / docked to the bar, then the arrangement around it, then free ones in a crowd, then what stands beside its toggle
	local groups, part, out = { { list = {}, side = {} }, { list = {}, side = {}, layout = lay }, { list = {}, side = {} }, { list = {}, side = {} } }, { {}, {}, {}, {} }, {}
	for i, m in ipairs(list) do
		local k = m.Kind == 5 and 2 or m.Kind == 6 and 3 or m.Kind == 4 and 4 or 1
		local g, at = groups[k], #part[k] + 1
		part[k][at], g.list[at], g.side[at] = i, m, sides[i]
	end
	local res = self:_monSolveAll(groups, {
		bar = bar, hidden = hidden, drag = drag, soft = soft,
		keep = function(m)
			if m.Kind == 6 and not stay then -- in a crowd everyone stays as close as possible to where he is
				if not m.Pack then m.PackFlip = m.BaseFlip == true end
				return { m.Pack or m.Base }
			end
			if not stay or not m.PackRel then return nil end
			local l, r = bar.x + m.PackRel.X, bar.x + bar.w + m.PackRight
			return { m.PackRest, Vector2.new(l, bar.y + m.PackRel.Y), Vector2.new(r, bar.y + m.PackRel.Y) } -- on the screen, beside the bar's left end, beside its right end
		end,
	})
	for k, got in ipairs(res) do
		for j, o in ipairs(got) do out[part[k][j]] = o end
	end

	local glide = not self._noIntro and 0.3 or nil
	for i, m in ipairs(list) do
		local o = out[i]
		local rel = o.p - Vector2.new(bar.x, bar.y)
		m.Jump = m.PackRel ~= nil and (rel - m.PackRel).Magnitude > 30 and math.abs(o.p.X - bar.x - bar.w - m.PackRight) > 30 or nil
		m.Pack, m.PackFlip = o.p, o.flip
		m.PackRest, m.PackRel, m.PackRight = o.p, rel, o.p.X - bar.x - bar.w
		if o.w ~= old[i].w or o.h ~= old[i].h then self:_monSized(m, glide) end
	end
end

-- the menu (or a window) is open. one rule for all monitors: "Stay" stands where it covers the least, "Hide" goes away, "Auto": all of them step aside
-- if there is room for all of them, otherwise all of them go away and come back together with the bar. m.Aside, m.AsideFlip = the place until then
function RailUI:_monAway()
	local windows, list = self:_monWindows(), {}
	local M = self.Main
	if self._awaySig and M and M.Morph and not self._mainOpen then return end -- it closes: they come back together with the bar
	for _, m in ipairs(self._mons) do
		if m.Frame and not m.Closing and not m.NoRoom and m.Base and m.Kind ~= 4 then list[#list + 1] = m end
	end
	if #windows == 0 or #list == 0 then
		if self._awaySig then
			self._awaySig = nil
			for _, m in ipairs(self._mons) do m.Aside, m.AsideFlip, m.InWay = nil, nil, nil end
		end
		return
	end
	local hold = M and (M.Dragging or M.Resizing or M.Morph)
	for _, w in ipairs(self._fws) do hold = hold or w.Busy or w.Dragging end
	if hold and self._awaySig then return end
	local parts = { self._mainOpen, self._barHidden }
	local function note(r) parts[#parts + 1] = string.format("%.0f %.0f %.0f %.0f", r.x, r.y, r.w, r.h) end
	for _, o in ipairs(windows) do note(o) end
	for _, m in ipairs(list) do
		parts[#parts + 1] = m.Id .. m.MenuMode .. tostring(m.Tile or m.Full)
		note(monSpace(m, m.Base, m.BaseFlip))
	end
	for i, v in ipairs(parts) do parts[i] = tostring(v) end
	local sig = table.concat(parts, "|")
	if sig == self._awaySig then return end
	self._awaySig = sig
	local bar = not self._barHidden and self:_barRest() or nil
	local soft = self:_monSoft({}, nil)
	local taken = {} -- m -> its rectangle, nil = hidden
	for _, m in ipairs(list) do
		m.Aside, m.AsideFlip, m.InWay = nil, nil, nil
		if self._mainOpen and m.MenuMode == "Hide" then m.InWay = true elseif not self:_monGate(m) then taken[m] = monSpace(m, m.Base, m.BaseFlip) end
	end
	local function step(m, over) -- another place beside the windows, nil = there is none. over: then on them, where it covers the least
		local r, hit = taken[m], false
		for _, o in ipairs(windows) do hit = hit or rectHit(r, o) > 0 end
		if not hit then return true end
		if self.MonGrid and m.Spot then -- in the grid: to other fields
			local T, s = self:_tiles(), m.Spot
			local block, near = self:_tileBlocks(T, true, not bar and { x = -99, y = -99, w = 0, h = 0 } or nil), self:_tileSoft(T)
			for o, q in pairs(taken) do if o ~= m then for _, x in ipairs(Tile.ons(T, q, 0)) do block[#block + 1] = x end end end
			local all = table.clone(block)
			for _, o in ipairs(windows) do
				for _, q in ipairs(Tile.ons(T, o, math.min(5, T.gap / 2))) do
					q.cost = 1e7
					all[#all + 1], near[#near + 1] = q, q
				end
			end
			local b, row = Tile.box(T, s), T.own and s.r == T.b or nil
			local c, r = Tile.near(T, b.x, b.y, s.w, s.h, all, near, nil, row)
			if not c and over then c, r = Tile.near(T, b.x, b.y, s.w, s.h, block, near, true, row) end
			if not c then return false end
			m.Aside, m.AsideFlip = Tile.frame(T, { c = c, r = r, w = s.w, h = s.h }), m.BaseFlip
			taken[m] = monSpace(m, m.Aside)
			return true
		end
		local others, near = {}, table.clone(soft)
		for o, q in pairs(taken) do if o ~= m then others[#others + 1] = q end end
		local block = table.clone(windows)
		table.move(others, 1, #others, #block + 1, block)
		local was = m.PackFlip
		m.PackFlip = m.BaseFlip
		local g = { bar = bar, block = block, soft = soft, home = m.Base }
		local p, flip = self:_monFind(m, g)
		if not p and over then
			for _, o in ipairs(windows) do near[#near + 1] = { x = o.x, y = o.y, w = o.w, h = o.h, cost = 4000 } end
			g.block, g.soft = others, near
			p, flip = self:_monFind(m, g)
		end
		m.PackFlip = was
		if not p then return false end
		m.Aside, m.AsideFlip = p, flip
		taken[m] = monSpace(m, p, flip)
		return true
	end
	local all = true
	for _, m in ipairs(list) do
		if taken[m] and (m.MenuMode == "Auto" or not self._mainOpen) then all = step(m, false) and all end
	end
	for _, m in ipairs(list) do
		if self._mainOpen and not all and m.MenuMode == "Auto" then m.Aside, m.AsideFlip, m.InWay, taken[m] = nil, nil, true, nil end
	end
	for _, m in ipairs(list) do
		if self._mainOpen and taken[m] and m.MenuMode == "Stay" then step(m, true) end
	end
end

function RailUI:_monLocked(m)
	return m.BarLock == true and not self:_monIn(m) or m.Mode == "lock" or self.WindowsLocked
end

function RailUI:_monStore(m)
	self.MonState[m.Id] = {
		x = m.Frac.x, y = m.Frac.y, w = m.WantW, h = m.WantH, mode = m.Mode, menu = m.MenuMode ~= "Auto" and m.MenuMode or nil, docked = m.Docked, bar = m.BarDocked, fit = m.Fit,
		lock = m.BarLock, side = m.BarSide, placed = m.Placed, full = m.WantFull or nil, out = m.Out or nil,
		size = m.SizeKey ~= "own" and m.SizeKey or nil, ow = m.OwnW, oh = m.OwnH, tile = m.Tile or nil, cell = m.Cell, guest = m.Guest,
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
	local pos = monUDim(m, target)
	local d = dur
	if d == nil then d = (fast or self._noIntro) and 0 or 0.3 end
	if d > 0 then
		self:_glideStop(f)
		m.PosTween = tweenEx(f, { Position = pos }, d)
	elseif dur == nil and fast and not self._noIntro then
		self:_glideTo(f, pos, m.Jump) -- hangs on something that is being dragged. Jump: to another side of it
		m.Jump = nil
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
	local minW = (self.TabView == 3 or M.Narrow) and math.min(GRID_MIN, fullW) or math.min(MAIN_MIN - self:_viewCut(), fullW)
	if M.StatusOpen and self._statusMode == "open" then minW = math.min(MAIN_MIN - self:_viewCut() + M.StatusExtra, fullW) end -- opened with the arrows: goes before the monitor
	local avail = sc.X - 12
	-- monitors that dock to the main window (or to its attached feature window)
	local need = 0
	for _, m in ipairs(self._mons) do
		m.NoRoom = false
		if m.Frame and not m.Closing and m.Key and not m.BarDocked and not m.BarLock and not self.MonGrid and not (m.Placed and self:_monFree(m)) then
			local _, surf, cont = self:_monAnchor(m)
			if surf == "main" or (surf == "fw" and aw and cont == aw.Frame) then
				local n = m.W + MON_GAP
				if minW + awW + n > avail then m.NoRoom = true else need = math.max(need, n) end
			end
		end
	end
	local column = false
	if M.DockNeed ~= need then -- a column that opens by itself makes room for the monitor
		M.DockNeed = need
		local _, open = self:_statusExtra()
		if not M.Narrow and open ~= M.StatusOpen then
			column = true
			fullW = self:_wideW()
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
	local widthChanged = column or math.abs(newW - M.W) >= 0.5
	if not widthChanged and math.abs(mainLeft - left) < 0.5 and squeeze == (M.Squeeze or 0) then return end
	M.Squeeze = squeeze
	M.W = newW
	M.Rest = UDim2.new(0.5, mainLeft + newW / 2 - sc.X / 2, 0.5, M.Rest.Y.Offset)
	self:_mainTween({ Size = UDim2.fromOffset(newW, M.H), Position = M.Rest }, 0.34)
	if widthChanged then
		self:_layoutMain()
		self:_refreshMain()
	end
	self:_placeAttached(0.34)
end

-- full screen: only the header, the glass frame and the resize grip disappear. the content keeps size, spot and fit
function RailUI:_monSetFull(m, on, quiet) -- quiet: its header has no room any more, or it has again (_tileHeads)
	local U = m.UI
	if not m.Frame or not U or m.Closing or (m.Full == true) == on then return end
	if not quiet then
		if self._monMenu == m then self:_monMenuClose() end
		if m.Drag then
			m.Drag = nil
			self:_monHideGhost(m)
		end
		m.Resize = nil
		m.FSSeen, m.TouchAt, m.HeldAt, m.Press = nil, os.clock(), os.clock(), nil
		m.Around, m.SettleKey = nil, nil
	end
	m.Full = on
	if quiet and on then m.FSSeen, U.FS.Visible, U.FSScale.Scale = false, false, 0 end -- the round button goes together with the header
	for _, k in ipairs({ "Header", "Handle", "Title", "Icon", "Close", "Line", "Grip" }) do
		if U[k] then U[k].Visible = not on end
	end
	self:_monLayout(m) -- a low monitor: the button is in the header, now the header is gone. the glass moves, too
	if not quiet then self:_monFSIcon(m) end
end
function RailUI:_monFSIcon(m) -- what the round button does: in or out
	local h = m.UI and m.UI.FSIcon
	if not h then return end
	for _, c in ipairs(h:GetChildren()) do c:Destroy() end
	if m.WantFull then Icons.FullscreenExit(h, Theme.Text) else Icons.Fullscreen(h, Theme.Text) end
end

-- Escape: leaves the full screen of a monitor. true when there was one
function RailUI:_monExitFull()
	for _, m in ipairs(self._mons) do
		if m.WantFull and m.Frame and not m.Closing and not m.Gated then
			m:SetContentOnly(false)
			return true
		end
	end
	return false
end

-- is the toggle of this monitor on screen in the main window (list view: the open page, features-only: tile / feature window)?
function RailUI:_monInMain(m, any) -- any: also one that stands at the bar
	if not any and (m.BarDocked or m.BarLock) then return false end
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
	local cur = m.Cur or monPos(m)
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
	if m.InWay then return true end
	if m.Def.KeepVisible then return false end -- never hidden next to / over the main window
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
		self:_monFade(m, 1, 0.15)
		task.delay(0.17, function()
			if m.Gated and m.GateTok == tok and m.Frame and not m.Closing then m.Frame.Visible = false end
		end)
	else
		m.Frame.Visible = true
		self:_monFade(m, 0, 0.18)
	end
end

function RailUI:_monTick()
	if self._destroyed or #self._mons == 0 then return end
	if self.MonInside then for _, m in ipairs(self._mons) do if not m.Tile then self:_tileSet(m, true) end end end
	self:_mainAdapt()
	self:_monPack()
	local trip = self._barTrip
	local dur = trip and trip.dur > 0 and os.clock() - trip.at < 0.06 and trip.dur or nil -- the bar just started to move
	for _, m in ipairs(self._mons) do -- where everyone belongs: at the bar, beside its toggle, in the arrangement, or free where you put it
		if m.Frame and not m.Closing and not m.Drag and not m.Resize then
			if m.Pack then
				m.Base = m.Pack
				if not m.Tile then m.BaseFlip = m.PackFlip == true end
			elseif self:_monFree(m) then
				m.Base, m.BaseFlip = self:_monSettle(m)
			else
				m.Base = self:_monAvoid(m, self:_monFreePos(m))
				m.BaseFlip = self:_monWantFlip(m, m.Base)
			end
		end
	end
	self:_monAway()
	self:_tileHeads()
	for _, m in ipairs(self._mons) do
		if m.Frame and not m.Closing then
			local gate = self:_monGate(m)
			local was = m.Gated == true
			self:_monSetGated(m, gate)
			local target, flip = m.Aside or m.Base, m.BaseFlip == true
			if m.Aside then flip = m.AsideFlip == true end
			if not gate and target and not m.Drag and not m.Resize then
				if was then self:_monMoveTo(m, target, 0, true) else self:_monMoveTo(m, target, (m.Pack or m.Aside) and dur or nil) end -- back from hidden: no glide
				if not m.Full and flip ~= (m.Flip == true) then
					local p = monPos(m) -- the content stays where it is right now, only the header changes sides
					if m.PosTween then
						m.PosTween:Cancel()
						m.PosTween = nil
					end
					self:_glideStop(m.Frame)
					m.Flip = flip
					self:_monLayout(m)
					local far = (p - m.Cur).Magnitude > 0.5
					m.Frame.Position = monUDim(m, far and p or m.Cur)
					if far then self:_monMoveTo(m, m.Cur, dur or 0.3, true) end
				end
			end
			self:_monHot(m)
			if m.MenuOpen then self:_monPlaceMenu(m) end
		end
	end
end

-- touched (or under the mouse) a moment ago: then its small buttons are there (Def.OnTouch). nothing but content: the button that leads back comes with a tap or
-- while you hold the monitor, not while you scroll in it
function RailUI:_monHot(m)
	local now = os.clock()
	local hot = m.Drag ~= nil or now < (m.TouchAt or 0) + MON_HOT
	if hot ~= m.Hot then
		m.Hot = hot
		if m.Def.OnTouch then fireCallback(m.Def.OnTouch, m, hot) end
	end
	if m.Press and now - m.Press.at > 0.4 then m.HeldAt = now end
	local seen = not m.Full or m.Drag ~= nil or now < (m.HeldAt or 0) + MON_HOT
	if seen == m.FSSeen then return end
	m.FSSeen = seen
	local b, s = m.UI.FS, m.UI.FSScale
	if seen then b.Visible = true end
	tweenEx(s, { Scale = seen and 1 or 0 }, 0.16)
	if not seen then
		task.delay(0.17, function()
			if m.FSSeen == false and b.Parent then b.Visible = false end
		end)
	end
end
function RailUI:_monTouch(input, phase) -- anywhere on the screen. phase: 1 = begins, 2 = moves, 3 = ends
	if self._tour then return end
	local x, y = input.Position.X, input.Position.Y
	local o = monGuiOrigin(self.Gui)
	local function on(m) -- a monitor from the grid: its header, too, while that is there
		if not m.Frame or not m.Cur or m.Gated or m.Closing then return false end
		local r = m.Tile and not m.Full and not m.HeadIn and { x = m.Cur.X, y = m.Cur.Y + (m.Flip and MON_FLIP or 0), w = m.W, h = m.H } or monSpace(m, m.Cur, m.Flip)
		return x - o.X >= r.x and x - o.X <= r.x + r.w and y - o.Y >= r.y and y - o.Y <= r.y + r.h
	end
	local top -- a header that has no room of its own lies on the neighbours: they do not feel that
	for _, m in ipairs(self._mons) do if m.Tile and m.Head == 0 and not m.Full and on(m) then top = m end end
	for _, m in ipairs(self._mons) do
		if m.Press and (phase == 3 or (Vector2.new(x, y) - m.Press.from).Magnitude > 10) and input.UserInputType == m.Press.kind then
			if phase == 3 and (Vector2.new(x, y) - m.Press.from).Magnitude <= 10 then m.HeldAt = os.clock() end -- a tap, not a scroll
			m.Press = nil
		end
		if (not top or top == m) and on(m) then
			m.TouchAt = os.clock()
			if phase == 1 and input.UserInputType ~= Enum.UserInputType.MouseWheel then m.Press = { at = os.clock(), from = Vector2.new(x, y), kind = input.UserInputType } end
		end
	end
end

--// snap preview for a dragged monitor ---------------------------------------------------------------------------
function RailUI:_monShowGhost(m, target)
	local g = m.Ghost
	if not g then return end
	m.GhostToken = (m.GhostToken or 0) + 1
	m.GhostTarget = target
	g:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 22)
	g.Size = UDim2.fromOffset(m.W, m.H)
	g.Position = UDim2.fromOffset(target.X, target.Y + (self:_monWantFlip(m, target) and MON_FLIP or 0))
	g.Visible = true
	tween(g, { BackgroundTransparency = 0.86 }, 0.18)
	tween(g:FindFirstChildOfClass("UIStroke"), { Transparency = 0.35 }, 0.18)
end

function RailUI:_monUpdateGhost(m, target)
	local g = m.Ghost
	if not g or m.GhostTarget == target then return end
	m.GhostTarget = target
	TweenService:Create(g, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
		{ Position = UDim2.fromOffset(target.X, target.Y + (self:_monWantFlip(m, target) and MON_FLIP or 0)) }):Play()
end

-- where a dragged monitor lands when you let go of it at p: edge of the screen, neighbours, nothing underneath
function RailUI:_monLanding(m, p)
	local x0, x1, y0, y1 = self:_monRange(m)
	if isSnap(m.Mode) then
		p = snapPoint(m.Mode, p, x0, x1, y0, y1)
	else
		local x, y = p.X, p.Y
		local r = monSpace(m, p, m.Flip)
		local dx, dy = MON_NEAR + 1, MON_NEAR + 1
		local function pull(best, ...)
			for _, d in ipairs({ ... }) do if math.abs(d) < math.abs(best) then best = d end end
			return best
		end
		for _, o in ipairs(self._mons) do
			if o ~= m and o.Frame and o.Base and not o.NoRoom and not o.Closing then
				local b, gap = monSpace(o, o.Base, o.BaseFlip), (m.Tile or o.Tile) and self.MonGap or MON_NEXT
				if r.y < b.y + b.h + 24 and r.y + r.h > b.y - 24 then dx = pull(dx, b.x - gap - r.w - r.x, b.x + b.w + gap - r.x, b.x - r.x, b.x + b.w - r.w - r.x) end
				if r.x < b.x + b.w + 24 and r.x + r.w > b.x - 24 then dy = pull(dy, b.y - gap - r.h - r.y, b.y + b.h + gap - r.y, b.y - r.y, b.y + b.h - r.h - r.y) end
			end
		end
		if math.abs(dx) <= MON_NEAR then x += dx end
		if math.abs(dy) <= MON_NEAR then y += dy end
		if p.X - x0 < MON_MAGNET then x = x0 elseif x1 - p.X < MON_MAGNET then x = x1 end
		if p.Y - y0 < MON_MAGNET + 16 then y = y0 elseif y1 - p.Y < MON_MAGNET then y = y1 end -- top: the finger holds the header
		p = Vector2.new(x, y)
	end
	return self:_monYield(m, p, self:_monSolid(m, true)) or self:_monAvoid(m, p)
end

-- the outline of that place. free move: only when it is not right under the finger
function RailUI:_monPreview(m, p)
	local land = self:_monLanding(m, p)
	if not isSnap(m.Mode) and (land - p).Magnitude < MON_NEAR then
		if m.GhostTarget then self:_monHideGhost(m) end
	elseif m.GhostTarget then
		self:_monUpdateGhost(m, land)
	else
		self:_monShowGhost(m, land)
	end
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
	local p = monPos(m)
	m.Cur = p
	if not self.MonGrid then self:_monPreview(m, p) end
end

function RailUI:_monDragEnd(m)
	if self.MonGrid then
		self:_tileDrop(m)
		m.Base = m.Pack or m.Base
		if m.Base then self:_monMoveTo(m, m.Base, 0.2, true) end -- nil: an undo in the same moment
		return
	end
	local snap = isSnap(m.Mode)
	local target = self:_monLanding(m, m.Cur)
	if m.GhostTarget then self:_monHideGhost(m) end
	self:_monDrop(m, target)
	self:_monMoveTo(m, target, snap and 0.42 or (target - m.Cur).Magnitude > 3 and 0.2 or 0, true)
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
	local els = {}
	for _, el in ipairs(m.MenuFeat.Elements) do -- in the grid nothing hangs on the bar and nothing snaps to an edge
		if not self.MonGrid or not m.NoGrid[el] or el == m.ModeEl and m.Mode == "lock" then els[#els + 1] = el end
	end
	if self._lockEl then table.insert(els, self._lockEl) end
	m.Menu.Header.Text = RailUI.Upper(m.Name)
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
-- a CanvasGroup is drawn into a picture of limited size first: on phones the text of a big monitor got blurry. so its parts only sit in one
-- while the monitor fades in or out, the rest of the time they are drawn directly
function RailUI:_monGroup(m, on)
	local f, g = m.Frame, m.Fade
	if not f or not g or m.Grouped == on then return end
	m.Grouped = on
	for _, c in ipairs((on and f or g):GetChildren()) do
		if c ~= g and not c:IsA("UIScale") then c.Parent = on and g or f end
	end
	g.Visible = on
end

function RailUI:_monFade(m, to, dur)
	local g = m.Fade
	if not g then return end
	self:_monGroup(m, true)
	m.FadeTok = (m.FadeTok or 0) + 1
	local tok = m.FadeTok
	tweenEx(g, { GroupTransparency = to }, dur)
	if to > 0 then return end
	task.delay(dur + 0.03, function()
		if m.FadeTok == tok and m.Fade == g and not self._destroyed then self:_monGroup(m, false) end
	end)
end

function RailUI:_monBuild(m, instant)
	if m.Frame or self._destroyed or not self.Gui then return end
	instant = instant or self._noIntro
	local frame = create("Frame", {
		Name = "Monitor", Size = UDim2.fromOffset(m.W, m.H), BackgroundTransparency = 1, BorderSizePixel = 0,
		ZIndex = m.Def.KeepVisible and 8 or 5, Parent = self.Gui,
	})
	m.Frame = frame
	if self.MonInside then m.Tile, m.MinW, m.MinH = true, Tile.least(m.Def, true) end
	m.Fade = create("CanvasGroup", { Name = "Fade", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false, Parent = frame })
	m.Grouped = false
	m.Closing = false
	m.Gated, m.NoRoom, m.Full, m.NearGated = false, false, false, false
	local glass = glassLayer(frame, 22) -- same look as the bar
	m.Round = 22
	m.Scale = create("UIScale", { Scale = instant and 1 or 0.92, Parent = frame })

	-- header: grip (6 dots) | title | X. dragging the title area moves it too
	local header = create("TextButton", {
		Name = "Header", Size = UDim2.new(1, 0, 0, MON_HEAD), BackgroundTransparency = 1, Text = "",
		AutoButtonColor = false, ZIndex = 2, Parent = frame,
	}, { corner(14) })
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
		Text = m.Name, TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = m.Def.Icon and 14 or 15,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 3, Parent = frame,
	})
	local icon
	if m.Def.Icon then
		icon = create("Frame", { Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, ZIndex = 3, Parent = frame })
		pcall(m.Def.Icon, icon, Theme.Text)
		for _, d in ipairs(icon:GetDescendants()) do if d:IsA("GuiObject") then d.ZIndex = 3 end end
	end
	local closeBtn = create("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0, MON_HEAD / 2), Size = UDim2.fromOffset(28, 28),
		AutoButtonColor = false, Text = "", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 1,
		BorderSizePixel = 0, ZIndex = 3, Parent = frame,
	}, { corner(UDim.new(1, 0)) })
	Icons.Close(iconHolder(closeBtn), Theme.Text)
	interactive(closeBtn, 1, 0.88, 0.92)
	closeBtn.Activated:Connect(function()
		if m.HeadIn and os.clock() - (m.HeadInAt or 0) < 0.5 then return end -- it just came on the content, right under your finger: you meant that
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
		BackgroundTransparency = 1, BorderSizePixel = 0,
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
		if not isPress(input) or m.Resize or m.Drag or not self:_onTop(frame, input) then return end
		if m.PosTween then
			m.PosTween:Cancel()
			m.PosTween = nil
		end
		self:_glideStop(frame)
		self:_monSized(m) -- not on its way to another size any more
		m.Cur = monPos(m)
		local p = frame.Position
		m.Resize = {
			input = input, start = Vector2.new(input.Position.X, input.Position.Y), w = m.W, h = m.H,
			px = p.X.Offset, py = p.Y.Offset,
		}
	end)

	-- full screen button: right below the X (stays there in full screen)
	local fsBtn = create("TextButton", {
		Name = "Fullscreen", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, MON_HEAD + 10),
		Size = UDim2.fromOffset(28, 28), AutoButtonColor = false, Text = "", BackgroundColor3 = Color3.new(1, 1, 1),
		BackgroundTransparency = 0.88, BorderSizePixel = 0, ZIndex = 7, Parent = frame,
	}, { corner(UDim.new(1, 0)), stroke(0.85) })
	local fsHolder = iconHolder(fsBtn)
	Icons.Fullscreen(fsHolder, Theme.Text)
	local fsScale = interactive(fsBtn, 0.88, 0.78, 0.92)
	fsBtn.Activated:Connect(function()
		if not (m.Drag and m.Drag.moved) and os.clock() - (m.DragAt or 0) > 0.2 then m:SetContentOnly(not m.WantFull) end -- not when you just moved it with this button
	end)
	m.UI = {
		Header = header, Handle = handle, Title = m.Title, Close = closeBtn, Line = line, Grip = grip, Body = body,
		FS = fsBtn, FSIcon = fsHolder, FSScale = fsScale, Glass = glass, Icon = icon,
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
		if not isPress(input) or m.Drag or m.Resize or self._dialog or not self:_onTop(frame, input) then return end
		local p = monPos(m)
		m.Drag = {
			input = input, start = Vector2.new(input.Position.X, input.Position.Y),
			origin = p, moved = false, menu = withMenu,
		}
	end
	handle.InputBegan:Connect(function(input) beginDrag(input, true) end)
	header.InputBegan:Connect(function(input) beginDrag(input, false) end)
	fsBtn.InputBegan:Connect(function(input)
		if m.Full then beginDrag(input, false) end
	end)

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
			if self.MonGrid then -- free under the finger, the outline shows the fields it lands on
				m.Cur = p
				self:_glideTo(frame, monUDim(m, p))
				local s = self:_tileHover(m, monSpace(m, p))
				if s then self:_tileGhost(m, s) end
				return
			end
			p = self:_monAvoid(m, p) -- slides around the Roblox buttons and the bar
			m.Cur = p
			self:_glideTo(frame, monUDim(m, p))
			self:_monPreview(m, p)
			return
		end
		local rs = m.Resize
		if rs then
			if input ~= rs.input and input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
			local dv = Vector2.new(input.Position.X, input.Position.Y) - rs.start
			local sc = self:_screen()
			if self.MonGrid then
				self:_tileHover(m, { w = rs.w + dv.X - 2 * MON_PAD, h = rs.h + dv.Y - MON_HEAD - 6 - MON_PAD }, true)
				return
			end
			-- close to the edge already: it may stay as big as it was
			local nw = math.floor(math.clamp(rs.w + dv.X, m.MinW, math.max(m.BarLock and (sc.X - 2 * MON_EDGE) or (sc.X - rs.px - MON_EDGE), rs.w, m.MinW)))
			local nh = math.floor(math.clamp(rs.h + dv.Y, m.MinH, math.max(m.BarLock and (sc.Y - 2 * MON_EDGE) or (sc.Y - rs.py - MON_EDGE), rs.h, m.MinH)))
			m.W, m.H = nw, nh
			m.WantW, m.WantH, m.OwnW, m.OwnH, m.SizeKey = nw, nh, nw, nh, "own"
			frame.Size = UDim2.fromOffset(nw, nh)
			self:_monLayout(m)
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
				m.DragAt = os.clock()
				self:_monDragEnd(m)
			elseif d.menu then
				if self._monMenu == m then self:_monMenuClose() else self:_monMenuOpen(m) end
			end
		end
		local rs = m.Resize
		if rs and same(rs.input) then
			m.Resize = nil
			if self.MonGrid then return self:_tileDrop(m) end
			if self:_monFree(m) then self:_monSetFrac(m, self:_monFreePos({ W = rs.w, H = rs.h, Frac = m.Frac })) end -- the upper left corner of its place stays, also while it is stepping aside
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
	if m.WantFull then self:_monSetFull(m, true) end
	m.Pack, m.Base, m.Aside, m.InWay, m.FSSeen, m.TouchAt = nil, nil, nil, nil, nil, os.clock()
	m.SettleKey, m.Again = nil, nil
	for _, o in ipairs(self._mons) do -- the others were in the grid: this one is like them
		if o ~= m and o.Tile and o.Frame and not o.Closing and not self.MonGrid and self:_monFree(m) then self:_tileSet(m, true) end
	end
	if m.Tile then self:_monLayout(m) end
	self:_monPack(true)
	local target = m.Pack
	if not target then
		target = self:_monFreePos(m)
		if not m.Tile then target = self:_monAvoid(m, target) end
		m.DropAt = m.DropAt or os.clock()
		local first = target
		target = self:_monRoom(m, function() return first end, self:_monSolid(m))
		if not target then
			m.W, m.H = m.WantW, m.WantH
			target = first
		end
		self:_monSetFrac(m, target) -- beside the bar at the start, from then on it stays
	end
	m.Base = Vector2.new(math.floor(target.X + 0.5), math.floor(target.Y + 0.5))
	if m.Pack then m.BaseFlip = m.PackFlip == true else m.BaseFlip = self:_monWantFlip(m, m.Base) end
	self:_monAway()
	m.HeadFrom = os.clock() + 0.3 -- others may come at the same moment: until then its header finds its side without waiting
	self:_tileHeads()
	m.Cur, m.Flip = m.Aside or m.Base, m.BaseFlip
	if m.Aside then m.Flip = m.AsideFlip == true end
	m.LastMove = os.clock()
	self:_monSized(m)
	frame.Position = monUDim(m, m.Cur)
	if self:_monGate(m) then -- the menu is in the way: it comes when you close it
		m.Gated, frame.Visible, m.Scale.Scale = true, false, 1
		if not instant and self._mainOpen and self.MainTab ~= "monitors" then
			self:Notify({ Title = m.Name, Content = self:_t().monLater, Duration = 2.5 })
		end
	elseif not instant then
		m.Fade.GroupTransparency = 1
		self:_monFade(m, 0, 0.22)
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
	if m.Def.Release and m.Body then pcall(m.Def.Release, m.Body, m) end -- content that lives on (moved out before the frame is destroyed)
	if m.SizeTween then
		m.SizeTween:Cancel()
		m.SizeTween = nil
	end
	for _, k in ipairs({ "Frame", "Ghost", "Backdrop" }) do
		if m[k] then pcall(function() m[k]:Destroy() end) end
		m[k] = nil
	end
	m.Fade, m.Grouped, m.Pack, m.Kind, m.GhostTarget, m.Base, m.Aside, m.InWay, m.Hot, m.Cur = nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
	if m.Menu then pcall(function() m.Menu.Frame:Destroy() end) end
	m.Menu, m.Body, m.Img, m.Status, m.Title, m.HandleIcon, m.Scale = nil, nil, nil, nil, nil, nil, nil
	m.Drag, m.Resize, m.Closing = nil, nil, false
	m.Spot, m.NewOn, m.Head, m.HeadNew, m.Low, m.HeadIn, m.HeadOver, m.HeadFix = nil, nil, nil, nil, nil, nil, nil, nil
end

function RailUI:_monShow(m, instant)
	if self._destroyed or m.Removed then return end
	local was = m.WantShown
	m.WantShown = true
	if not was then m.Since = os.clock() end -- the one that was there first keeps its place
	if m.Frame and m.Closing then
		m.Closing = false
		m.Token += 1 -- cancels the pending destroy
		self:_monFade(m, 0, 0.18)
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
	self:_monFade(m, 1, 0.18)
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
	self:_monTick() -- now that all of them are there: everyone at his place before you see it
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
        Sizes = { S = Vector2, M = Vector2, L = Vector2 },   -- what "small", "medium", "large" mean for it (default: from Size)
        OnTouch = function(mon, on) end,  -- touched / under the mouse: show small buttons, on = false: hide them again
        MinSize = Vector2.new(180, 120),  -- how small the user can make it (at least 132 x 84)
        Fit = "Fit",                      -- "Fit" | "Fill" | "Stretch" (also in the monitor's menu)
        Page = "map",                     -- id of the feature that belongs to it (or a function that returns it): "Settings" in the tab opens it beside the main window
        Icon = function(parent, color) end,
        Visible = false,                  -- manual monitors (no Feature / Toggle): start open
        OnShow = function(mon) end, OnHide = function(mon) end,
        Release = function(body, mon) end, -- right before `body` is destroyed (closed, theme change): take out what you want to keep
    })
    mon:Show() mon:Hide() mon:Toggle() mon:IsVisible() mon:SetImage(url) mon:Reload() mon:SetTitle("...")
    mon:SetSize(w, h) mon:SetMode("snap" | "corner" | "free" | "lock") mon:Dock() mon:GetBody()
    mon:SetBarLock(true) mon:SetBarSide("Auto" | "Above" | "Below" | "Left" | "Right")
    mon:SetSizeKey("S" | "M" | "L" | "own") mon:SetContentOnly(true) mon:SetMenuMode("Auto" | "Stay" | "Hide")
    rail:SetMonitorLayout("right")  -- one arrangement for all of them, see RailUI.MonitorLayouts. nil = each on its own
    rail:SetMonitorGrid(true)       -- the contents of all monitors lie on the same grid, like widgets on a home screen. false = they stay there and are free again
    rail:SetMonitorGap(10)          -- px between them in the grid, 0 to 24
    rail:SetMonitorInside(true)     -- six dots, title and buttons inside the window (default). false = outside, above or below it
    rail:OpenMonitors()             -- the tab in the main window where all of this is picked
    rail:GetMonitor(id)  rail:RemoveMonitor(id)
]]
-- everything about a monitor that is saved: from its definition and what the file says
local function monFields(def, st)
	st = type(st) == "table" and st or {}
	local size = typeof(def.Size) == "Vector2" and def.Size or Vector2.new(340, 220)
	local minW, minH = Tile.least(def, st.tile == true)
	if st.tile == true then minW, minH = math.max(math.min(minW, tonumber(st.w) or minW), 60), math.max(math.min(minH, tonumber(st.h) or minH), 84) end
	local key = (st.size == "S" or st.size == "M" or st.size == "L") and st.size or "own"
	local f = {
		MinW = minW, MinH = minH, WantW = math.max(tonumber(st.w) or size.X, minW), WantH = math.max(tonumber(st.h) or size.Y, minH),
		OwnW = tonumber(st.ow), OwnH = tonumber(st.oh), SizeKey = key, MenuMode = table.find(MON_MENU, st.menu) and st.menu or "Auto",
		Mode = MODE_KEYS[st.mode] and st.mode or "snap",
		Docked = st.docked ~= false and (st.docked == true or def.Docked ~= false),
		BarDocked = st.bar == true, Placed = st.placed == true, Out = st.out == true, WantFull = st.full == true,
		BarLock = st.lock == true, BarSide = table.find(MON_SIDES, st.side) and st.side or "Auto",
		Frac = { x = math.clamp(tonumber(st.x) or (def.Pos and def.Pos.X) or 0.5, 0, 1), y = math.clamp(tonumber(st.y) or (def.Pos and def.Pos.Y) or 0.5, 0, 1) },
		Tile = st.tile == true, Cell = Tile.read(st.cell), Guest = Tile.read(st.guest),
		Fit = MON_FIT_SCALE[st.fit] and st.fit or (MON_FIT_SCALE[def.Fit] and def.Fit or "Fit"),
	}
	if key ~= "own" then
		local s = RailUI._monSizeOf(nil, { Def = def, MinW = minW, MinH = minH }, key)
		f.WantW, f.WantH = s.X, s.Y
	end
	f.W, f.H = f.WantW, f.WantH -- as it is right now (smaller while there is no room for all of them)
	return f
end

-- "small", "medium", "large" of a monitor (whole frame)
function RailUI:_monSizeOf(m, key)
	local def = m.Def
	local s = type(def.Sizes) == "table" and def.Sizes[key]
	if typeof(s) ~= "Vector2" then
		local size = typeof(def.Size) == "Vector2" and def.Size or Vector2.new(340, 220)
		local k = key == "S" and 0.72 or key == "L" and 1.4 or 1
		s = Vector2.new(math.floor(size.X * k), math.floor(size.Y * k))
	end
	return Vector2.new(math.max(s.X, m.MinW), math.max(s.Y, m.MinH))
end

--[[ a monitor that is only made when it is switched on: like this it is in the list of the tab "Monitors" from the start
    rail:AddMonitorEntry({
        Id = "map",                       -- the Id its AddMonitor uses
        Name = "Map", Icon = function(parent, color) end,
        Get = function() return on end, Set = function(on) end,    -- its switch
        Page = "map",                     -- id of the feature that belongs to it (or a function that returns it)
        Sort = 10,                        -- its place in the list
        Size = Vector2, MinSize = Vector2, Sizes = { S = Vector2, M = Vector2, L = Vector2 },   -- like in AddMonitor: for the pictures
    })   rail:RemoveMonitorEntry(id) ]]
function RailUI:AddMonitorEntry(def)
	assert(type(def) == "table" and def.Id and type(def.Get) == "function" and type(def.Set) == "function", "[RailUI] AddMonitorEntry needs Id, Get and Set")
	def.Id, def.Name = tostring(def.Id), tostring(def.Name or def.Id)
	self:RemoveMonitorEntry(def.Id)
	local n = 1 -- Sort = its place in the list
	while self._monDefs[n] and (self._monDefs[n].Sort or 1000) <= (def.Sort or 1000) do n += 1 end
	table.insert(self._monDefs, n, def)
	self._monRanks = nil
	self:_monTabRefresh()
	if self.Main then self:_layoutMainHeader() end
	return def
end
function RailUI:RemoveMonitorEntry(id)
	for i, d in ipairs(self._monDefs) do
		if d.Id == tostring(id) then
			table.remove(self._monDefs, i)
			self._monRanks = nil
			self:_monTabRefresh()
			break
		end
	end
end
function RailUI:_monEntries()
	local list, seen = {}, {}
	for _, d in ipairs(self._monDefs) do
		list[#list + 1] = d
		seen[d.Id] = true
	end
	for _, m in ipairs(self._mons) do
		if not seen[m.Id] then
			m.Entry = m.Entry or {
				Id = m.Id, Name = m.Name, Icon = m.Def.Icon, Page = m.Def.Page or m.FeatureId, Size = m.Def.Size, Sizes = m.Def.Sizes, MinSize = m.Def.MinSize,
				Get = function() return m.WantShown == true end,
				Set = function(on)
					if m.Binding == "feature" then self:SetFeature(m.FeatureId, on) elseif m.Binding == "element" and m.Toggle.Set then m.Toggle:Set(on) end
					if on then m:Show() elseif m.WantShown then m:Hide() end
				end,
			}
			list[#list + 1] = m.Entry
		end
	end
	return list
end
function RailUI:_monIsOn(d)
	local ok, on = pcall(d.Get)
	return ok and on == true
end

-- the order in which an arrangement fills its places
function RailUI:_monRank(m)
	local r = self._monRanks
	local n = #self._mons + #self._monDefs * 100
	if not r or r.n ~= n then
		r = { n = n }
		for i, d in ipairs(self:_monEntries()) do r[d.Id] = 1000 + i end
		for i, id in ipairs(self.MonOrder) do r[id] = i end
		self._monRanks = r
	end
	return r[m.Id] or 9999
end
function RailUI:_monSwap(a, b) -- they change places
	local ids = {}
	for _, d in ipairs(self:_monEntries()) do ids[#ids + 1] = d.Id end
	table.sort(ids, function(p, q) return self:_monRank({ Id = p }) < self:_monRank({ Id = q }) end)
	local i, j = table.find(ids, a.Id), table.find(ids, b.Id)
	if not i or not j then return end
	ids[i], ids[j] = ids[j], ids[i]
	self.MonOrder, self._monRanks = ids, nil
	self:_saveSoon()
end

-- one arrangement for all of them (see RailUI.MonitorLayouts). nil = everyone stays where he is and is on his own from now on
function RailUI:SetMonitorLayout(id)
	if id ~= nil and not RailUI._layById[id] then return end
	if self.MonGrid then -- the fields come from it as long as it is chosen (_tilePlan)
		self:_tileLetGo()
		if id == nil and self.MonLayout then self:_tileKeep() end
		self.MonLayout = id
		self:_saveSoon()
		return
	end
	for _, m in ipairs(self._mons) do
		if id ~= nil and not self.MonInside then self:_tileSet(m, false) end
		if id == nil and m.Base and not self:_monFree(m) then self:_monSetFrac(m, m.Base) end
		if id ~= nil or m.Base then
			m.Out, m.BarLock, m.LockSide, m.BarDocked, m.Docked, m.Placed = false, false, nil, false, false, true
			m.Pack, m.PackRel, m.Around, m.SettleKey = nil, nil, nil, nil
			if m.LockEl then m.LockEl.Value = false end
			self:_monRefreshHandle(m)
		end
	end
	self.MonLayout = id
	for _, m in ipairs(self._mons) do self:_monStore(m) end
	if id then
		for _, st in pairs(self.MonState) do
			if type(st) == "table" then st.out, st.lock, st.bar, st.tile = nil, nil, nil, nil end
		end
	end
	self:_saveSoon()
end
function RailUI:GetMonitorLayout() return self.MonLayout end
function RailUI:ArrangeMonitors() self:SetMonitorLayout("bar") end -- all of them to the bar

-- dropped by hand at `target`: it leaves the arrangement and stays there
function RailUI:_monDrop(m, target)
	m.DropAt = os.clock() -- of two monitors on each other this one gives way
	m.Around, m.SettleKey = nil, nil
	m.Docked, m.BarDocked, m.Placed = false, false, true
	if self.MonLayout then m.Out, m.BarLock = true, false end
	m.Pack = nil
	self:_monSetFrac(m, target)
	m.Base = target
	if not m.Tile then m.BaseFlip = self:_monWantFlip(m, target) end
	self:_monStore(m)
	self:_saveSoon()
end

-- how all monitors are right now: which ones are on, where, how big. for "undo" and your own arrangements
function RailUI:_monShot()
	local shot = { layout = self.MonLayout, grid = self.MonGrid, gap = self.MonGap, inside = self.MonInside, order = table.clone(self.MonOrder), on = {}, st = {} }
	for _, d in ipairs(self:_monEntries()) do
		local m = self:GetMonitor(d.Id)
		if m then self:_monStore(m) end
		shot.on[d.Id] = self:_monIsOn(d)
		local st = self.MonState[d.Id]
		if type(st) == "table" then
			st = table.clone(st)
			if self.MonGrid and m and m.Spot and not Tile.same(m.Spot, m.Cell) then st.at = Tile.cell(self._tileShown or self:_tiles(), m.Spot) end -- not at home right now
			shot.st[d.Id] = st
		end
	end
	return shot
end
function RailUI:_monRead(m, st) -- a monitor takes over a saved state
	local f = monFields(m.Def, st)
	m.OwnW, m.OwnH, m.Cell, m.Guest = nil, nil, nil, nil
	for k, v in pairs(f) do m[k] = v end
	m.Pack, m.PackRel, m.LockSide, m.Around, m.SettleKey, m.Base, m.DropAt = nil, nil, nil, nil, nil, nil, os.clock()
	m.Spot, m.NewOn, m.Head, m.HeadNew, m.Low, m.HeadIn, m.HeadOver, m.Kind, m.HeadFix = nil, nil, nil, nil, nil, nil, nil, nil, nil
	for el, v in pairs({ ModeEl = self:_t()[MODE_KEYS[m.Mode]], LockEl = m.BarLock, SideEl = m.BarSide, MenuEl = m.MenuMode, FitEl = m.Fit }) do
		if m[el] then m[el].Value = v end -- only shown: their callbacks would change the monitor again
	end
	if m.Frame then
		if self.MonInside then self:_tileSet(m, true) end
		self:_monSetFull(m, m.WantFull, m.Tile) -- in the grid the header goes and comes without a word (_tileHeads)
		self:_monFSIcon(m)
		self:_monSized(m)
		self:_monRefreshHandle(m)
	end
end
function RailUI:_monApply(shot, undo) -- undo: the grid, too, is on or off like it was. your own arrangements work both ways and leave its switch alone
	if type(shot) ~= "table" then return end
	local places = {}
	if undo then
		self:SetMonitorGrid(shot.grid)
		self:SetMonitorGap(shot.gap)
		self:SetMonitorInside(shot.inside)
	elseif self.MonGrid then
		for _, it in ipairs(self:_monPicture(shot.layout, shot)) do places[it.d.Id] = Tile.cell(self:_tiles(), it.s) end
	end
	self.MonLayout = RailUI._layById[shot.layout] and shot.layout or nil
	self.MonOrder, self._monRanks = table.clone(shot.order or {}), nil
	self:_tileLetGo()
	for _, d in ipairs(self:_monEntries()) do
		local st, m = shot.st and shot.st[d.Id], self:GetMonitor(d.Id)
		if type(st) == "table" then
			st = table.clone(st)
			if places[d.Id] then
				if st.out then self.MonLayout = nil end -- it had left the arrangement: then its fields count
				st.cell, st.tile = Tile.read(st.cell) or not shot.grid and places[d.Id] or nil, true -- in the grid, too, and without fields of its own: it finds the same ones again
			elseif not self.MonGrid and (st.cell or st.at) then
				if self.MonLayout then st.cell, st.tile, st.guest = nil, nil, nil else self:_tileOut(st) end
			end
			st.at = nil
			self.MonState[d.Id] = st
			if m then self:_monRead(m, st) end
		end
	end
	for _, want in ipairs({ false, true }) do -- only now that everyone knows his place. first the ones that go, then the ones that come
		for _, d in ipairs(self:_monEntries()) do
			if shot.on and shot.on[d.Id] == want and self:_monIsOn(d) ~= want then fireCallback(d.Set, want) end
		end
	end
	self:_saveSoon()
end
function RailUI:_monRemember() -- before something changes
	table.insert(self._monUndo, self:_monShot())
	if #self._monUndo > 15 then table.remove(self._monUndo, 1) end
end

-- what an arrangement would look like: list of { d = entry, r = rectangle on the screen, full }. shot: a saved one instead of what is on now
function RailUI:_monPicture(id, shot)
	local list, out = {}, {}
	local entries = self:_monEntries()
	local any = shot ~= nil
	for _, d in ipairs(entries) do any = any or self:_monIsOn(d) end
	for i, d in ipairs(entries) do
		local on
		if shot then on = shot.on and shot.on[d.Id] == true elseif any then on = self:_monIsOn(d) else on = i <= 3 end -- nothing is on: an example
		if on then
			local m = self:GetMonitor(d.Id)
			local st = shot and shot.st and shot.st[d.Id] or self.MonState[d.Id] or self.MonBase
			if shot and not self.MonGrid and type(st) == "table" and (st.cell or st.at) then st = self:_tileOut(table.clone(st)) end
			local p = monFields(m and m.Def or d, st)
			if m and not shot then p.WantW, p.WantH, p.WantFull = m.WantW, m.WantH, m.WantFull end
			p.W, p.H, p.Full, p.Id, p.Def, p.Index, p.d = p.WantW, p.WantH, p.WantFull, d.Id, m and m.Def or d, i, d
			list[#list + 1] = p
		end
	end
	local rank = {}
	if shot then for i, k in ipairs(shot.order or {}) do rank[k] = i end end
	local function at(p) return shot and (rank[p.Id] or 1000 + p.Index) or self:_monRank(p) end
	table.sort(list, function(a, b) return at(a) < at(b) end)
	local lay, bar = RailUI._layById[id], self:_barRest()
	local T, left = self.MonGrid and self:_tiles() or nil, false
	for _, p in ipairs(list) do
		p.Tile = T ~= nil or self.MonInside or shot ~= nil and not lay and p.Tile
		left = left or shot ~= nil and p.Out
	end
	if T and lay and not left then
		for i, s in ipairs(self:_tilePlan(T, lay, list, self:_barSlim() or bar)) do out[i] = { d = list[i].d, r = Tile.box(T, s), full = list[i].Full, s = s } end
		return out
	end
	local soft = self:_monSoft({}, lay)
	local parts = { {}, {} } -- what hangs on the bar, the arrangement
	for _, p in ipairs(list) do
		if lay and not (shot and p.Out) then
			p.Kind = 5
			table.insert(parts[2], p)
		elseif p.BarLock or p.BarDocked then
			p.Kind = p.BarLock and (p.BarSide ~= "Auto" and 1 or 2) or 3
			table.insert(parts[1], p)
		else
			out[#out + 1] = { d = p.d, r = monSpace(p, self:_monFreePos(p), false), full = p.Full, p = p }
		end
	end
	local res = self:_monSolveAll({ { list = parts[1], side = {} }, { list = parts[2], side = {}, layout = lay } }, { bar = bar, hidden = false, soft = soft })
	for k, got in ipairs(res) do
		for i, o in ipairs(got) do
			local p = parts[k][i]
			p.W, p.H = o.w, o.h
			out[#out + 1] = { d = p.d, r = monSpace(p, o.p, o.flip), full = p.Full, p = p }
		end
	end
	if T and #out > 0 then -- one of your own arrangements in the grid
		local es = {}
		for i, it in ipairs(out) do
			local c, r = it.p.Cell or it.p.Guest, it.r
			es[i] = self:_tileEntry(T, it.p, c)
			if not c then es[i].fx, es[i].fy = Tile.parts(T, r) end
		end
		Tile.solve(T, es, self:_tileBlocks(T, true), self:_tileSoft(T), true)
		for i, it in ipairs(out) do it.s, it.r = es[i].s, Tile.box(T, es[i].s) end
	end
	return out
end

function RailUI:AddMonitor(def)
	assert(type(def) == "table" and def.Id, "[RailUI] AddMonitor needs an Id")
	local id = tostring(def.Id)
	if self:GetMonitor(id) then self:RemoveMonitor(id) end
	local m = setmetatable(monFields(def, self.MonState[id] or self.MonBase), Monitor)
	m.Rail, m.Id, m.Name, m.Def, m.Conns, m.ImageSrc = self, id, tostring(def.Name or id), def, {}, def.Image
	m.WantShown, m.Token, m.LoadToken = false, 0, 0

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
	m.GridEl = feat:AddToggle({
		Name = T.monGrid, Default = self.MonGrid,
		Callback = function(v)
			if v == self.MonGrid then return end
			self:_monRemember()
			self:SetMonitorGrid(v)
		end,
	})
	local modeNames, modeOrder = modeLabels(T), MODE_ORDER
	m.ModeEl = feat:AddDropdown({
		Name = T.windowMode, Options = modeNames, Default = T[MODE_KEYS[m.Mode]],
		Callback = function(label)
			for i, n in ipairs(modeNames) do
				if n == label then m:SetMode(modeOrder[i]) end
			end
		end,
	})
	m.LockEl = feat:AddToggle({ Name = T.monLock, Default = m.BarLock, Callback = function(v) m:SetBarLock(v) end })
	m.SideEl = feat:AddDropdown({
		Name = T.monSide, Options = MON_SIDES, Default = m.BarSide, Format = function(v) return T["side" .. tostring(v)] or v end,
		Callback = function(v)
			if v then m:SetBarSide(v) end
		end,
	})
	m.NoGrid = { [m.ModeEl] = true, [m.LockEl] = true, [m.SideEl] = true }
	m.NoGrid[feat:AddButton({ Name = T.monDockBar, ButtonText = T.monDock, Callback = function() m:DockBar() end })] = true
	if m.Binding then
		m.NoGrid[feat:AddButton({ Name = T.monDockToggle, ButtonText = T.monDock, Callback = function() m:Dock() end })] = true
	end
	feat:AddButton({ Name = T.monAll, ButtonText = T.monArrange, Callback = function() self:OpenMonitors(m.Id) end })
	m.MenuEl = feat:AddDropdown({
		Name = T.monMenu, Options = MON_MENU, Default = m.MenuMode, Format = function(v) return T["menu" .. tostring(v)] or v end,
		Callback = function(v)
			if v then m:SetMenuMode(v) end
		end,
	})
	if def.Image ~= nil then
		m.FitEl = feat:AddDropdown({
			Name = T.monFit, Options = MON_FIT_NAMES, Default = m.Fit,
			Callback = function(v)
				if v then m:SetFit(v) end
			end,
		})
		feat:AddButton({ Name = T.monReload, ButtonText = T.monReloadGo, Callback = function() m:Reload() end })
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

--// second tab of the main window: monitors ----------------------------------------------------------------------------
-- left: every monitor with its switch. middle: the screen in small (drag = move, corner = size, onto another one = change places) and what applies to
-- the chosen one or to all of them. right: the arrangements, drawn with the monitors that are on right now. one tap and it is like that
-- the device was turned, the window of the game got another size: the main window fits again
function RailUI:_screenTick()
	local sc = self:_screen()
	local key = sc.X * 10000 + sc.Y
	if key == self._screenKey then return end
	if self._screenNew ~= key then -- wait until it stands still
		self._screenNew, self._screenAt = key, os.clock()
	end
	if self._screenKey ~= nil and os.clock() - self._screenAt < 0.15 then return end
	local first = self._screenKey == nil
	self._screenKey = key
	local M = self.Main
	if not first then self:_applyPosition(0) end
	if first or not M or M.Dragging or M.Resizing then return end
	self:_morphEnd()
	local w, h = self:_mainSize()
	M.BaseW, M.H, M.Squeeze = w, h, 0
	local mx, my = math.max((sc.X - w) / 2 - 6, 0), math.max((sc.Y - h) / 2 - 6, 0)
	M.Rest = UDim2.new(0.5, math.floor(math.clamp(M.Rest.X.Offset, -mx, mx)), 0.5, math.floor(math.clamp(M.Rest.Y.Offset, -my, my)))
	M.Narrow = nil
	self:_syncNarrow(true)
	self:_statusApply(false)
	M.Frame.Size, M.Frame.Position = UDim2.fromOffset(M.W, M.H), M.Rest
	self:_layoutMain()
	self:_refreshMain()
end

function RailUI:HasMonitors() return #self._monDefs + #self._mons > 0 end

function RailUI:_buildMonTab()
	local M = self.Main
	local P = { Cols = {}, Lines = {}, Boxes = {}, Cards = {}, Todo = {}, Extra = {} }
	M.Mon = P
	P.Frame = create("Frame", { Name = "Monitors", Position = UDim2.fromOffset(12, 60), Size = UDim2.new(1, -24, 1, -72), BackgroundTransparency = 1, Visible = false, ZIndex = 2, Parent = M.Frame })
	for i = 1, 3 do
		local c = create("ScrollingFrame", {
			Name = "Column" .. i, BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = Color3.new(1, 1, 1), ScrollBarImageTransparency = 0.6,
			CanvasSize = UDim2.new(), ZIndex = 2, Parent = P.Frame,
		}, {
			create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }),
			create("UIPadding", { PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 2) }),
		})
		bindCanvas(c)
		fadeScroll(c)
		P.Cols[i] = c
	end
	for i = 1, 2 do
		P.Lines[i] = create("Frame", { Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 2, Parent = P.Frame })
	end
	local function block(name, gap)
		return create("Frame", { Name = name, BackgroundTransparency = 1, Size = UDim2.new(1, -4, 0, 0) }, gap and { create("UIListLayout", { Padding = UDim.new(0, gap), SortOrder = Enum.SortOrder.LayoutOrder }) } or nil)
	end
	P.List, P.Stage, P.Options, P.Gallery = block("List", 3), block("Stage"), block("Options", 5), block("Gallery")

	-- the screen in small
	P.Screen = create("Frame", {
		Name = "Screen", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0), BackgroundColor3 = Theme.Inset, BackgroundTransparency = math.clamp(Theme.InsetTransparency - 0.1, 0, 0.9),
		BorderSizePixel = 0, ClipsDescendants = true, Parent = P.Stage,
	}, { corner(12), stroke(0.82) })
	P.Back = create("Frame", { Name = "Back", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Parent = P.Screen })
	P.Hint = create("TextLabel", { -- how it works, until you did it once
		Name = "Hint", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -5), Size = UDim2.new(1, -10, 0, 30), BackgroundColor3 = Theme.Glass, BackgroundTransparency = 0.12,
		BorderSizePixel = 0, TextColor3 = Theme.Text, Font = Theme.Font, TextSize = 10, TextWrapped = true, Visible = false, ZIndex = 7, Parent = P.Screen,
	}, { corner(9), create("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }) })
	P.Land = create("Frame", { Name = "Landing", BackgroundColor3 = Theme.Accent, BackgroundTransparency = 0.8, BorderSizePixel = 0, Visible = false, ZIndex = 3, Parent = P.Screen }, { corner(5), stroke(0.2, 1.5, Theme.Accent) })
	P.Corner = create("TextButton", { -- pulls the chosen one bigger / smaller
		Name = "Corner", AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(34, 34), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Visible = false, ZIndex = 9, Parent = P.Screen,
	}, { create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(11, 11), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 9 }, { corner(UDim.new(1, 0)), stroke(0, 2, Theme.Accent) }) })
	P.Corner.InputBegan:Connect(function(input)
		local m = P.Sel and self:GetMonitor(P.Sel)
		if not isPress(input) or P.Drag or not m or not m.Frame then return end
		P.Drag = { m = m, input = input, start = Vector2.new(input.Position.X, input.Position.Y), w = m.W, h = m.H, size = true }
		self:_monTabHold(true)
	end)

	table.insert(self._conns, UserInputService.InputChanged:Connect(function(input)
		local d = P.Drag
		if d and (input == d.input or input.UserInputType == Enum.UserInputType.MouseMovement) then self:_monTabDrag(d, input) end
	end))
	table.insert(self._conns, UserInputService.InputEnded:Connect(function(input)
		local d = P.Drag
		if d and (input == d.input or input.UserInputType == Enum.UserInputType.MouseButton1 and d.input.UserInputType == Enum.UserInputType.MouseButton1) then
			P.Drag = nil
			self:_monTabHold(false)
			self:_monTabDrop(d)
		end
	end))
end

function RailUI:_monTabHold(on) -- something is being dragged: the columns do not scroll meanwhile
	for _, c in ipairs(self.Main.Mon.Cols) do c.ScrollingEnabled = not on end
end

function RailUI:_monTabDrag(d, input)
	local P, m = self.Main.Mon, d.m
	local delta = (Vector2.new(input.Position.X, input.Position.Y) - d.start) / P.K
	if not m.Frame or not d.size and not m.Base then return end
	if not d.moved then
		if (Vector2.new(input.Position.X, input.Position.Y) - d.start).Magnitude < 5 then return end
		d.moved, self.MonKnown = true, true -- knows that they can be dragged: the hint is no longer needed
		self:_monRemember()
		if not d.size then
			P.Sel = m.Id
			self:_monTabOptions()
		end
	end
	local sc = self:_screen()
	if d.size and self.MonGrid then
		self:_tileHover(m, { w = d.w + delta.X - 2 * MON_PAD, h = d.h + delta.Y - MON_HEAD - 6 - MON_PAD }, true, true)
		return
	elseif d.size then
		m:SetSize(math.floor(math.clamp(d.w + delta.X, m.MinW, math.max(sc.X - 12, m.MinW))), math.floor(math.clamp(d.h + delta.Y, m.MinH, math.max(sc.Y - 12, m.MinH))))
		return
	end
	local x0, x1, y0, y1 = self:_monRange(m)
	d.p = Vector2.new(math.clamp(d.from.X + delta.X, x0, x1), math.clamp(d.from.Y + delta.Y, y0, y1))
	local r = monSpace(m, d.p, false)
	-- held over another one of the arrangement: they change places
	local cx, cy = r.x + r.w / 2, r.y + r.h / 2
	d.over = nil
	for _, o in ipairs(self._mons) do
		if o ~= m and o.Frame and o.Base and not o.Closing and self:_monIn(o) and self:_monIn(m) then
			local q = monSpace(o, o.Base, o.BaseFlip)
			if cx > q.x and cx < q.x + q.w and cy > q.y and cy < q.y + q.h then d.over = o end
		end
	end
	local land
	if self.MonGrid then
		local s = self:_tileHover(m, r, false, true)
		land = s and Tile.box(self:_tiles(), s) or r
	elseif d.over then
		land = monSpace(d.over, d.over.Base, d.over.BaseFlip)
	else
		d.land = self:_monLanding(m, d.p)
		land = monSpace(m, d.land, self:_monWantFlip(m, d.land))
	end
	self:_monTabPut(P.Land, land)
	P.Land.Visible = true
	local b = P.Boxes[m.Id]
	if b then
		self:_monTabPut(b.f, r)
		b.f.ZIndex, b.f.BackgroundTransparency = 8, 0.3
	end
end

function RailUI:_monTabDrop(d)
	local P, m = self.Main.Mon, d.m
	P.Land.Visible = false
	if not d.moved then
		if not d.size then self:_monTabSelect(P.Sel ~= m.Id and m.Id or nil) end
		return
	end
	if self.MonGrid then
		self:_tileDrop(m)
	elseif not d.size and m.Frame then
		if d.over and d.over.Frame then self:_monSwap(m, d.over) elseif d.land then self:_monDrop(m, d.land) end
	end
	P.Sig = nil
	self:_monTabOptions()
end

function RailUI:_monTabPut(f, r, dur) -- a rectangle of the screen on the small one
	local k = self.Main.Mon.K
	local x, y = math.floor(r.x * k + 0.5), math.floor(r.y * k + 0.5)
	local to = { Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(math.max(math.floor((r.x + r.w) * k + 0.5) - x, 4), math.max(math.floor((r.y + r.h) * k + 0.5) - y, 4)) }
	if dur then
		tweenEx(f, to, dur)
	else
		f.Position, f.Size = to.Position, to.Size
	end
end

function RailUI:SetMainTab(tab)
	tab = tab == "monitors" and self:HasMonitors() and "monitors" or "features"
	if self.MainTab == tab then return end
	if self._mainOpen then self:_spotMain(true) end
	self.MainTab = tab
	local M = self.Main
	if not M then return end
	if tab == "monitors" then
		for _, w in ipairs(table.clone(self._fws)) do if w.Attached then self:_closeWindow(w) end end
		if M.Search.Text ~= "" then self:_clearMainSearch() end
	elseif self.TabView ~= 3 then -- the window with the settings of a monitor: this view shows pages itself
		for _, w in ipairs(table.clone(self._fws)) do if w.Attached and not w.Custom then self:_closeWindow(w) end end
	end
	M.Narrow = nil -- the width depends on the tab: compute it again
	self:_syncNarrow()
	self:_statusApply(self._mainOpen)
	if not self._mainOpen then self:_layoutMain() else self:_spotMain(false) end
end
function RailUI:GetMainTab() return self.MainTab end
function RailUI:OpenMonitors(id) -- the tab with all arrangements, optionally with one monitor chosen
	if self._destroyed or not self:HasMonitors() then return end
	self:SetMainTab("monitors")
	if not self._mainOpen then self:OpenMain() end
	if id then self:_monTabSelect(tostring(id)) end
end

function RailUI:_monTabSelect(id)
	local P = self.Main and self.Main.Mon
	if not P then return end
	P.Sel = id
	self:_monTabList()
	self:_monTabOptions()
	P.Sig = nil
end

-- where the blocks go: three columns, two (screen, options and arrangements below each other), or one
function RailUI:_monTabLayout()
	local M = self.Main
	local P = M and M.Mon
	if not P then return end
	local on = self.MainTab == "monitors"
	P.Frame.Visible = on
	if not on then return end
	local W = M.W - 24
	local n = M.W >= TAB_WIDE and 3 or M.W >= TAB_TWO and 2 or 1
	local list = n == 3 and 156 or 146
	local mid = n == 3 and math.floor(math.clamp((W - list - 34) * 0.465, 210, 420)) or W - (n == 2 and list + 17 or 0)
	local cols = n == 3 and { { 0, list }, { list + 17, mid }, { list + mid + 34, W - list - mid - 34 } } or n == 2 and { { 0, list }, { list + 17, mid } } or { { 0, W } }
	for i, c in ipairs(P.Cols) do
		c.Visible = cols[i] ~= nil
		if cols[i] then c.Position, c.Size = UDim2.fromOffset(cols[i][1], 0), UDim2.new(0, cols[i][2], 1, 0) end
	end
	for i, l in ipairs(P.Lines) do
		l.Visible = cols[i + 1] ~= nil
		if cols[i + 1] then l.Position = UDim2.fromOffset(cols[i + 1][1] - 9, 0) end
	end
	P.List.Parent, P.List.LayoutOrder = P.Cols[1], n == 1 and 3 or 1
	P.Stage.Parent, P.Stage.LayoutOrder = P.Cols[n == 1 and 1 or 2], 1
	P.Options.Parent, P.Options.LayoutOrder = P.Cols[n == 1 and 1 or 2], 4
	P.Gallery.Parent, P.Gallery.LayoutOrder = P.Cols[n], n == 3 and 1 or 5
	local inner = mid - 6
	local sc = self:_screen()
	local k = math.min(inner / sc.X, (n == 3 and 190 or 170) / sc.Y)
	P.K, P.N, P.GalleryW, P.ListW = k, n, cols[n][2] - 6, cols[1][2] - 6
	P.Screen.Size = UDim2.fromOffset(math.floor(sc.X * k), math.floor(sc.Y * k))
	P.Stage.Size = UDim2.new(1, -4, 0, math.floor(sc.Y * k) + 2)
	P.Sig = nil
	if P.Cards[1] and P.CardsW ~= P.GalleryW then self:_monTabCards() end -- while the window is resized, too: otherwise they stick out of their column
	P.CardsW = P.GalleryW
end

function RailUI:_monTabRefresh()
	local M = self.Main
	if not M or not M.Mon or self.MainTab ~= "monitors" or not self._mainOpen then return end
	self:_monTabLayout()
	self:_monTabList()
	self:_monTabOptions()
	self:_monTabCards()
end

local function caption(parent, order, text)
	return create("TextLabel", {
		LayoutOrder = order, Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = RailUI.Upper(text), TextColor3 = Theme.SubText, Font = Theme.FontBold, TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent,
	})
end
local function clearBlock(f)
	for _, c in ipairs(f:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
end
function RailUI:_pill(parent, props, text, action, lit) -- small round button with a word
	local b = create("TextButton", {
		BackgroundColor3 = lit and Theme.Accent or Color3.new(1, 1, 1), BackgroundTransparency = lit and 0.35 or 0.9, BorderSizePixel = 0, AutoButtonColor = false, Text = text,
		TextColor3 = Theme.Text, Font = lit and Theme.FontBold or Theme.Font, TextSize = 11, TextTruncate = Enum.TextTruncate.AtEnd, Parent = parent,
	}, { corner(UDim.new(1, 0)), stroke(lit and 0.6 or 0.9) })
	for k, v in pairs(props) do b[k] = v end
	interactive(b, lit and 0.35 or 0.9, lit and 0.25 or 0.8, 0.94)
	b.Activated:Connect(action)
	return b
end

function RailUI:_monTabList()
	local P, T = self.Main.Mon, self:_t()
	clearBlock(P.List)
	local entries, on = self:_monEntries(), 0
	for _, d in ipairs(entries) do if self:_monIsOn(d) then on += 1 end end
	-- all of them off at once, and back again
	local head = caption(P.List, 0, T.monitors)
	local parked = self._monParked
	if on > 0 or parked then
		local text = on > 0 and T.monAllOff or T.monBack
		local w = textWidth(text, 10, Theme.FontBold) + 18
		self:_pill(head, { Name = "AllOff", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -4, 0.5, 0), Size = UDim2.fromOffset(w, 18), TextSize = 10, Font = Theme.FontBold }, text, function() self:ParkMonitors() end)
	end
	for i, d in ipairs(entries) do
		local lit, chosen = self:_monIsOn(d), P.Sel == d.Id
		local row = create("TextButton", {
			Name = d.Id, LayoutOrder = i, Size = UDim2.new(1, -4, 0, 30), AutoButtonColor = false, Text = "", BackgroundColor3 = chosen and Theme.Accent or Theme.Item,
			BackgroundTransparency = chosen and 0.7 or 0.95, BorderSizePixel = 0, Parent = P.List,
		}, { corner(11), stroke(chosen and 0.6 or 0.94, 1, chosen and Theme.Accent or Color3.new(1, 1, 1)) })
		local icon = create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 18, 0.5, 0), Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, Parent = row })
		if d.Icon then pcall(d.Icon, icon, lit and Theme.Text or Theme.SubText) end
		create("TextLabel", {
			Position = UDim2.fromOffset(35, 0), Size = UDim2.new(1, -35 - 27, 1, 0), BackgroundTransparency = 1, Text = d.Name, TextColor3 = lit and Theme.Text or Theme.SubText,
			Font = Theme.Font, TextSize = textWidth(d.Name, 12, Theme.Font) <= P.ListW - 64 and 12 or 11, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = row,
		})
		interactive(row, chosen and 0.7 or 0.95, chosen and 0.62 or 0.88, 0.97)
		local function set(v)
			self:_monRemember()
			self._monParked = nil
			fireCallback(d.Set, v)
		end
		row.Activated:Connect(function()
			if not lit then set(true) end
			self:_monTabSelect((not chosen or not lit) and d.Id or nil)
		end)
		local hit = create("TextButton", {
			Name = "Switch", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(30, 30), BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
			ZIndex = 3, Parent = row,
		}, { create("Frame", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(10, 10), BackgroundColor3 = Theme.Accent, BackgroundTransparency = lit and 0 or 1,
			BorderSizePixel = 0, ZIndex = 3,
		}, { corner(UDim.new(1, 0)), stroke(lit and 0.2 or 0.5, 1.5, lit and Theme.Accent or Color3.new(1, 1, 1)) }) })
		interactive(hit, 1, 1, 0.8)
		hit.Activated:Connect(function() set(not lit) end)
	end
	local more = #self._statusDefs > 0 and textHeight(T.monMore, 10, Theme.Font, P.ListW - 8) + 8 or 0
	if more > 0 then
		create("TextLabel", {
			Name = "More", LayoutOrder = 999, Size = UDim2.new(1, -4, 0, more), BackgroundTransparency = 1, Text = T.monMore, TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 10, TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Bottom, Parent = P.List,
		})
	end
	P.List.Size = UDim2.new(1, -2, 0, 19 + #entries * 33 + more)
end

-- off = remembers which ones were on, once more = exactly these come back
function RailUI:ParkMonitors()
	local on = {}
	for _, d in ipairs(self:_monEntries()) do if self:_monIsOn(d) then on[#on + 1] = d end end
	if #on > 0 then
		self._monParked = {}
		for _, d in ipairs(on) do
			self._monParked[d.Id] = true
			fireCallback(d.Set, false)
		end
	elseif self._monParked then
		for _, d in ipairs(self:_monEntries()) do if self._monParked[d.Id] then fireCallback(d.Set, true) end end
		self._monParked = nil
	end
end

function RailUI:_monTabOptions()
	local P, T = self.Main.Mon, self:_t()
	clearBlock(P.Options)
	local sel
	for _, d in ipairs(self:_monEntries()) do if d.Id == P.Sel then sel = d end end
	if not sel then P.Sel = nil end
	-- whom it applies to: the state of the chosen one, or what all of them have in common
	local who = {}
	for _, d in ipairs(sel and { sel } or self:_monEntries()) do
		if sel or self:_monIsOn(d) then
			local m = self:GetMonitor(d.Id)
			who[#who + 1] = m or monFields(d, self.MonState[d.Id] or self.MonBase)
		end
	end
	local function common(key)
		local v
		for i, m in ipairs(who) do
			if i == 1 then v = m[key] elseif v ~= m[key] then return nil end
		end
		if #who == 0 and self.MonBase then return monFields({}, self.MonBase)[key] end
		return v
	end
	local function each(fn, field, value) -- monitors that are there, and what is saved for the others. all: new ones start like this, too
		self:_monRemember()
		for _, d in ipairs(sel and { sel } or self:_monEntries()) do
			local m = self:GetMonitor(d.Id)
			if m then
				fn(m)
			else
				local st = type(self.MonState[d.Id]) == "table" and self.MonState[d.Id] or self.MonBase and table.clone(self.MonBase) or {}
				st[field] = value
				if field == "size" and st.cell then -- like one that is only switched off: its fields get this size, too
					local f = monFields(d, st)
					f.Def = d
					self:_tileResize(f)
					st.cell = f.Cell
				end
				self.MonState[d.Id] = st
			end
		end
		if not sel then
			self.MonBase = self.MonBase or {}
			self.MonBase[field] = value
		end
		self:_saveSoon()
		self:_monTabOptions()
	end

	local head = caption(P.Options, 1, sel and sel.Name or T.monEvery)
	if sel then
		local x = self:_iconButton(head, UDim2.fromOffset(20, 20), Icons.Undo, 0, UDim.new(1, 0), 0.88) -- back to all
		x.AnchorPoint, x.Position = Vector2.new(1, 0.5), UDim2.new(1, -4, 0.5, 0)
		x.Activated:Connect(function() self:_monTabSelect(nil) end)
		if sel.Page ~= nil then
			local w = textWidth(T.monPage, 10, Theme.FontBold) + 18
			self:_pill(head, { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -30, 0.5, 0), Size = UDim2.fromOffset(w, 18), TextSize = 10, Font = Theme.FontBold }, T.monPage, function()
				local id = sel.Page
				if type(id) == "function" then
					local ok, v = pcall(id)
					id = ok and v or nil
				end
				local f = id and self.Features[tostring(id)]
				if f and f.Window then self:_openEntryWindow(f.Window) elseif f then self:OpenFeatureWindow(f.Id, true) end -- beside the main window, the tab stays
			end)
		end
	end
	local function choice(order, items, value, pick)
		local f = create("Frame", {
			LayoutOrder = order, Size = UDim2.new(1, 0, 0, 27), BackgroundColor3 = Theme.Inset, BackgroundTransparency = Theme.InsetTransparency, BorderSizePixel = 0, Parent = P.Options,
		}, { corner(14), stroke(0.92) })
		local all, x = 0, 3 -- as wide as the words need it
		for _, it in ipairs(items) do all += textWidth(it[2], 11, Theme.FontBold) end
		local room = P.N == 3 and P.Cols[2].Size.X.Offset - 6 or P.Cols[P.N].Size.X.Offset - 6
		local add = (room - 6 - all) / #items
		for _, it in ipairs(items) do
			local lit = it[1] == value
			local w = textWidth(it[2], 11, Theme.FontBold) + add
			local part, from = w / (room - 6), (x - 3) / (room - 6) -- parts of the row: they fit while the window is resized, too
			local b = create("TextButton", {
				Name = tostring(it[1]), Position = UDim2.new(from, 3 - 6 * from, 0, 3), Size = UDim2.new(part, -6 * part, 1, -6), AutoButtonColor = false, Text = it[2], TextColor3 = lit and Theme.Text or Theme.SubText,
				Font = lit and Theme.FontBold or Theme.Font, TextSize = 11, BackgroundColor3 = lit and Theme.Accent or Color3.new(1, 1, 1), BackgroundTransparency = lit and 0.35 or 1, BorderSizePixel = 0, Parent = f,
			}, { corner(11) })
			interactive(b, lit and 0.35 or 1, lit and 0.25 or 0.9, 0.95)
			b.Activated:Connect(function() pick(it[1]) end)
			x += w
		end
	end
	local function line(name, order, text, id, on, tap) -- a switch
		local row = create("TextButton", {
			Name = name, LayoutOrder = order, Size = UDim2.new(1, 0, 0, 30), AutoButtonColor = false, Text = "", BackgroundColor3 = Theme.Item, BackgroundTransparency = 0.95, BorderSizePixel = 0,
			Parent = P.Options,
		}, { corner(12), stroke(0.94) })
		create("TextLabel", {
			Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -66, 1, 0), BackgroundTransparency = 1, Text = text, TextColor3 = Theme.Text, Font = Theme.Font, TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = row,
		})
		self:_switch(row, id, on)
		interactive(row, 0.95, 0.88, 0.98)
		row.Activated:Connect(tap)
	end
	line("Grid", -3, T.monGrid, "monGrid", self.MonGrid, function() -- for all of them, whichever is chosen
		self:_monRemember()
		self:SetMonitorGrid(not self.MonGrid)
	end)
	if self.MonGrid then
		local first = true
		self:_slider(P.Options, -2, {
			name = T.monGap, value = self.MonGap, min = 0, max = MON_GAP_MAX, step = 1, suffix = " px", reset = MON_GAP, widthOffset = 0,
			onChange = function(v)
				if first then self:_monRemember() end
				first = false
				self:SetMonitorGap(v)
			end,
			onCommit = function() self:_monTabOptions() end,
		}).Name = "Gap"
	end
	choice(2, { { "S", T.sizeS }, { "M", T.sizeM }, { "L", T.sizeL }, { "own", T.sizeOwn } }, common("SizeKey"), function(key)
		each(function(m) m:SetSizeKey(key) end, "size", key ~= "own" and key or nil)
	end)
	local full = common("WantFull") == true
	line("ContentOnly", 3, T.monContent, "monContentOnly", full, function()
		each(function(m) m:SetContentOnly(not full) end, "full", not full or nil)
	end)
	line("Inside", 4, T.monInside, "monInside", self.MonInside, function() -- for all of them, too
		self:_monRemember()
		self:SetMonitorInside(not self.MonInside)
	end)
	caption(P.Options, 5, T.monMenu)
	choice(6, { { "Auto", T.menuBeside }, { "Hide", T.menuGone }, { "Stay", T.menuStays } }, common("MenuMode"), function(mode)
		each(function(m) m:SetMenuMode(mode) end, "menu", mode ~= "Auto" and mode or nil)
	end)
	local foot = create("Frame", { LayoutOrder = 7, Size = UDim2.new(1, 0, 0, 27), BackgroundTransparency = 1, Parent = P.Options })
	local back = self:_pill(foot, { Name = "Undo", Size = UDim2.new(0.5, -3, 1, 0) }, T.monUndo, function()
		local shot = table.remove(self._monUndo)
		if not shot then return end
		self._monParked = nil
		self:_monApply(shot, true)
		self:_monTabRefresh()
	end)
	back.TextTransparency = #self._monUndo > 0 and 0 or 0.6
	self:_pill(foot, { Name = "Save", Position = UDim2.new(0.5, 3, 0, 0), Size = UDim2.new(0.5, -3, 1, 0) }, T.monSave, function() self:SaveMonitorSet() end)
	P.Options.Size = UDim2.new(1, -4, 0, 30 + 30 + 16 + 27 + 30 + 16 + 27 + 27 + 7 * 6 + (self.MonGrid and 62 or 0))
end

-- your own arrangements: which monitors are on, where, how big
function RailUI:SaveMonitorSet(name)
	local shot = self:_monShot()
	for id, on in pairs(shot.on) do if not on then shot.st[id] = nil end end
	local n = 0
	for _, s in ipairs(self.MonSets) do n = math.max(n, tonumber(s.N) or 0) end
	table.insert(self.MonSets, { N = n + 1, Name = name and tostring(name) or nil, Shot = shot })
	self:_saveSoon()
	self:_monTabCards()
end
function RailUI:ApplyMonitorSet(i)
	local s = self.MonSets[i]
	if not s then return end
	self:_monRemember()
	self._monParked = nil
	self:_monApply(s.Shot)
	self:_monTabRefresh()
end

-- the arrangements as small pictures. the cards stay for good: a refresh or another width of the window only moves them, so no picture is ever gone.
-- new ones are painted one per frame
function RailUI:_monTabCards()
	local M, T = self.Main, self:_t()
	local P = M and M.Mon
	if not P or not P.GalleryW then return end
	local look = {}
	for _, k in ipairs({ "Item", "Inset", "Accent", "Text", "SubText" }) do
		local c = Theme[k]
		look[#look + 1] = string.format("%.3f,%.3f,%.3f", c.R, c.G, c.B)
	end
	look = table.concat(look, " ") .. Theme.InsetTransparency .. tostring(Theme.Font) .. tostring(Theme.FontBold)
	if look ~= P.Look then -- other colors: all of them new
		P.Look, P.CardOf, P.Titles = look, {}, {}
		clearBlock(P.Gallery)
	end
	local W, sc = P.GalleryW, self:_screen()
	local gap = 6
	local cols = math.max(math.floor((W + gap) / 84), 2)
	local cw = math.floor((W - (cols - 1) * gap) / cols)
	local k = math.min((cw - 8) / sc.X, 84 / sc.Y)
	local pw, ph = math.floor(sc.X * k), math.floor(sc.Y * k)
	local ch = ph + 23
	local y, col = 0, 0
	local used = {}
	P.Cards = {}
	local function title(key, text)
		if col > 0 then y, col = y + ch + gap, 0 end
		local c = P.Titles[key]
		if not c then
			c = caption(P.Gallery, 0, text)
			P.Titles[key] = c
		end
		used[c] = true
		c.Text, c.Position = RailUI.Upper(text), UDim2.fromOffset(0, y)
		y += 19
	end
	-- key: what the card belongs to (one of your own arrangements keeps its card when another one is removed)
	local function card(key, id, name, tap, remove)
		local c = P.CardOf[key]
		if not c then
			c = {}
			P.CardOf[key] = c
			c.f = create("TextButton", {
				AutoButtonColor = false, Text = "", BackgroundColor3 = Theme.Item, BackgroundTransparency = 0.94, BorderSizePixel = 0, Parent = P.Gallery,
			}, { corner(11) })
			c.edge = stroke(0.93)
			c.edge.Parent = c.f
			c.view = create("Frame", {
				Name = "View", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 4), BackgroundColor3 = Theme.Inset,
				BackgroundTransparency = math.clamp(Theme.InsetTransparency - 0.1, 0, 0.9), BorderSizePixel = 0, ClipsDescendants = true, Parent = c.f,
			}, { corner(7) })
			c.label = create("TextLabel", {
				Position = UDim2.new(0, 2, 1, -18), Size = UDim2.new(1, -4, 0, 16), BackgroundTransparency = 1, Text = name, TextColor3 = Theme.SubText,
				Font = Theme.Font, TextSize = 10, TextTruncate = Enum.TextTruncate.AtEnd, Parent = c.f,
			})
			interactive(c.f, 0.94, 0.86, 0.95)
			c.f.Activated:Connect(function() c.tap() end)
			if remove then
				local x = self:_iconButton(c.f, UDim2.fromOffset(22, 22), Icons.Undo, 0, UDim.new(1, 0), 0.75)
				x.AnchorPoint, x.Position, x.ZIndex = Vector2.new(1, 0), UDim2.new(1, -1, 0, 1), 4
				x.Activated:Connect(function() c.remove() end)
			end
		end
		used[c.f] = true
		c.id, c.tap, c.remove = id, tap, remove
		c.f.Name, c.label.Text = id, name
		c.f.Position, c.f.Size = UDim2.fromOffset(col * (cw + gap), y), UDim2.fromOffset(cw, ch)
		c.view.Size = UDim2.fromOffset(pw, ph)
		if c.k ~= k then
			c.k = k
			self:_monTabPlace(c)
		end
		P.Cards[#P.Cards + 1] = c
		col += 1
		if col == cols then y, col = y + ch + gap, 0 end
		return c
	end
	if #self.MonSets > 0 then
		title("mine", T.monMine)
		for i, s in ipairs(self.MonSets) do
			local c = card(s, "set" .. i, s.Name or T.monSet:format(tonumber(s.N) or i), function() self:ApplyMonitorSet(i) end, function()
				table.remove(self.MonSets, i)
				self:_saveSoon()
				self:_monTabCards()
			end)
			c.shot = s.Shot
		end
	end
	title("places", T.monPlaces)
	local bar = self:_barRest()
	local room = { Above = bar.y, Below = sc.Y - bar.y - bar.h, Left = (bar.x - 20) * 0.45, Right = (sc.X - bar.x - bar.w - 20) * 0.45 }
	for _, def in ipairs(RailUI.MonitorLayouts) do
		if not def.side or room[def.side] >= 60 or self.MonLayout == def.id then -- a side of the bar without room looks like another one
			card(def.id, def.id, T["lay_" .. def.id] or def.id, function()
				self:_monRemember()
				self:SetMonitorLayout(def.id)
				self:_monTabLit()
			end)
		end
	end
	card("free", "free", T.lay_free, function() -- everyone stays where he is
		self:_monRemember()
		self:SetMonitorLayout(nil)
		self:_monTabLit()
	end)
	if col > 0 then y += ch + gap end
	P.Gallery.Size = UDim2.new(1, -4, 0, y)
	for key, c in pairs(P.CardOf) do
		if not used[c.f] then
			c.f:Destroy()
			P.CardOf[key] = nil
		end
	end
	for key, c in pairs(P.Titles) do
		if not used[c] then
			c:Destroy()
			P.Titles[key] = nil
		end
	end
	P.CardSig = nil
	self:_monTabLit()
end
function RailUI:_monTabLit() -- which arrangement is the one right now
	local P = self.Main and self.Main.Mon
	if not P then return end
	for _, c in ipairs(P.Cards) do
		local lit = c.id == (self.MonLayout or "free")
		c.edge.Color, c.edge.Transparency, c.edge.Thickness = lit and Theme.Accent or Color3.new(1, 1, 1), lit and 0.1 or 0.93, lit and 1.5 or 1
		c.label.TextColor3, c.label.Font = lit and Theme.Text or Theme.SubText, lit and Theme.FontBold or Theme.Font
	end
	P.Sig = nil
end

-- one card: the bar and the monitors
function RailUI:_monTabPaint(c)
	local list
	if c.shot then
		list = self:_monPicture(c.shot.layout, c.shot)
	elseif c.id == "free" then
		list = {}
		for _, d in ipairs(self:_monEntries()) do
			local m = self:GetMonitor(d.Id)
			if m and m.Frame and m.Base and not m.Closing then list[#list + 1] = { d = d, r = monSpace(m, m.Base, m.BaseFlip), full = m.Full } end
		end
	else
		list = self:_monPicture(c.id)
	end
	-- one box for each, it stays as long as its monitor is in the picture: its icon does not load again
	c.boxes = c.boxes or {}
	local function box(id, r, color, rad, z)
		local b = c.boxes[id]
		if not b then
			b = { f = create("Frame", { Name = id, BackgroundColor3 = color, BackgroundTransparency = 0.45, BorderSizePixel = 0, ZIndex = z, Parent = c.view }, { corner(rad) }) }
			c.boxes[id] = b
		end
		b.r, b.seen = r, true
		return b
	end
	box("Bar", self:_barRest(), Color3.new(1, 1, 1), UDim.new(1, 0), 3)
	for _, it in ipairs(list) do box("mon." .. it.d.Id, it.r, Theme.Accent, 3, 2).icon = it.d.Icon end
	for id, b in pairs(c.boxes) do
		if b.seen then
			b.seen = nil
		else
			b.f:Destroy()
			c.boxes[id] = nil
		end
	end
	self:_monTabPlace(c)
end
function RailUI:_monTabPlace(c) -- the boxes of a card, as big as the card is
	local k = c.k
	for _, b in pairs(c.boxes or {}) do
		local r = b.r
		local x, y = math.floor(r.x * k + 0.5), math.floor(r.y * k + 0.5)
		b.f.Position = UDim2.fromOffset(x, y)
		b.f.Size = UDim2.fromOffset(math.max(math.floor((r.x + r.w) * k + 0.5) - x, 3), math.max(math.floor((r.y + r.h) * k + 0.5) - y, 3))
		local small = math.min(r.w, r.h) * k
		if b.icon and small >= 9 and not b.pic then
			b.pic = create("Frame", { Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, ZIndex = 3, Parent = b.f })
			b.scale = create("UIScale", { Parent = b.pic })
			pcall(b.icon, b.pic, Color3.new(1, 1, 1))
			for _, o in ipairs(b.pic:GetDescendants()) do if o:IsA("GuiObject") then o.ZIndex = 3 end end
		end
		if b.pic then b.pic.Visible, b.scale.Scale = small >= 9, math.clamp(small / 24, 0.42, 0.7) end
	end
end

-- every frame while the tab is open: the small screen follows, the cards are painted again when something changed
function RailUI:_monTabTick()
	local M = self.Main
	local P = M and M.Mon
	if not P or self.MainTab ~= "monitors" or not self._mainOpen or not M.Frame.Visible or not P.K then return end
	local bar, sc = self:_barRest(), self:_screen()
	local a, b = { P.Sel or "", self.MonLayout or "", tostring(self.MonGrid) }, { tostring(self.MonGrid) } -- small screen, cards
	local function put(t, r) t[#t + 1] = string.format("%.0f,%.0f,%.0f,%.0f", r.x, r.y, r.w, r.h) end
	put(a, bar)
	put(b, bar)
	b[#b + 1] = sc.X .. "x" .. sc.Y .. (P.GalleryW or 0)
	local on = {}
	for _, d in ipairs(self:_monEntries()) do
		if self:_monIsOn(d) then on[#on + 1] = d.Id end
		local m = self:GetMonitor(d.Id)
		if m and m.Frame and m.Base and not m.Closing then
			a[#a + 1] = d.Id .. tostring(m.Tile or m.Full)
			put(a, monSpace(m, m.Base, m.BaseFlip))
			b[#b + 1] = d.Id .. m.WantW .. "x" .. m.WantH .. tostring(m.Tile or m.Full) .. self:_monRank(m)
		end
	end
	on = table.concat(on, ",")
	if on ~= P.On then -- one was switched on or off
		P.On = on
		self:_monTabList()
		self:_monTabOptions()
	end
	local sig = table.concat(a, "|")
	if sig ~= P.Sig then
		local first = P.Sig == nil
		P.Sig = sig
		self:_monTabStage(first)
	end
	sig = table.concat(b, "|")
	if sig ~= P.CardSig then
		P.CardSig, P.CardAt, P.Todo = sig, os.clock(), {}
		for i, c in ipairs(P.Cards) do P.Todo[i] = c end
	elseif #P.Todo > 0 and not P.Drag and os.clock() - P.CardAt > (P.Painted and 0.12 or 0) then
		self:_monTabPaint(table.remove(P.Todo, 1))
		if #P.Todo == 0 then P.Painted = true end
	end
	if P.FreeSig ~= P.Sig and #P.Todo == 0 and not P.Drag then -- the card "as it is" shows the places of right now
		P.FreeSig = P.Sig
		for _, c in ipairs(P.Cards) do if c.id == "free" then self:_monTabPaint(c) end end
	end
end

function RailUI:_monTabStage(instant)
	local P, sc, k, T = self.Main.Mon, self:_screen(), self.Main.Mon.K, self:_t()
	clearBlock(P.Back)
	local function rect(r, t, rad)
		local f = create("Frame", { BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = t, BorderSizePixel = 0, Parent = P.Back }, { corner(rad) })
		self:_monTabPut(f, r)
		return f
	end
	for _, o in ipairs(self:_monButtons()) do
		if o.w < sc.X * 0.6 then rect({ x = o.x, y = o.y + 8, w = o.w - 4, h = math.max(o.h - 16, 10) }, 0.93, 6) end -- the buttons of Roblox
	end
	local jump = self:_monJump()
	if jump then rect(jump, 0.93, UDim.new(1, 0)) end
	rect({ x = sc.X / 2 - 14, y = sc.Y * 0.42, w = 28, h = 28 }, 0.93, UDim.new(1, 0)) -- you
	rect({ x = sc.X / 2 - 22, y = sc.Y * 0.42 + 32, w = 44, h = 62 }, 0.93, 5)
	rect(self:_barRest(), 0.5, UDim.new(1, 0)).Name = "Bar"

	local seen, chosen = {}, nil
	for _, d in ipairs(self:_monEntries()) do
		local m = self:GetMonitor(d.Id)
		if m and m.Frame and m.Base and not m.Closing then
			seen[d.Id] = true
			local b, r = P.Boxes[d.Id], monSpace(m, m.Base, m.BaseFlip)
			local lit = P.Sel == d.Id
			if not b then
				b = {}
				b.f = create("TextButton", { Name = d.Id, AutoButtonColor = false, Text = "", BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 5, Parent = P.Screen }, { corner(6) })
				b.edge = stroke(0.4)
				b.edge.Parent = b.f
				b.head = create("Frame", { Name = "Head", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.6, BorderSizePixel = 0, Size = UDim2.new(1, -8, 0, 1), ZIndex = 5, Parent = b.f })
				b.icon = create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(20, 20), BackgroundTransparency = 1, ZIndex = 6, Parent = b.f })
				b.scale = create("UIScale", { Parent = b.icon })
				if d.Icon then pcall(d.Icon, b.icon, Color3.new(1, 1, 1)) end
				for _, o in ipairs(b.icon:GetDescendants()) do if o:IsA("GuiObject") then o.ZIndex = 6 end end
				b.f.InputBegan:Connect(function(input)
					local mon = self:GetMonitor(d.Id)
					if not isPress(input) or P.Drag or not mon or not mon.Frame or not mon.Base then return end
					P.Drag = { m = mon, input = input, start = Vector2.new(input.Position.X, input.Position.Y), from = mon.Base }
					self:_monTabHold(true)
				end)
				P.Boxes[d.Id] = b
				self:_monTabPut(b.f, r)
			elseif not (P.Drag and P.Drag.moved and not P.Drag.size and P.Drag.m == m) then
				self:_monTabPut(b.f, r, instant and 0.03 or 0.28) -- 0.03: ends a glide that is still on its way to another place
			end
			b.f.ZIndex = lit and 6 or 5
			b.f.BackgroundColor3, b.f.BackgroundTransparency = lit and Theme.Accent or Color3.new(1, 1, 1), lit and 0.55 or 0.8
			b.edge.Color, b.edge.Transparency, b.edge.Thickness = lit and Theme.Accent or Color3.new(1, 1, 1), lit and 0 or 0.45, lit and 1.5 or 1
			b.head.Visible = not m.Full and not m.Tile
			b.head.Position = m.BaseFlip and UDim2.new(0, 4, 1, -math.floor(MON_HEAD * k)) or UDim2.fromOffset(4, math.floor(MON_HEAD * k))
			b.scale.Scale = math.clamp(math.min(r.w, r.h) * k / 30, 0.5, 1.1)
			if lit then chosen = r end
		end
	end
	for id, b in pairs(P.Boxes) do
		if not seen[id] then
			b.f:Destroy()
			P.Boxes[id] = nil
		end
	end
	P.Corner.Visible = chosen ~= nil
	if chosen then
		local at = UDim2.fromOffset(math.floor(math.min((chosen.x + chosen.w) * k, P.Screen.Size.X.Offset - 7)), math.floor(math.min((chosen.y + chosen.h) * k, P.Screen.Size.Y.Offset - 7)))
		tweenEx(P.Corner, { Position = at }, (instant or P.Drag) and 0.03 or 0.28)
	end
	P.Hint.Visible = (next(seen) == nil or not self.MonKnown) and P.Screen.Size.X.Offset >= 180
	P.Hint.Text = next(seen) == nil and T.monNone or self.MonGrid and T.monHelpGrid or T.monHelp
end

--// a status as a monitor: the button in the corner of its picture puts it on the screen -----------------------------------
function RailUI:_statusMonId(def) return "status:" .. tostring(def._first or def.Category) end

function RailUI:_statusEntry(def) -- its line in the tab "Monitors"
	local id = self:_statusMonId(def)
	for _, d in ipairs(self._monDefs) do if d.Id == id then return d end end
	local f = def._first and self.Features[def._first]
	local entry = {
		Id = id, Sort = 500, Name = def.Title, Icon = f and type(f.Icon) == "function" and f.Icon or TabIcons.Status, Page = def._first, Docked = false,
		Size = Vector2.new(222, 236), Sizes = { S = Vector2.new(190, 150), M = Vector2.new(222, 236), L = Vector2.new(286, 330) }, MinSize = Vector2.new(170, 112),
	}
	entry.Get = function()
		local m = self:GetMonitor(id)
		return m ~= nil and m.WantShown == true
	end
	entry.Set = function(on)
		local m = self:GetMonitor(id)
		if not m and on then
			m = self:AddMonitor({
				Id = id, Name = def.Title, Icon = entry.Icon, Page = entry.Page, Size = entry.Size, Sizes = entry.Sizes, MinSize = entry.MinSize, KeepVisible = true, Docked = false,
				Pos = Vector2.new(0, 0.4),
				Build = function(body, mon) self:_statusDraw(def, body, mon) end,
				Release = function(_, mon)
					for _, c in ipairs(mon.Host and mon.Host.Conns or {}) do c:Disconnect() end
					mon.Host = nil
				end,
			})
		end
		if m then if on then m:Show() else m:Hide() end end
	end
	return self:AddMonitorEntry(entry)
end

function RailUI:SetStatusMonitor(def, on)
	local id = self:_statusMonId(def)
	self.MonStatus[id] = on and true or nil
	self:_saveSoon()
	if on then
		self:_statusEntry(def).Set(true)
	else
		self:RemoveMonitor(id)
		self:RemoveMonitorEntry(id)
	end
	for _, H in ipairs(self:_statusHosts(def)) do if H.Paint then H.Paint() end end
end
function RailUI:_statusHosts(def) -- where it is drawn right now
	local out = {}
	local M = self.Main
	if M and M.StatusHost and M.StatusHost.Def == def then out[1] = M.StatusHost end
	for _, H in pairs(def._hosts or {}) do if H.Def == def then out[#out + 1] = H end end
	return out
end
function RailUI:_statusButton(def, H) -- column: beside the title. window (it has no title): a line below the picture
	local b
	if H.NoTitle then
		b = self:_pill(H.Scroll, { Name = "ToScreen", LayoutOrder = 3, Size = UDim2.new(1, 0, 0, 28) }, self:_t().monShow, function() self:SetStatusMonitor(def, not self.MonStatus[self:_statusMonId(def)]) end)
	else
		local title = H.Scroll:FindFirstChild("StatusTitle")
		if not title then return end
		b = self:_iconButton(title, UDim2.fromOffset(26, 26), Icons.Monitors, 0, UDim.new(1, 0), 0.9)
		b.Name, b.AnchorPoint, b.Position = "ToScreen", Vector2.new(1, 0.5), UDim2.new(1, -2, 0.5, 0)
		b.Activated:Connect(function() self:SetStatusMonitor(def, not self.MonStatus[self:_statusMonId(def)]) end)
	end
	H.Paint = function()
		if not b.Parent then return end
		local on = self.MonStatus[self:_statusMonId(def)] == true
		b.BackgroundColor3, b.BackgroundTransparency = on and Theme.Accent or Color3.new(1, 1, 1), on and 0.35 or 0.9
	end
	H.Paint()
end

-- the picture if there is room for it, the values below it. no CanvasGroup: the text stays sharp, soft edges come from SoftEdges
function RailUI:_statusDraw(def, body, mon)
	local scroll = create("ScrollingFrame", {
		Name = "Status", Position = UDim2.fromOffset(6, 5), Size = UDim2.new(1, -12, 1, -10), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.new(),
		ZIndex = 3, Parent = body,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }),
		create("UIPadding", { PaddingTop = UDim.new(0, 0), PaddingBottom = UDim.new(0, 4) }),
	})
	bindCanvas(scroll)
	local edges = RailUI.SoftEdges(scroll)
	local shown, tok = nil, 0
	local function fill()
		local f = mon.Frame
		if not f or not body.Parent then return end
		local w = f.Size.X.Offset - 2 * MON_PAD - 12
		local h = f.Size.Y.Offset + body.Size.Y.Offset - 10
		-- the picture comes first, the rows below it can be scrolled to. too low for all of it: smaller. only one field high: just the rows
		local picW = math.floor(math.min(w, h / 0.66))
		local picture = def.Preview ~= nil and (picW >= 100 or not def.Rows)
		local key = math.floor(w) .. tostring(picture) .. (picture and picW or 0)
		if key == shown then return end
		shown = key
		if mon.Host then self:_statusClear(mon.Host) end
		mon.Host = {
			Scroll = scroll, W = w, PicW = picW >= 100 and picW < w and picW or nil, NoTitle = true, NoPicture = not picture, Mon = true, Conns = {},
			Alive = function() return not self._destroyed and mon.Frame ~= nil and not mon.Gated and not mon.Closing and self.Gui.Enabled end,
		}
		self:_statusFill(mon.Host, def)
		edges()
		task.defer(edges)
	end
	local function later()
		tok += 1
		local mine = tok
		task.delay(0.12, function() if mine == tok then fill() end end)
	end
	mon:Connect(mon.Frame:GetPropertyChangedSignal("Size"), later)
	mon:Connect(body:GetPropertyChangedSignal("Size"), later) -- the header came into the window
	fill()
end

--// tutorial: dims the screen, leaves a hole over the real button and says what it does -----------------------------------
--[[
    rail:ShowTour({
        Id = "mine",                -- shown once, then never again (saved). without an Id, or with Force = true: always
        Steps = { {                 -- a list, or a function(rail) that returns one (it is asked again after a change of the language)
            Title = "Home", Text = "Opens the main window",
            Anchor = function() return button end, -- what it points at: a GuiObject, a list of them (all of them together) or nil. asked again and again
            Main = true,            -- true: the main window is open for this step, false: it is closed. nil: as it is
            Hint = "tap",           -- "tap" | "hold" | "drag": shows the movement of the finger
            Before = fn, After = fn,
        } },
        Clear = true,               -- free feature windows are out of sight meanwhile (what it points at lies below them)
        Done = function(finished) end, -- finished = false: something else came in between
    })  -> true when it is shown
    rail:CloseTour()  rail:IsTourOpen()  rail:TourSeen(id)
    rail:StartTour(force)  rail:AutoTour()   the built-in one about the bar and the main window
]]
do
local PAD, GAP, EDGE = 6, 14, 10

function RailUI:IsTourOpen() return self._tour ~= nil end
function RailUI:TourSeen(id) return self.Tours[id] == true end

local function shown(self, o)
	local cur = o
	while cur do
		if cur:IsA("GuiObject") and not cur.Visible then return false end
		if cur:IsA("ScreenGui") then return cur.Enabled and o.AbsoluteSize.X > 0 and o.AbsoluteSize.Y > 0 end
		cur = cur.Parent
	end
	return false
end

-- the rectangle around what the step points at, nil = nothing to be seen
function RailUI:_tourRect(T)
	local st = T.steps[T.i]
	if not st.Anchor then return nil end
	local now = os.clock()
	if not T.at or now > T.at then -- the button may have been drawn again
		T.at = now + 0.15
		local ok, a = pcall(st.Anchor)
		T.targets = ok and a and (typeof(a) == "Instance" and { a } or a) or {}
	end
	local o = monGuiOrigin(self.Gui)
	local x0, y0, x1, y1
	for _, t in ipairs(T.targets) do
		if shown(self, t) then
			local b = monRect(t, o)
			x0, y0 = math.min(x0 or b.x, b.x), math.min(y0 or b.y, b.y)
			x1, y1 = math.max(x1 or b.x, b.x + b.w), math.max(y1 or b.y, b.y + b.h)
		end
	end
	if not x0 then return nil end
	local sc = self:_screen()
	x0, y0, x1, y1 = math.max(x0 - PAD, 2), math.max(y0 - PAD, 2), math.min(x1 + PAD, sc.X - 2), math.min(y1 + PAD, sc.Y - 2)
	if x1 - x0 < 8 or y1 - y0 < 8 then return nil end
	return { x = x0, y = y0, w = x1 - x0, h = y1 - y0 }
end

-- where the card goes: next to the hole, never on it if there is any room
local function cardSpot(sc, W, H, r)
	local mx, my = math.max(sc.X - EDGE - W, EDGE), math.max(sc.Y - EDGE - H, EDGE)
	if not r then return math.floor(math.max((sc.X - W) / 2, 0)), math.floor(math.max((sc.Y - H) / 2, 0)) end
	local cx, cy = r.x + r.w / 2 - W / 2, r.y + r.h / 2 - H / 2
	local best, bx, by
	for i, p in ipairs({ { cx, r.y + r.h + GAP }, { cx, r.y - GAP - H }, { r.x + r.w + GAP, cy }, { r.x - GAP - W, cy } }) do
		local x, y = math.clamp(p[1], EDGE, mx), math.clamp(p[2], EDGE, my)
		local ox = math.min(x + W, r.x + r.w) - math.max(x, r.x)
		local oy = math.min(y + H, r.y + r.h) - math.max(y, r.y)
		local cost = (ox > 0 and oy > 0 and ox * oy * 10 or 0) + i
		if not best or cost < best then best, bx, by = cost, x, y end
	end
	return math.floor(bx), math.floor(by)
end

function RailUI:ShowTour(def, at, was)
	if self._destroyed or not self.Gui or self._setup or self._rebuilding or self._dialog or self._tour then return false end
	if def.Id and not def.Force and self.Tours[def.Id] then return false end
	local steps = def.Steps
	if type(steps) == "function" then steps = steps(self) end
	if #steps == 0 then return false end
	local T = { def = def, steps = steps, i = 0, open = self._mainOpen, tab = self.MainTab, a = 0 }
	if was then T.open, T.tab, T.a = was.open, was.tab, 1 end
	self._tour = T
	T.hid = {}
	if def.Clear then
		for _, w in ipairs(self._fws) do
			if not w.Attached and not w.Closing and w.Frame.Visible then
				w.Frame.Visible = false
				table.insert(T.hid, w)
			end
		end
	end
	self._drag = nil -- a finger that is still on the bar
	local S = self:_t()

	T.Root = create("Frame", { Name = "Tour", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 84, Parent = self.Gui })
	self:_bleed(T.Root)
	local shield = create("TextButton", { -- nothing below it can be pressed
		Name = "Shield", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Active = true, ZIndex = 1, Parent = T.Root,
	})
	self:_bleed(shield, true)
	T.Dims = {}
	for i = 1, 4 do
		T.Dims[i] = create("Frame", { Name = "Dim", BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2, Parent = T.Root })
	end
	T.RingLine = stroke(0.1, 2, Theme.Accent)
	T.Ring = create("Frame", { Name = "Ring", BackgroundTransparency = 1, Visible = false, ZIndex = 3, Parent = T.Root }, { corner(4), T.RingLine })
	T.FingerLine = stroke(0.2, 2)
	T.Finger = create("Frame", {
		Name = "Finger", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.6, BorderSizePixel = 0, Visible = false, ZIndex = 4, Parent = T.Root,
	}, { corner(UDim.new(1, 0)), T.FingerLine })

	T.Card = create("Frame", { Name = "Card", BackgroundTransparency = 1, ZIndex = 5, Parent = T.Root })
	glassLayer(T.Card, 20, { transparency = 0.03 })
	T.Title = create("TextLabel", {
		Name = "Title", Position = UDim2.fromOffset(16, 13), BackgroundTransparency = 1, Text = "", TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = 16,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6, Parent = T.Card,
	})
	T.Text = create("TextLabel", {
		Name = "Text", Position = UDim2.fromOffset(16, 38), BackgroundTransparency = 1, Text = "", TextColor3 = Theme.Text, TextTransparency = 0.15, Font = Theme.Font, TextSize = 13,
		TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 6, Parent = T.Card,
	})
	T.Count = create("TextLabel", {
		Name = "Count", AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 16, 1, -12), Size = UDim2.fromOffset(60, 32), BackgroundTransparency = 1, Text = "", TextColor3 = Theme.SubText,
		Font = Theme.Font, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 6, Parent = T.Card,
	})
	T.skipW = textWidth(S.skip, 13, Theme.Font) + 20
	T.Skip = create("TextButton", {
		Name = "Skip", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 7), Size = UDim2.fromOffset(T.skipW, 32), BackgroundTransparency = 1, Text = S.skip,
		TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 13, AutoButtonColor = false, ZIndex = 7, Parent = T.Card,
	})
	T.nextW = math.max(textWidth(S.continue_, 13, Theme.FontBold), textWidth(S.tourDone, 13, Theme.FontBold), 56) + 28
	T.Next = create("TextButton", {
		Name = "Next", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -12, 1, -12), Size = UDim2.fromOffset(T.nextW, 32), BackgroundColor3 = Theme.Accent, BackgroundTransparency = 0.15,
		BorderSizePixel = 0, Text = S.continue_, TextColor3 = Theme.Text, Font = Theme.FontBold, TextSize = 13, AutoButtonColor = false, ZIndex = 7, Parent = T.Card,
	}, { corner(UDim.new(1, 0)) })
	T.Back = create("TextButton", {
		Name = "Back", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -12 - T.nextW, 1, -12), Size = UDim2.fromOffset(textWidth(S.back, 13, Theme.Font) + 24, 32), BackgroundTransparency = 1,
		Text = S.back, TextColor3 = Theme.SubText, Font = Theme.Font, TextSize = 13, AutoButtonColor = false, ZIndex = 7, Parent = T.Card,
	})
	interactive(T.Next, 0.15, 0, 0.95)
	interactive(T.Back, nil, nil, 0.95)
	interactive(T.Skip, nil, nil, 0.95)
	T.Next.Activated:Connect(function()
		if self._tour ~= T then return end
		if T.i >= #T.steps then self:CloseTour() else self:_tourGo(T.i + 1) end
	end)
	T.Back.Activated:Connect(function() if self._tour == T and T.i > 1 then self:_tourGo(T.i - 1) end end)
	T.Skip.Activated:Connect(function() if self._tour == T then self:CloseTour() end end)

	self:_tourGo(math.clamp(at or 1, 1, #steps))
	T.conn = RunService.RenderStepped:Connect(function(dt)
		if self._destroyed or self._tour ~= T then
			T.conn:Disconnect()
			return
		end
		self:_tourFrame(T, dt)
	end)
	table.insert(self._conns, T.conn)
	self:_tourFrame(T, 0)
	return true
end

function RailUI:_tourGo(i)
	local T = self._tour
	if not T then return end
	local S = self:_t()
	local old = T.steps[T.i]
	if old and old.After then pcall(old.After) end
	T.i, T.at = i, nil
	local st = T.steps[i]
	self:_open(nil)
	if st.Main == true and not self._mainOpen then self:OpenMain() elseif st.Main == false and self._mainOpen then self:CloseMain() end
	if st.Before then pcall(st.Before) end
	if self._tour ~= T then return end
	T.Title.Text, T.Text.Text = st.Title or "", st.Text or ""
	T.Count.Text = #T.steps > 1 and S.tourOf:format(i, #T.steps) or ""
	T.Next.Text = i == #T.steps and S.tourDone or S.continue_
	T.Back.Visible, T.Skip.Visible = i > 1, i < #T.steps
	T.sc = nil
	T.t0 = os.clock()
end

function RailUI:_tourFrame(T, dt)
	local st, sc, M = T.steps[T.i], self:_screen(), self.Main
	if T.sc ~= sc then -- another step, or the phone was turned
		T.sc = sc
		T.W = math.floor(math.min(304, sc.X - 2 * EDGE))
		local textH = textHeight(T.Text.Text, 13, Theme.Font, T.W - 32)
		T.H = math.floor(38 + textH + 14 + 32 + 12)
		T.Title.Size = UDim2.fromOffset(T.W - 24 - (T.Skip.Visible and T.skipW or 0), 20)
		T.Text.Size = UDim2.fromOffset(T.W - 32, textH + 2)
		T.Card.Size = UDim2.fromOffset(T.W, T.H)
	end
	-- the bar becomes the window (or back): wait until the button stands still
	local busy = M ~= nil and (M.Morph ~= nil or M.Frame.Visible and M.Scale.Scale ~= 1)
	local goal = nil
	if not busy then goal = self:_tourRect(T) end
	T.a = math.min(T.a + dt / 0.22, 1)
	local k = 1 - math.exp(-math.min(dt, 0.05) * 16)
	local r = T.r
	if goal then
		if r and T.on then
			for _, f in ipairs({ "x", "y", "w", "h" }) do
				local d = goal[f] - r[f]
				r[f] = math.abs(d) < 0.4 and goal[f] or r[f] + d * k
			end
		else
			r = { x = goal.x, y = goal.y, w = goal.w, h = goal.h }
		end
	end
	T.r, T.on = r, goal ~= nil
	T.f = math.clamp((T.f or 0) + (goal and dt or -dt) / 0.15, 0, 1) -- the hole
	local dim = 1 - 0.55 * T.a
	local d, B = T.Dims, RailUI.BLEED -- up to the edges of the glass, beside the notch too
	for i = 1, 4 do d[i].BackgroundTransparency = dim end
	if goal then
		local x0, y0, x1, y1 = math.floor(r.x + 0.5), math.floor(r.y + 0.5), math.floor(r.x + r.w + 0.5), math.floor(r.y + r.h + 0.5)
		d[1].Position, d[1].Size = UDim2.fromOffset(-B, -B), UDim2.new(1, 2 * B, 0, B + y0)
		d[2].Position, d[2].Size = UDim2.fromOffset(-B, y1), UDim2.new(1, 2 * B, 1, B - y1)
		d[3].Position, d[3].Size = UDim2.fromOffset(-B, y0), UDim2.fromOffset(B + x0, y1 - y0)
		d[4].Position, d[4].Size = UDim2.fromOffset(x1, y0), UDim2.new(1, B - x1, 0, y1 - y0)
		T.Ring.Position, T.Ring.Size = UDim2.fromOffset(x0, y0), UDim2.fromOffset(x1 - x0, y1 - y0)
		T.RingLine.Transparency = 1 - (0.75 + 0.2 * math.sin(os.clock() * 4)) * T.f
	else
		d[1].Position, d[1].Size = UDim2.fromOffset(-B, -B), UDim2.new(1, 2 * B, 1, 2 * B)
		for i = 2, 4 do d[i].Size = UDim2.new() end
	end
	T.Ring.Visible = goal ~= nil

	-- the finger
	T.Finger.Visible = goal ~= nil and st.Hint ~= nil
	if T.Finger.Visible then
		local x, y, size, fill = r.x + r.w / 2, r.y + r.h / 2, 26, 0.6
		local t = os.clock() - T.t0
		if st.Hint == "drag" then
			local p = (t % 2) / 2
			local go = math.clamp((p - 0.15) / 0.55, 0, 1)
			go = go * go * (3 - 2 * go)
			x += (x > sc.X / 2 and -44 or 44) * go
			fill = p > 0.85 and 0.6 + 0.4 * (p - 0.85) / 0.15 or 0.6
		elseif st.Hint == "hold" then -- one second down, the circle fills
			local p = math.clamp((t % 2.2) / 1.2, 0, 1)
			size, fill = 18 + 26 * p, 0.85 - 0.4 * p
		else
			local p = (t % 1.4) / 1.4
			size, fill = 12 + 24 * math.min(p * 1.6, 1), 0.55 + 0.45 * math.min(p * 1.6, 1)
		end
		T.Finger.Position, T.Finger.Size = UDim2.fromOffset(x, y), UDim2.fromOffset(size, size)
		T.Finger.BackgroundTransparency, T.FingerLine.Transparency = fill, math.clamp((fill - 0.5) * 2, 0.15, 1)
	end

	if not busy or not T.x then
		local x, y = cardSpot(sc, T.W, T.H, goal)
		if T.x and dt > 0 then
			T.x, T.y = T.x + (x - T.x) * k, T.y + (y - T.y) * k
			if math.abs(x - T.x) < 0.5 then T.x = x end
			if math.abs(y - T.y) < 0.5 then T.y = y end
		else
			T.x, T.y = x, y
		end
	end
	T.Card.Position = UDim2.fromOffset(math.floor(T.x + 0.5), math.floor(T.y + 0.5))
end

-- takes the picture away, nothing else (the UI is built again, another language)
function RailUI:_tourDrop()
	local T = self._tour
	if not T then return end
	self._tour = nil
	if T.conn then T.conn:Disconnect() end
	for _, w in ipairs(T.hid) do if w.Frame.Parent and not w.Closing then w.Frame.Visible = true end end
	T.Root:Destroy()
end
function RailUI:_tourAgain(T)
	self:ShowTour(T.def, T.i, T)
end

-- other: something else came in between, it is shown again another time
function RailUI:CloseTour(other)
	local T = self._tour
	if not T then return end
	local st = T.steps[T.i]
	if st and st.After then pcall(st.After) end
	self:_tourDrop()
	if T.def.Id and not other then
		self.Tours[T.def.Id] = true
		self:_save()
	end
	if not other then -- everything like before
		if self.MainTab ~= T.tab then self:SetMainTab(T.tab) end
		if T.open and not self._mainOpen then self:OpenMain() elseif not T.open and self._mainOpen then self:CloseMain() end
	end
	if T.def.Done then task.spawn(pcall, T.def.Done, not other) end
end

--// the built-in one ------------------------------------------------------------------------------------------------------
local PC_WORDS = {
	en = { { "Tap", "Click" }, { "tap it", "click it" } },
	de = { { "Antippen", "Anklicken" }, { "tippe sie an", "klicke sie an" }, { "Tippe", "Klicke" } },
}

local function inside(o, scroll) -- in sight, not scrolled away
	local y, h = o.AbsolutePosition.Y - scroll.AbsolutePosition.Y, scroll.AbsoluteSize.Y
	return y >= -2 and y + o.AbsoluteSize.Y <= h + 2
end
local function findIn(scroll, name) -- the first one in sight
	local best, by
	for _, o in ipairs(scroll:GetDescendants()) do
		if o.Name == name and o:IsA("GuiObject") and inside(o, scroll) then
			local y = o.AbsolutePosition.Y * 10000 + o.AbsolutePosition.X
			if not best or y < by then best, by = o, y end
		end
	end
	return best
end

local function topRow(scroll) -- the first row / tile in sight, all groups folded: a heading
	local best, by
	for _, o in ipairs(scroll:GetDescendants()) do
		if o:IsA("GuiObject") and o:GetAttribute("RailRow") and inside(o, scroll) then
			local y = o.AbsolutePosition.Y * 10000 + o.AbsolutePosition.X
			if not best or y < by then best, by = o, y end
		end
	end
	return best or findIn(scroll, "CatHeader")
end

function RailUI:_tourSteps()
	local S, view = self:_t(), self.TabView
	local touch = self.HideKeyRows == true or isPhone()
	local function say(s)
		if not touch then
			for _, w in ipairs(PC_WORDS[self.Language] or {}) do s = s:gsub(w[1], w[2]) end
		end
		return s
	end
	local out = {}
	local function step(title, text, main, hint, anchor, before, after)
		table.insert(out, { Title = title, Text = say(text), Main = main, Hint = hint, Anchor = anchor, Before = before, After = after })
	end
	local locked = self.Mode == "lock"
	step(locked and S.tourLock or S.tourDots, locked and S.tourLockText or S.tourDotsText, false, locked and "tap" or "drag", function() return self.HandleIcon.Parent end)
	step(S.tourHome, S.tourHomeText, false, "tap", function() return self.HomeBtn end)
	step(S.tourSearch, S.tourSearchText, false, "tap", function() return self.SearchFrame end)
	step(S.tourPlus, S.tourPlusText, false, "tap", function() return self.PlusBtn end)
	step(S.tourQuit, S.tourQuitText, false, nil, function() return self.CloseBtn end)

	local function features()
		self:SetMainTab("features")
		if self.Main.Search.Text ~= "" then self:_clearMainSearch() end
	end
	local mons = self:HasMonitors()
	step(mons and S.tourViews or S.tourView, mons and S.tourViewsText or S.tourViewText, true, nil, function()
		return { self.Main.ModeBtn, self.Main.MonBtn }
	end, features)
	step(S.tourRow, S["tourRow" .. view], true, nil, function()
		local M = self.Main
		if view == 3 then
			local dot = findIn(M.Grid, "QuickDot")
			return dot and dot.Parent or topRow(M.Grid)
		end
		if view == 2 then
			local dot = findIn(M.List, "QuickDot")
			if dot then return dot.Parent end
		end
		local row = M.PickedRow
		return row and row.Parent and inside(row, M.List) and row or topRow(M.List)
	end, features)
	local place -- the heading of the page may be scrolled away
	step(view == 3 and S.tourStar3 or S.tourStar, view == 3 and S.tourStar3Text or S.tourStarText, true, nil, function()
		local M = self.Main
		if view == 3 then return findIn(M.Grid, "Star") or topRow(M.Grid) end
		local star = findIn(M.Content, "Star")
		return star and { star, findIn(M.Content, "PinSwitch") }
	end, function()
		features()
		if view == 3 then return end
		local C = self.Main.Content
		local spot = self._holds[C] and self._spots["page:" .. tostring(C:GetAttribute("RailFeat"))]
		place = spot and spot.y or C.CanvasPosition.Y
		self:_hold(C, 0)
	end, function()
		if place and self.Main then
			self._spots["page:" .. tostring(self.Main.Content:GetAttribute("RailFeat"))] = { y = place }
			self:_hold(self.Main.Content, place)
		end
		place = nil
	end)
	local f = self.Features[self._mainFeature]
	if not f then -- the one OpenMain will take
		for _, id in ipairs(self.FeatureOrder) do
			f = self.Features[id]
			if not f.Internal and not f.Window then break end
		end
	end
	if view ~= 3 and self.StatusOn and f and not self:_fwAttached() and (self._mainOpen or not self._attLast) then
		for _, def in ipairs(self._statusDefs) do
			if self:_statusCovers(def, f) then
				step(S.tourStatus, S.tourStatusText, true, "tap", function() return self.Main.StatusBtn end, features)
				break
			end
		end
	end
	local text = S.tourWindowText
	if not touch and self.ToggleKey then text = text .. " " .. S.tourKeyText:format(self.ToggleKey.Name) end
	step(S.tourWindow, text, true, nil, function() return self.Main.CloseBtn end, features)
	return out
end

function RailUI:StartTour(force)
	return self:ShowTour({ Id = "start", Clear = true, Force = force == true, Steps = function() return self:_tourSteps() end })
end

-- once, as soon as nothing else is in front (the setup assistant, a question). not without files: it could not remember that you saw it.
-- RailUI.new({ Setup = false }) is a start without any help
function RailUI:AutoTour()
	if self._noTour or self.Tours.start or typeof(writefile) ~= "function" then return end
	task.spawn(function()
		local calm = 0
		while not self._destroyed and not self.Tours.start do
			task.wait(0.1)
			local free = self.Gui and self.Gui.Enabled and not self._setupPending and not self._setup and not self._dialog and not self._rebuilding
				and not self._tour and not self._drag and not self._popup and self:_typingBox() == nil and not (self.Main and self.Main.Morph)
			calm = free and calm + 1 or 0
			if calm >= 5 and self:StartTour() then return end
		end
	end)
end
end

return RailUI
