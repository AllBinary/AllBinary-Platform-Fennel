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
(var BasicHud_1 {})
(tset package.loaded "org.allbinary.game.graphics.hud.BasicHud_1" BasicHud_1)
(require "java.lang.String")
(fn java_lazy [name]
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicHudFactory (java_lazy "org.allbinary.game.graphics.hud.BasicHudFactory"))
(var HudGraphicsPosition (java_lazy "org.allbinary.game.graphics.hud.HudGraphicsPosition"))
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set BasicHud_1.__index BasicHud_1)
(set BasicHud_1.className "BasicHud_1")
(set BasicHud_1.javaClassName "org.allbinary.game.graphics.hud.BasicHud_1")
(set BasicHud_1.java_implements " UpdateMyFontInterface ")
(do
  (set BasicHud_1.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn BasicHud_1._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.canvasStrings (CanvasStrings.getInstance))
  (set self.basicSetColorUtil (BasicColorSetUtil.getInstance))
  (set self.displayInfo_pBasicHud_1 (DisplayInfoSingleton.getInstance))
  (set self.updateMyFontProcessor_pBasicHud_1 (UpdateMyFontProcessor.new self))
  (set self.myFontProcessor_pBasicHud_1 self.updateMyFontProcessor_pBasicHud_1)
  (if (= self.location_pBasicHud_1 nil)
    (do
      (set self.location_pBasicHud_1 0)))
  (if (= self.direction_pBasicHud_1 nil)
    (do
      (set self.direction_pBasicHud_1 0)))
  (if (= self.bufferZone_pBasicHud_1 nil)
    (do
      (set self.bufferZone_pBasicHud_1 0)))
  (set self.hudGraphicsPosition_pBasicHud_1 HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION)
  (if (= self.x_pBasicHud_1 nil)
    (do
      (set self.x_pBasicHud_1 0)))
  (if (= self.y_pBasicHud_1 nil)
    (do
      (set self.y_pBasicHud_1 0)))
  (set self.basicColor_pBasicHud_1 (. (BasicColorFactory.getInstance) "BLACK"))
  (if (= self.color_pBasicHud_1 nil)
    (do
      (set self.color_pBasicHud_1 0)))
  (if (= self.updateMaxWidth nil)
    (do
      (set self.updateMaxWidth 0)))
  (if (= self.updateMaxHeight nil)
    (do
      (set self.updateMaxHeight 0)))
  (if (= self.offsetY nil)
    (do
      (set self.offsetY 0))))
(fn BasicHud_1._jinit [self location direction bufferZone basicColor]
  (BasicHud_1._init_fields self)
  (self:setLocation location)
  (self:setDirection direction)
  (self:setBufferZone bufferZone)
  (self:onDisplayChangeEvent (. (DisplayInfoSingleton.getInstance) "displayChangeEvent"))
  (self:setBasicColorP basicColor)
  (set self.color_pBasicHud_1 ((. (require "allbinary_java") "number_value") basicColor "intValue"))
  self)
(fn BasicHud_1.new [...]
  (var self (setmetatable {} BasicHud_1))
  (BasicHud_1._jinit self ...)
  self)
(fn BasicHud_1.updateMeasurement [self graphics]
  (var (try_ok try_error try_value) (pcall (fn []
      (set self.hudGraphicsPosition_pBasicHud_1 (self:getHudGraphicsPositionWH (self.displayInfo_pBasicHud_1:getLastWidth) (self.displayInfo_pBasicHud_1:getLastHeight) self.updateMaxWidth self.updateMaxHeight))
      (set self.x_pBasicHud_1 (: (self.hudGraphicsPosition_pBasicHud_1:getPoint) "getX"))
      (self:setY (: (self.hudGraphicsPosition_pBasicHud_1:getPoint) "getY"))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self self.canvasStrings.ON_DISPLAY_CHANGE_EVENT e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (set self.myFontProcessor_pBasicHud_1 (MyFontProcessor.getInstance)))
(fn BasicHud_1.getLocation [self]
  self.location_pBasicHud_1)
(fn BasicHud_1.getDirection [self]
  self.direction_pBasicHud_1)
(fn BasicHud_1.getHudGraphicsPositionWH [self width height maxWidth maxHeight]
  (var x 0)
  (var y 0)
  (var anchor 0)
  (var basicHudFactory (BasicHudFactory.getInstance))
  (if (rawequal basicHudFactory.BOTTOMLEFT (self:getLocation))
    (do
      (set x (- (band (+ (+ self.bufferZone_pBasicHud_1 2) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set y (- (band (+ (- (- height maxHeight) self.bufferZone_pBasicHud_1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set anchor (band Graphics.BOTTOM Graphics.LEFT))) (rawequal basicHudFactory.BOTTOMRIGHT (self:getLocation))
    (do
      (set x (- (band (+ (- width maxWidth) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set y (- (band (+ (- (- height maxHeight) self.bufferZone_pBasicHud_1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set anchor (band Graphics.BOTTOM Graphics.RIGHT))) (rawequal basicHudFactory.TOPLEFT (self:getLocation))
    (do
      (set x (- (band (+ (+ self.bufferZone_pBasicHud_1 2) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set y (- (band (+ (+ self.bufferZone_pBasicHud_1 5) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set anchor Anchor.TOP_LEFT)) (rawequal basicHudFactory.TOPRIGHT (self:getLocation))
    (do
      (set x (- (band (+ (- width maxWidth) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set y (- (band (+ (+ self.bufferZone_pBasicHud_1 5) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set anchor (band Graphics.TOP Graphics.RIGHT))) (rawequal basicHudFactory.TOPCENTER (self:getLocation))
    (do
      (set x (pick-values 1 (java_idiv (- (band (+ (- width maxWidth) 0x80000000) 0xFFFFFFFF) 0x80000000) 2)))
      (set y (- (band (+ (+ self.bufferZone_pBasicHud_1 5) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set anchor (band Graphics.TOP Graphics.HCENTER))) (rawequal basicHudFactory.BOTTOMCENTER (self:getLocation))
    (do
      (set x (pick-values 1 (java_idiv (- (band (+ (- width maxWidth) 0x80000000) 0xFFFFFFFF) 0x80000000) 2)))
      (set y (- (band (+ (- (- height maxHeight) self.bufferZone_pBasicHud_1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set anchor (band Graphics.BOTTOM Graphics.HCENTER))) (rawequal basicHudFactory.ABSOLUTE (self:getLocation))
    (do
      (set x maxHeight)
      (set y maxWidth)
      (set anchor 0)))
  (HudGraphicsPosition.new (self:getPoint x y) anchor))
(fn BasicHud_1.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(fn BasicHud_1.onDisplayChangeEvent [self displayChangeEvent]
  (set self.myFontProcessor_pBasicHud_1 self.updateMyFontProcessor_pBasicHud_1))
(fn BasicHud_1.getPoint [self x y]
  (: (PointFactory.getInstance) "createXY" x y))
(fn BasicHud_1.getBufferZone [self]
  self.bufferZone_pBasicHud_1)
(fn BasicHud_1.setBufferZone [self bufferZone]
  (set self.bufferZone_pBasicHud_1 bufferZone))
(fn BasicHud_1.setLocation [self location]
  (set self.location_pBasicHud_1 location))
(fn BasicHud_1.setDirection [self direction]
  (set self.direction_pBasicHud_1 direction))
(fn BasicHud_1.getHudGraphicsPosition [self]
  self.hudGraphicsPosition_pBasicHud_1)
(fn BasicHud_1.getColor [self]
  self.color_pBasicHud_1)
(fn BasicHud_1.getX [self]
  self.x_pBasicHud_1)
(fn BasicHud_1.setX [self x]
  (set self.x_pBasicHud_1 x))
(fn BasicHud_1.setBasicColorP [self basicColor]
  (set self.basicColor_pBasicHud_1 basicColor))
(fn BasicHud_1.getBasicColorP [self]
  self.basicColor_pBasicHud_1)
(fn BasicHud_1.setY [self y]
  (set self.y_pBasicHud_1 y))
(fn BasicHud_1.getY [self]
  self.y_pBasicHud_1)
(fn BasicHud_1.paintSSO [self graphics string_ string2 offset]
  (self.myFontProcessor_pBasicHud_1:process graphics)
  (self.basicSetColorUtil:setBasicColorP graphics (self:getBasicColorP))
  (graphics:drawString string_ self.x_pBasicHud_1 (self:getY) (self.hudGraphicsPosition_pBasicHud_1:getAnchor))
  (graphics:drawString string2 (- (band (+ (+ self.x_pBasicHud_1 offset) 0x80000000) 0xFFFFFFFF) 0x80000000) (self:getY) (self.hudGraphicsPosition_pBasicHud_1:getAnchor))
  (values))
(fn BasicHud_1.paintSSOO [self graphics string_ string2 offset offset2]
  (self.myFontProcessor_pBasicHud_1:process graphics)
  (graphics:setColor (self:getColor))
  (graphics:drawString string_ (- (band (+ (+ self.x_pBasicHud_1 offset) 0x80000000) 0xFFFFFFFF) 0x80000000) (self:getY) (self.hudGraphicsPosition_pBasicHud_1:getAnchor))
  (graphics:drawString string2 (- (band (+ (+ self.x_pBasicHud_1 offset2) 0x80000000) 0xFFFFFFFF) 0x80000000) (self:getY) (self.hudGraphicsPosition_pBasicHud_1:getAnchor))
  (values))
(fn BasicHud_1.paintDXY [self graphics charArray offset len charArray2 offset2 len2 xOffset xOffset2]
  (self.myFontProcessor_pBasicHud_1:process graphics)
  (self.basicSetColorUtil:setBasicColorP graphics (self:getBasicColorP))
  (var y (self:getY))
  (graphics:drawChars charArray offset len (- (band (+ (+ self.x_pBasicHud_1 xOffset) 0x80000000) 0xFFFFFFFF) 0x80000000) y (self.hudGraphicsPosition_pBasicHud_1:getAnchor))
  (graphics:drawChars charArray2 offset2 len2 (- (band (+ (+ self.x_pBasicHud_1 xOffset2) 0x80000000) 0xFFFFFFFF) 0x80000000) y (self.hudGraphicsPosition_pBasicHud_1:getAnchor))
  (values))
(fn BasicHud_1.paintDX [self graphics charArray offset len charArray2 offset2 len2 xOffset]
  (self.myFontProcessor_pBasicHud_1:process graphics)
  (self.basicSetColorUtil:setBasicColorP graphics (self:getBasicColorP))
  (var y (self:getY))
  (graphics:drawChars charArray offset len self.x_pBasicHud_1 y (self.hudGraphicsPosition_pBasicHud_1:getAnchor))
  (graphics:drawChars charArray2 offset2 len2 (- (band (+ (+ self.x_pBasicHud_1 xOffset) 0x80000000) 0xFFFFFFFF) 0x80000000) y (self.hudGraphicsPosition_pBasicHud_1:getAnchor))
  (values))
(fn BasicHud_1.paintOffsetAndLength [self graphics charArray offset len]
  (self.myFontProcessor_pBasicHud_1:process graphics)
  (self.basicSetColorUtil:setBasicColorP graphics (self:getBasicColorP))
  (var y (self:getY))
  (graphics:drawChars charArray offset len self.x_pBasicHud_1 y (self.hudGraphicsPosition_pBasicHud_1:getAnchor))
  (values))
(fn BasicHud_1.paintString [self graphics string_]
  (self.myFontProcessor_pBasicHud_1:process graphics)
  (self.basicSetColorUtil:setBasicColorP graphics (self:getBasicColorP))
  (var y (- (band (+ (+ (self:getY) self.offsetY) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (graphics:drawString string_ self.x_pBasicHud_1 y (self.hudGraphicsPosition_pBasicHud_1:getAnchor))
  (values))
BasicHud_1

