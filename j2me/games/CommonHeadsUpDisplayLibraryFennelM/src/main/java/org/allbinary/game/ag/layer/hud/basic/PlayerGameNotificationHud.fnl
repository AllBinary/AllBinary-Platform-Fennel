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
;; package org.allbinary.game.ag.layer.hud.basic
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PlayerGameNotificationHud {})
(tset package.loaded "org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud" PlayerGameNotificationHud)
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
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var GameAdStateFactory (java_lazy "org.allbinary.business.advertisement.GameAdStateFactory"))
(var Processor (java_lazy "org.allbinary.canvas.Processor"))
(var GameAdState (java_lazy "org.allbinary.game.GameAdState"))
(var GameNotification (java_lazy "org.allbinary.game.ag.layer.hud.basic.notification.GameNotification"))
(var GameNotificationHud (require "org.allbinary.game.ag.layer.hud.basic.notification.GameNotificationHud"))
(var GameNotificationEventHandler (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEventHandler"))
(var CustomGPoint (java_lazy "org.allbinary.graphics.CustomGPoint"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GameTickTimeDelayHelper (java_lazy "org.allbinary.time.GameTickTimeDelayHelper"))
(var GameTickTimeDelayHelperFactory (java_lazy "org.allbinary.time.GameTickTimeDelayHelperFactory"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var CircularIndexUtil (java_lazy "org.allbinary.util.CircularIndexUtil"))
(var NextUnremoveableProcessor (java_lazy "org.allbinary.game.ag.layer.hud.basic.NextUnremoveableProcessor"))
(var SetAndRemoveProcessor (java_lazy "org.allbinary.game.ag.layer.hud.basic.SetAndRemoveProcessor"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set PlayerGameNotificationHud.__index PlayerGameNotificationHud)
(set PlayerGameNotificationHud.className "PlayerGameNotificationHud")
(set PlayerGameNotificationHud.javaClassName "org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud")
(setmetatable PlayerGameNotificationHud {"__index" GameNotificationHud})
(set PlayerGameNotificationHud.java_implements " UpdateMyFontInterface ")
(do
  (set PlayerGameNotificationHud.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn PlayerGameNotificationHud._init_fields [self]
  (set self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
  (set self.EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.displayInfo (DisplayInfoSingleton.getInstance))
  (set self.timeDelayHelper (TimeDelayHelper.new 0))
  (if (= self.circularIndexUtil nil)
    (do
      (set self.circularIndexUtil nil)))
  (set self.gameNotification (GameNotification.new))
  (set self.permanentGameNotification (GameNotification.new))
  (set self.setAndRemoveProcessor (SetAndRemoveProcessor.new self))
  (set self.nextUnremoveableProcessor (NextUnremoveableProcessor.new self))
  (set self.processor (Processor.getInstance))
  (set self.PERMANENT_GAME_NOTIFICATION "Permanent Game Notification: ")
  (set self.lastString (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.string_ self.EMPTY_STRING)
  (set self.point CustomGPoint.NULL_CUSTOM_POINT)
  (if (= self.width nil)
    (do
      (set self.width 0))))
(fn PlayerGameNotificationHud._jinit [self location direction bufferZone basicColor]
  (java_super_init GameNotificationHud self location direction bufferZone basicColor)
  (PlayerGameNotificationHud._init_fields self)
  (set self.circularIndexUtil (CircularIndexUtil.createInstance 0))
  (var gameNotificationEventHandler (GameNotificationEventHandler.getInstance))
  (gameNotificationEventHandler:removeAllListeners)
  (gameNotificationEventHandler:addListenerInterface self)
  self)
(fn PlayerGameNotificationHud.new [...]
  (var self (setmetatable {} PlayerGameNotificationHud))
  (PlayerGameNotificationHud._jinit self ...)
  self)
(fn PlayerGameNotificationHud.updateMeasurement [self graphics]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super GameNotificationHud "updateMeasurement" 1) self graphics)
      (var font (graphics:getFont))
      (set self.width (font:stringWidth self.string_))
      (self.processor:process)
      (set self.processor (Processor.getInstance)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var logUtil (LogUtil.getInstance))
      (var commonStrings (CommonStrings.getInstance))
      (logUtil:put commonStrings.EXCEPTION self commonStrings.UPDATE e))))
(do
  (java_overload PlayerGameNotificationHud "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn PlayerGameNotificationHud.getPoint [self x y]
  (set self.point (CustomGPoint.getInstance3 0 0))
  (self.point:setX x)
  (self.point:setY y)
  self.point)
(do
  (java_overload PlayerGameNotificationHud "getPoint" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn PlayerGameNotificationHud.add [self string_ seconds basicColor permanent]
  (if permanent
    (do
      (if (not (rawequal self.lastString string_))
        (do
          (set self.lastString string_)
          (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.PERMANENT_GAME_NOTIFICATION) "append" string_)) self self.commonStrings.ADD)))
      (self.permanentGameNotification:add string_ seconds basicColor)
      (self.circularIndexUtil:setSize (self.permanentGameNotification:getSize)))
    (do
      (self.gameNotification:add string_ seconds basicColor))))
(do
  (java_overload PlayerGameNotificationHud "add" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (math.type java_a2) "integer"))) (or (= java_a3 nil) (java_is java_a3 "BasicColor"))) (or (= java_a4 nil) (= (type java_a4) "boolean"))))))
(fn PlayerGameNotificationHud.processTick [self]
  (if (self.timeDelayHelper:isTime self.gameTickTimeDelayHelper.startTime)
    (do
      (var gameAdState (: (GameAdStateFactory.getInstance) "getCurrentInstance"))
      (if (gameAdState:isShowingAtLocation (self:getLocation))
        (do
          (set self.offsetY (- 54)))
        (do
          (set self.offsetY 0)))
      (if (> (self.gameNotification:getSize) 0)
        (do
          (self:setAndRemove)) (> (self.permanentGameNotification:getSize) 0)
        (do
          (self:setNextUnremoveable))
        (do
          (set self.string_ self.EMPTY_STRING))))))
(java_overload PlayerGameNotificationHud "processTick" 0)
(fn PlayerGameNotificationHud.setAndRemove [self]
  (set self.string_ (self.gameNotification.stringList:removeAt 0))
  (set self.processor self.setAndRemoveProcessor))
(java_overload PlayerGameNotificationHud "setAndRemove" 0)
(fn PlayerGameNotificationHud.setAndRemoveProcess [self]
  (self:setX (// (- (self.displayInfo:getLastWidth) self.width) (lshift 1 1)))
  (self.point:setX (self:getX))
  (self.point:setY (self:getY))
  (var time (self.gameNotification.timeList:removeAt 0))
  (var iTime (* ((. (require "allbinary_java") "number_value") time "intValue") 1000))
  (if (rawequal iTime 0)
    (do
      (set iTime 500)))
  (set self.timeDelayHelper.delay iTime)
  (self:setBasicColorP (self.gameNotification.colorList:removeAt 0))
  (values))
(java_overload PlayerGameNotificationHud "setAndRemoveProcess" 0)
(fn PlayerGameNotificationHud.setNextUnremoveable [self]
  (var index (self.circularIndexUtil:getIndex))
  (set self.string_ (. self.permanentGameNotification.stringList.objectArray (+ index 1)))
  (set self.processor self.nextUnremoveableProcessor))
(java_overload PlayerGameNotificationHud "setNextUnremoveable" 0)
(fn PlayerGameNotificationHud.setNextUnremoveableProcess [self]
  (var index (self.circularIndexUtil:getIndex))
  (self:setX (// (- (self.displayInfo:getLastWidth) self.width) (lshift 1 1)))
  (self.point:setX (self:getX))
  (self.point:setY (self:getY))
  (var time (. self.permanentGameNotification.timeList.objectArray (+ index 1)))
  (set self.timeDelayHelper.delay (* ((. (require "allbinary_java") "number_value") time "intValue") 1000))
  (self:setBasicColorP (. self.permanentGameNotification.colorList.objectArray (+ index 1)))
  (self.circularIndexUtil:next)
  (values))
(java_overload PlayerGameNotificationHud "setNextUnremoveableProcess" 0)
(fn PlayerGameNotificationHud.clear [self]
  (self.gameNotification:clear)
  (self.permanentGameNotification:clear)
  (values))
(java_overload PlayerGameNotificationHud "clear" 0)
(fn PlayerGameNotificationHud.paint [self graphics]
  (self.myFontProcessor:process graphics)
  ((java_super GameNotificationHud "paintString" 2) self graphics self.string_)
  (values))
(do
  (java_overload PlayerGameNotificationHud "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
PlayerGameNotificationHud

