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
;; package org.allbinary.game.score.displayable
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var HighScoresCanvas {})
(tset package.loaded "org.allbinary.game.score.displayable.HighScoresCanvas" HighScoresCanvas)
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
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var GameCommandsFactory (java_lazy "org.allbinary.game.commands.GameCommandsFactory"))
(var GameCommandCanvas (require "org.allbinary.game.displayable.canvas.GameCommandCanvas"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var ColorFillBasePaintable (java_lazy "org.allbinary.game.paint.ColorFillBasePaintable"))
(var ColorFillPaintableFactory (java_lazy "org.allbinary.game.paint.ColorFillPaintableFactory"))
(var HighScoreCommandsFactory (java_lazy "org.allbinary.game.score.HighScoreCommandsFactory"))
(var HighScores (java_lazy "org.allbinary.game.score.HighScores"))
(var HighScoresCanvasInputProcessor (java_lazy "org.allbinary.game.score.HighScoresCanvasInputProcessor"))
(var HighScoresCanvasInputProcessorFactoryInterface (java_lazy "org.allbinary.game.score.HighScoresCanvasInputProcessorFactoryInterface"))
(var HighScoresFactoryInterface (java_lazy "org.allbinary.game.score.HighScoresFactoryInterface"))
(var HighScoresHelperBase (java_lazy "org.allbinary.game.score.HighScoresHelperBase"))
(var HighScoresPaintable (java_lazy "org.allbinary.game.score.HighScoresPaintable"))
(var HighScoresResultsListener (java_lazy "org.allbinary.game.score.HighScoresResultsListener"))
(var NoHighScoresFactory (java_lazy "org.allbinary.game.score.NoHighScoresFactory"))
(var NullHighScoresSingletonFactory (java_lazy "org.allbinary.game.score.NullHighScoresSingletonFactory"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var NullPaintable (java_lazy "org.allbinary.graphics.paint.NullPaintable"))
(var Paintable (java_lazy "org.allbinary.graphics.paint.Paintable"))
(var SimpleTextPaintable (java_lazy "org.allbinary.graphics.paint.SimpleTextPaintable"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SecondaryThreadPool (java_lazy "org.allbinary.thread.SecondaryThreadPool"))
(var HighScoreRunnable (java_lazy "org.allbinary.game.score.displayable.HighScoreRunnable"))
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
(set HighScoresCanvas.__index HighScoresCanvas)
(set HighScoresCanvas.className "HighScoresCanvas")
(set HighScoresCanvas.javaClassName "org.allbinary.game.score.displayable.HighScoresCanvas")
(setmetatable HighScoresCanvas {"__index" GameCommandCanvas})
(set HighScoresCanvas.java_implements " HighScoresResultsListener ")
(do
  (set HighScoresCanvas.java_interfaces (fn []
      [HighScoresResultsListener])))
(fn HighScoresCanvas._init_fields [self]
  (set self.paintable_pHighScoresCanvas (NullPaintable.getInstance))
  (set self.highScoreCommandsFactory_pHighScoresCanvas (HighScoreCommandsFactory.getInstance))
  (set self.waitPaintable_pHighScoresCanvas (SimpleTextPaintable.new self.commonStrings.PLEASE_WAIT_FOR_SERVER (. (BasicColorFactory.getInstance) "WHITE")))
  (if (= self.highScoresPaintable_pHighScoresCanvas nil)
    (do
      (set self.highScoresPaintable_pHighScoresCanvas nil)))
  (if (= self.highScoresFactoryInterface_pHighScoresCanvas nil)
    (do
      (set self.highScoresFactoryInterface_pHighScoresCanvas nil)))
  (if (= self.colorFillPaintable nil)
    (do
      (set self.colorFillPaintable nil)))
  (set self.highScoresHelper_pHighScoresCanvas (HighScoresHelperBase.new))
  (if (= self.gameInfo_pHighScoresCanvas nil)
    (do
      (set self.gameInfo_pHighScoresCanvas nil)))
  (if (= self.highScoresCanvasInputProcessor_pHighScoresCanvas nil)
    (do
      (set self.highScoresCanvasInputProcessor_pHighScoresCanvas nil)))
  (set self.currentCommand_pHighScoresCanvas (. self.highScoreCommandsFactory_pHighScoresCanvas.HIGH_SCORE_COMMANDS 1))
  (set self.hasPainted false))
(fn HighScoresCanvas._jinit [self commandListener allBinaryGameLayerManager gameInfo paintable highScoresFactoryInterface highScoresCanvasInputProcessorFactoryInterface]
  (java_super_init GameCommandCanvas self commandListener HighScoresCanvas.NAME (allBinaryGameLayerManager:getBackgroundBasicColor) (allBinaryGameLayerManager:getForegroundBasicColor))
  (HighScoresCanvas._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (set self.highScoresPaintable_pHighScoresCanvas paintable)
  (set self.highScoresFactoryInterface_pHighScoresCanvas highScoresFactoryInterface)
  (set self.highScoresCanvasInputProcessor_pHighScoresCanvas (highScoresCanvasInputProcessorFactoryInterface:getInstance self))
  (set self.gameInfo_pHighScoresCanvas gameInfo)
  (self.waitPaintable_pHighScoresCanvas:setBasicColorP (allBinaryGameLayerManager:getForegroundBasicColor))
  (: (self:getHighScoresPaintable) "setBasicColorP" (allBinaryGameLayerManager:getForegroundBasicColor))
  (set self.colorFillPaintable (: (ColorFillPaintableFactory.getInstance) "getInstance" (allBinaryGameLayerManager:getBackgroundBasicColor) false))
  (if (rawequal (or (. (self.highScoresHelper_pHighScoresCanvas:getHighScoresArray) "n") (length (self.highScoresHelper_pHighScoresCanvas:getHighScoresArray))) (or (. (. (NoHighScoresFactory.getInstance) "NO_HIGH_SCORES") "n") (length (. (NoHighScoresFactory.getInstance) "NO_HIGH_SCORES"))))
    (do
      (self:setPaintable self.waitPaintable_pHighScoresCanvas))
    (do
      (self.logUtil:putF "Show HighScores that are already loaded" self self.commonStrings.CONSTRUCTOR)
      (self:updateCommand self.currentCommand_pHighScoresCanvas)
      (self:setPaintable (self:getHighScoresPaintable))))
  (: (SecondaryThreadPool.getInstance) "runTask" (HighScoreRunnable.new self))
  self)
(fn HighScoresCanvas.new [...]
  (var self (setmetatable {} HighScoresCanvas))
  (HighScoresCanvas._jinit self ...)
  self)
(fn HighScoresCanvas.initCommands [self cmdListener]
  (self:removeAllCommands)
  (self:addCommand (. (GameCommandsFactory.getInstance) "CLOSE_AND_SHOW_GAME_CANVAS"))
  (self:setCommandListener cmdListener)
  (values))
(do
  (java_overload HighScoresCanvas "initCommands" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener")))) "ClassOrInterfaceType:CommandListener"))
(fn HighScoresCanvas.open [self]
  ((java_super GameCommandCanvas "open" 0) self)
  (self.highScoresCanvasInputProcessor_pHighScoresCanvas:open)
  (values))
(java_overload HighScoresCanvas "open" 0 nil "")
(fn HighScoresCanvas.close [self]
  ((java_super GameCommandCanvas "close" 0) self)
  (self.highScoresCanvasInputProcessor_pHighScoresCanvas:close)
  (values))
(java_overload HighScoresCanvas "close" 0 nil "")
(fn HighScoresCanvas.paint [self graphics]
  (self.colorFillPaintable:paint graphics)
  (self.paintable_pHighScoresCanvas:paint graphics)
  (if (not (rawequal self.waitPaintable_pHighScoresCanvas self.paintable_pHighScoresCanvas))
    (do
      (self.highScoresCanvasInputProcessor_pHighScoresCanvas:paint graphics)))
  ((java_super GameCommandCanvas "paint" 1) self graphics)
  (set self.hasPainted true))
(do
  (java_overload HighScoresCanvas "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn HighScoresCanvas.executeUpdate [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.highScoresFactoryInterface_pHighScoresCanvas:fetchHighScores (self:getGameInfo) self)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.UPDATE e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload HighScoresCanvas "executeUpdate" 0 nil "")
(fn HighScoresCanvas.getHighScoresPaintable [self]
  self.highScoresPaintable_pHighScoresCanvas)
(java_overload HighScoresCanvas "getHighScoresPaintable" 0 nil "")
(fn HighScoresCanvas.setHighScoresArray [self highScoresArray]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal highScoresArray nil))
        (do
          (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.commonStrings.START) "appendint" (or highScoresArray.n (length highScoresArray)))) self "setHighScoresArray"))
        (do
          (self.logUtil:putF self.commonStrings.START self "setHighScoresArray")))
      (self.highScoresHelper_pHighScoresCanvas:setHighScoresArray highScoresArray)
      (self:updateCommand self.currentCommand_pHighScoresCanvas)
      (self:setPaintable (self:getHighScoresPaintable))
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.UPDATE e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload HighScoresCanvas "setHighScoresArray" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table")))))) "ArrayType:[ClassOrInterfaceType:HighScores"))
(fn HighScoresCanvas.updateCommand [self command]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.commonStrings.START) "append" (self.stringUtil:toString command))) self self.commonStrings.UPDATE)
  (var gameCommandsFactory (GameCommandsFactory.getInstance))
  (if (self.highScoreCommandsFactory_pHighScoresCanvas:isHighScoreCommand command)
    (do
      (var index (self.highScoreCommandsFactory_pHighScoresCanvas:getIndex command))
      (var nextIndex (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (var highScoresArray (self.highScoresHelper_pHighScoresCanvas:getHighScoresArray))
      (if (>= nextIndex (or highScoresArray.n (length highScoresArray)))
        (do
          (set nextIndex 0)))
      (if (> (or highScoresArray.n (length highScoresArray)) 0)
        (do
          (: (self:getHighScoresPaintable) "setHighScores" (. highScoresArray (+ index 1))))
        (do
          (: (self:getHighScoresPaintable) "setHighScores" (NullHighScoresSingletonFactory.getInstance))))
      (if (not (rawequal index nextIndex))
        (do
          (self:removeAllCommands)
          (self:addCommand gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
          (self:addCommand (. self.highScoreCommandsFactory_pHighScoresCanvas.HIGH_SCORE_COMMANDS (+ nextIndex 1)))))))
  (set self.currentCommand_pHighScoresCanvas command)
  (self:close)
  ((java_super GameCommandCanvas "initMenu" 0) self)
  (self:open)
  (self.repaintBehavior:onChangeRepaint self)
  (values))
(do
  (java_overload HighScoresCanvas "updateCommand" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Command")))) "ClassOrInterfaceType:Command"))
(fn HighScoresCanvas.getGameInfo [self]
  self.gameInfo_pHighScoresCanvas)
(java_overload HighScoresCanvas "getGameInfo" 0 nil "")
(fn HighScoresCanvas.setPaintable [self paintable]
  (set self.paintable_pHighScoresCanvas paintable)
  (self.repaintBehavior:onChangeRepaint self)
  (values))
(do
  (java_overload HighScoresCanvas "setPaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable")))) "ClassOrInterfaceType:Paintable"))
(set HighScoresCanvas.NAME "HighScoresCanvas")
HighScoresCanvas

