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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set PlayerGameNotificationHud.__index PlayerGameNotificationHud)
(set PlayerGameNotificationHud.className "PlayerGameNotificationHud")
(set PlayerGameNotificationHud.javaClassName "org.allbinary.game.ag.layer.hud.basic.PlayerGameNotificationHud")
(setmetatable PlayerGameNotificationHud {"__index" GameNotificationHud})
(set PlayerGameNotificationHud.java_implements " UpdateMyFontInterface ")
(do
  (set PlayerGameNotificationHud.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn PlayerGameNotificationHud._init_fields [self]
  (set self.gameTickTimeDelayHelper_pPlayerGameNotificationHud (GameTickTimeDelayHelperFactory.getInstance))
  (set self.EMPTY_STRING_pPlayerGameNotificationHud (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.displayInfo_pPlayerGameNotificationHud (DisplayInfoSingleton.getInstance))
  (set self.timeDelayHelper_pPlayerGameNotificationHud (TimeDelayHelper.new 0))
  (if (= self.circularIndexUtil_pPlayerGameNotificationHud nil)
    (do
      (set self.circularIndexUtil_pPlayerGameNotificationHud nil)))
  (set self.gameNotification_pPlayerGameNotificationHud (GameNotification.new))
  (set self.permanentGameNotification_pPlayerGameNotificationHud (GameNotification.new))
  (set self.setAndRemoveProcessor_pPlayerGameNotificationHud (SetAndRemoveProcessor.new self))
  (set self.nextUnremoveableProcessor_pPlayerGameNotificationHud (NextUnremoveableProcessor.new self))
  (set self.processor_pPlayerGameNotificationHud (Processor.getInstance))
  (set self.PERMANENT_GAME_NOTIFICATION_pPlayerGameNotificationHud "Permanent Game Notification: ")
  (set self.lastString_pPlayerGameNotificationHud (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.string__pPlayerGameNotificationHud self.EMPTY_STRING_pPlayerGameNotificationHud)
  (set self.point_pPlayerGameNotificationHud CustomGPoint.NULL_CUSTOM_POINT)
  (if (= self.width_pPlayerGameNotificationHud nil)
    (do
      (set self.width_pPlayerGameNotificationHud 0))))
(fn PlayerGameNotificationHud._jinit [self location direction bufferZone basicColor]
  (java_super_init GameNotificationHud self location direction bufferZone basicColor)
  (PlayerGameNotificationHud._init_fields self)
  (set self.circularIndexUtil_pPlayerGameNotificationHud (CircularIndexUtil.createInstance 0))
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
      (set self.width_pPlayerGameNotificationHud (font:stringWidth self.string__pPlayerGameNotificationHud))
      (self.processor_pPlayerGameNotificationHud:process)
      (set self.processor_pPlayerGameNotificationHud (Processor.getInstance)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var logUtil (LogUtil.getInstance))
          (var commonStrings (CommonStrings.getInstance))
          (logUtil:put commonStrings.EXCEPTION self commonStrings.UPDATE e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload PlayerGameNotificationHud "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn PlayerGameNotificationHud.getPoint [self x y]
  (set self.point_pPlayerGameNotificationHud (CustomGPoint.getInstance3 0 0))
  (self.point_pPlayerGameNotificationHud:setX x)
  (self.point_pPlayerGameNotificationHud:setY y)
  self.point_pPlayerGameNotificationHud)
(do
  (java_overload PlayerGameNotificationHud "getPoint" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn PlayerGameNotificationHud.add [self string_ seconds basicColor permanent]
  (if permanent
    (do
      (if (not (rawequal self.lastString_pPlayerGameNotificationHud string_))
        (do
          (set self.lastString_pPlayerGameNotificationHud string_)
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.PERMANENT_GAME_NOTIFICATION_pPlayerGameNotificationHud) "append" string_)) self self.commonStrings.ADD)))
      (self.permanentGameNotification_pPlayerGameNotificationHud:add string_ seconds basicColor)
      (self.circularIndexUtil_pPlayerGameNotificationHud:setSize (self.permanentGameNotification_pPlayerGameNotificationHud:getSize)))
    (do
      (self.gameNotification_pPlayerGameNotificationHud:add string_ seconds basicColor))))
(do
  (java_overload PlayerGameNotificationHud "add" 4 (fn [java_a1 java_a2 java_a3 java_a4]
      (and (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (math.type java_a2) "integer"))) (or (= java_a3 nil) (java_is java_a3 "BasicColor"))) (or (= java_a4 nil) (= (type java_a4) "boolean")))) "ClassOrInterfaceType:String,ClassOrInterfaceType:Integer,ClassOrInterfaceType:BasicColor,ClassOrInterfaceType:Boolean"))
(fn PlayerGameNotificationHud.processTick [self]
  (if (self.timeDelayHelper_pPlayerGameNotificationHud:isTime self.gameTickTimeDelayHelper_pPlayerGameNotificationHud.startTime)
    (do
      (var gameAdState (: (GameAdStateFactory.getInstance) "getCurrentInstance"))
      (if (gameAdState:isShowingAtLocation (self:getLocation))
        (do
          (set self.offsetY (- 54)))
        (do
          (set self.offsetY 0)))
      (if (> (self.gameNotification_pPlayerGameNotificationHud:getSize) 0)
        (do
          (self:setAndRemove)) (> (self.permanentGameNotification_pPlayerGameNotificationHud:getSize) 0)
        (do
          (self:setNextUnremoveable))
        (do
          (set self.string__pPlayerGameNotificationHud self.EMPTY_STRING_pPlayerGameNotificationHud))))))
(java_overload PlayerGameNotificationHud "processTick" 0 nil "")
(fn PlayerGameNotificationHud.setAndRemove [self]
  (set self.string__pPlayerGameNotificationHud (self.gameNotification_pPlayerGameNotificationHud.stringList:removeAt 0))
  (set self.processor_pPlayerGameNotificationHud self.setAndRemoveProcessor_pPlayerGameNotificationHud)
  (set self.myFontProcessor self.updateMyFontProcessor))
(java_overload PlayerGameNotificationHud "setAndRemove" 0 nil "")
(fn PlayerGameNotificationHud.setAndRemoveProcess [self]
  (self:setX (// (- (band (+ (- (self.displayInfo_pPlayerGameNotificationHud:getLastWidth) self.width_pPlayerGameNotificationHud) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band 1 31))))
  (self.point_pPlayerGameNotificationHud:setX (self:getX))
  (self.point_pPlayerGameNotificationHud:setY (self:getY))
  (var time (self.gameNotification_pPlayerGameNotificationHud.timeList:removeAt 0))
  (var iTime (- (band (+ (* ((. (require "allbinary_java") "number_value") time "intValue") 1000) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (rawequal iTime 0)
    (do
      (set iTime 500)))
  (set self.timeDelayHelper_pPlayerGameNotificationHud.delay iTime)
  (self:setBasicColorP (self.gameNotification_pPlayerGameNotificationHud.colorList:removeAt 0))
  (values))
(java_overload PlayerGameNotificationHud "setAndRemoveProcess" 0 nil "")
(fn PlayerGameNotificationHud.setNextUnremoveable [self]
  (var index (self.circularIndexUtil_pPlayerGameNotificationHud:getIndex))
  (set self.string__pPlayerGameNotificationHud (. self.permanentGameNotification_pPlayerGameNotificationHud.stringList.objectArray (+ index 1)))
  (set self.processor_pPlayerGameNotificationHud self.nextUnremoveableProcessor_pPlayerGameNotificationHud)
  (set self.myFontProcessor self.updateMyFontProcessor))
(java_overload PlayerGameNotificationHud "setNextUnremoveable" 0 nil "")
(fn PlayerGameNotificationHud.setNextUnremoveableProcess [self]
  (var index (self.circularIndexUtil_pPlayerGameNotificationHud:getIndex))
  (self:setX (// (- (band (+ (- (self.displayInfo_pPlayerGameNotificationHud:getLastWidth) self.width_pPlayerGameNotificationHud) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band 1 31))))
  (self.point_pPlayerGameNotificationHud:setX (self:getX))
  (self.point_pPlayerGameNotificationHud:setY (self:getY))
  (var time (. self.permanentGameNotification_pPlayerGameNotificationHud.timeList.objectArray (+ index 1)))
  (set self.timeDelayHelper_pPlayerGameNotificationHud.delay (- (band (+ (* ((. (require "allbinary_java") "number_value") time "intValue") 1000) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self:setBasicColorP (. self.permanentGameNotification_pPlayerGameNotificationHud.colorList.objectArray (+ index 1)))
  (self.circularIndexUtil_pPlayerGameNotificationHud:next)
  (values))
(java_overload PlayerGameNotificationHud "setNextUnremoveableProcess" 0 nil "")
(fn PlayerGameNotificationHud.clear [self]
  (self.gameNotification_pPlayerGameNotificationHud:clear)
  (self.permanentGameNotification_pPlayerGameNotificationHud:clear)
  (values))
(java_overload PlayerGameNotificationHud "clear" 0 nil "")
(fn PlayerGameNotificationHud.paint [self graphics]
  (self.myFontProcessor:process graphics)
  ((java_super GameNotificationHud "paintString" 2) self graphics self.string__pPlayerGameNotificationHud)
  (values))
(do
  (java_overload PlayerGameNotificationHud "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
PlayerGameNotificationHud

