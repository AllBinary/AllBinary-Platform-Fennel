;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.game.graphics.hud
(var BasicHud {})
(tset package.loaded "org.allbinary.game.graphics.hud.BasicHud" BasicHud)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var Anchor (java_lazy "org.allbinary.graphics.Anchor"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var BasicColorSetUtil (java_lazy "org.allbinary.graphics.color.BasicColorSetUtil"))
(var CanvasStrings (java_lazy "org.allbinary.graphics.displayable.CanvasStrings"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var DisplayChangeEvent (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEvent"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicHudFactory (java_lazy "org.allbinary.game.graphics.hud.BasicHudFactory"))
(var HudGraphicsPosition (java_lazy "org.allbinary.game.graphics.hud.HudGraphicsPosition"))
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set BasicHud.__index BasicHud)
(set BasicHud.className "BasicHud")
(set BasicHud.javaClassName "org.allbinary.game.graphics.hud.BasicHud")
(set BasicHud.java_implements " UpdateMyFontInterface ")
(do
  (set BasicHud.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn BasicHud._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.canvasStrings (CanvasStrings.getInstance))
  (set self.basicSetColorUtil (BasicColorSetUtil.getInstance))
  (set self.displayInfo (DisplayInfoSingleton.getInstance))
  (set self.updateMyFontProcessor (UpdateMyFontProcessor.new self))
  (set self.myFontProcessor self.updateMyFontProcessor)
  (if (= self.location nil)
    (do
      (set self.location 0)))
  (if (= self.direction nil)
    (do
      (set self.direction 0)))
  (if (= self.bufferZone nil)
    (do
      (set self.bufferZone 0)))
  (if (= self.bufferZoneY nil)
    (do
      (set self.bufferZoneY 0)))
  (set self.hudGraphicsPosition HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION)
  (if (= self.x nil)
    (do
      (set self.x 0)))
  (if (= self.y nil)
    (do
      (set self.y 0)))
  (set self.basicColor (. (BasicColorFactory.getInstance) "BLACK"))
  (if (= self.color nil)
    (do
      (set self.color 0)))
  (if (= self.updateMaxWidth nil)
    (do
      (set self.updateMaxWidth 0)))
  (if (= self.updateMaxHeight nil)
    (do
      (set self.updateMaxHeight 0)))
  (if (= self.offsetY nil)
    (do
      (set self.offsetY 0))))
(fn BasicHud._jinit [self location direction bufferZone basicColor]
  (BasicHud._init_fields self)
  (self:setLocation location)
  (self:setDirection direction)
  (self:setBufferZone bufferZone)
  (self:onDisplayChangeEvent (. (DisplayInfoSingleton.getInstance) "displayChangeEvent"))
  (self:setBasicColorP basicColor)
  (set self.color ((. (require "allbinary_java") "number_value") basicColor "intValue"))
  self)
(fn BasicHud.new [...]
  (var self (setmetatable {} BasicHud))
  (BasicHud._jinit self ...)
  self)
(fn BasicHud.updateMeasurement [self graphics]
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.hudGraphicsPosition (self:getHudGraphicsPositionWH (self.displayInfo:getLastWidth) (self.displayInfo:getLastHeight) self.updateMaxWidth self.updateMaxHeight))
      (set self.x (: (self.hudGraphicsPosition:getPoint) "getX"))
      (self:setY (: (self.hudGraphicsPosition:getPoint) "getY"))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT e)))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(fn BasicHud.getLocation [self]
  self.location)
(fn BasicHud.getDirection [self]
  self.direction)
(fn BasicHud.getHudGraphicsPositionWH [self width height maxWidth maxHeight]
  (var x 0)
  (var y 0)
  (var anchor 0)
  (var basicHudFactory (BasicHudFactory.getInstance))
  (if (rawequal basicHudFactory.BOTTOMLEFT (self:getLocation))
    (do
      (set x (+ self.bufferZone 2))
      (set y (- (- height maxHeight) self.bufferZone))
      (set anchor (band Graphics.BOTTOM Graphics.LEFT))) (rawequal basicHudFactory.BOTTOMRIGHT (self:getLocation))
    (do
      (set x (- width maxWidth))
      (set y (- (- height maxHeight) self.bufferZone))
      (set anchor (band Graphics.BOTTOM Graphics.RIGHT))) (rawequal basicHudFactory.TOPLEFT (self:getLocation))
    (do
      (set x (+ self.bufferZone 2))
      (set y self.bufferZoneY)
      (set anchor Anchor.TOP_LEFT)) (rawequal basicHudFactory.TOPRIGHT (self:getLocation))
    (do
      (set x (- width maxWidth))
      (set y self.bufferZoneY)
      (set anchor (band Graphics.TOP Graphics.RIGHT))) (rawequal basicHudFactory.TOPCENTER (self:getLocation))
    (do
      (set x (pick-values 1 (java_idiv (- width maxWidth) 2)))
      (set y self.bufferZoneY)
      (set anchor (band Graphics.TOP Graphics.HCENTER))) (rawequal basicHudFactory.BOTTOMCENTER (self:getLocation))
    (do
      (set x (pick-values 1 (java_idiv (- width maxWidth) 2)))
      (set y (- (- height maxHeight) self.bufferZone))
      (set anchor (band Graphics.BOTTOM Graphics.HCENTER))) (rawequal basicHudFactory.ABSOLUTE (self:getLocation))
    (do
      (set x maxHeight)
      (set y maxWidth)
      (set anchor 0)))
  (HudGraphicsPosition.new (self:getPoint x y) anchor))
(fn BasicHud.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(fn BasicHud.onDisplayChangeEvent [self displayChangeEvent]
  (set self.myFontProcessor self.updateMyFontProcessor))
(fn BasicHud.getPoint [self x y]
  (: (PointFactory.getInstance) "createXY" x y))
(fn BasicHud.getBufferZone [self]
  self.bufferZone)
(fn BasicHud.setBufferZone [self bufferZone]
  (set self.bufferZone bufferZone)
  (if (J2MEUtil.isHTML)
    (do
      (set self.bufferZoneY self.bufferZone))
    (do
      (set self.bufferZoneY (+ self.bufferZone 5)))))
(fn BasicHud.setLocation [self location]
  (set self.location location))
(fn BasicHud.setDirection [self direction]
  (set self.direction direction))
(fn BasicHud.getHudGraphicsPosition [self]
  self.hudGraphicsPosition)
(fn BasicHud.getColor [self]
  self.color)
(fn BasicHud.getX [self]
  self.x)
(fn BasicHud.setX [self x]
  (set self.x x))
(fn BasicHud.setBasicColorP [self basicColor]
  (set self.basicColor basicColor))
(fn BasicHud.getBasicColorP [self]
  self.basicColor)
(fn BasicHud.setY [self y]
  (set self.y y))
(fn BasicHud.getY [self]
  self.y)
(fn BasicHud.paintSSO [self graphics string_ string2 offset]
  (self.myFontProcessor:process graphics)
  (self.basicSetColorUtil:setBasicColorP graphics (self:getBasicColorP))
  (graphics:drawString string_ self.x (self:getY) (self.hudGraphicsPosition:getAnchor))
  (graphics:drawString string2 (+ self.x offset) (self:getY) (self.hudGraphicsPosition:getAnchor))
  (values))
(fn BasicHud.paintSSOO [self graphics string_ string2 offset offset2]
  (self.myFontProcessor:process graphics)
  (graphics:setColor (self:getColor))
  (graphics:drawString string_ (+ self.x offset) (self:getY) (self.hudGraphicsPosition:getAnchor))
  (graphics:drawString string2 (+ self.x offset2) (self:getY) (self.hudGraphicsPosition:getAnchor))
  (values))
(fn BasicHud.paintDXY [self graphics charArray offset len charArray2 offset2 len2 xOffset xOffset2]
  (self.myFontProcessor:process graphics)
  (self.basicSetColorUtil:setBasicColorP graphics (self:getBasicColorP))
  (var y (self:getY))
  (graphics:drawChars charArray offset len (+ self.x xOffset) y (self.hudGraphicsPosition:getAnchor))
  (graphics:drawChars charArray2 offset2 len2 (+ self.x xOffset2) y (self.hudGraphicsPosition:getAnchor))
  (values))
(fn BasicHud.paintDX [self graphics charArray offset len charArray2 offset2 len2 xOffset]
  (self.myFontProcessor:process graphics)
  (self.basicSetColorUtil:setBasicColorP graphics (self:getBasicColorP))
  (var y (self:getY))
  (graphics:drawChars charArray offset len self.x y (self.hudGraphicsPosition:getAnchor))
  (graphics:drawChars charArray2 offset2 len2 (+ self.x xOffset) y (self.hudGraphicsPosition:getAnchor))
  (values))
(fn BasicHud.paintOffsetAndLength [self graphics charArray offset len]
  (self.myFontProcessor:process graphics)
  (self.basicSetColorUtil:setBasicColorP graphics (self:getBasicColorP))
  (var y (self:getY))
  (graphics:drawChars charArray offset len self.x y (self.hudGraphicsPosition:getAnchor))
  (values))
(fn BasicHud.paintString [self graphics string_]
  (self.myFontProcessor:process graphics)
  (self.basicSetColorUtil:setBasicColorP graphics (self:getBasicColorP))
  (var y (+ (self:getY) self.offsetY))
  (graphics:drawString string_ self.x y (self.hudGraphicsPosition:getAnchor))
  (values))
BasicHud

