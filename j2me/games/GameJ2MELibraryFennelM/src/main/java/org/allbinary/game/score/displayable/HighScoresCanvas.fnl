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
(set HighScoresCanvas.__index HighScoresCanvas)
(set HighScoresCanvas.className "HighScoresCanvas")
(set HighScoresCanvas.javaClassName "org.allbinary.game.score.displayable.HighScoresCanvas")
(setmetatable HighScoresCanvas {"__index" GameCommandCanvas})
(set HighScoresCanvas.java_implements " HighScoresResultsListener ")
(do
  (set HighScoresCanvas.java_interfaces (fn []
      [HighScoresResultsListener])))
(fn HighScoresCanvas._init_fields [self]
  (set self.paintable (NullPaintable.getInstance))
  (set self.highScoreCommandsFactory (HighScoreCommandsFactory.getInstance))
  (set self.waitPaintable (SimpleTextPaintable.new self.commonStrings.PLEASE_WAIT_FOR_SERVER (. (BasicColorFactory.getInstance) "WHITE")))
  (if (= self.highScoresPaintable nil)
    (do
      (set self.highScoresPaintable nil)))
  (if (= self.highScoresFactoryInterface nil)
    (do
      (set self.highScoresFactoryInterface nil)))
  (if (= self.colorFillPaintable nil)
    (do
      (set self.colorFillPaintable nil)))
  (set self.highScoresHelper (HighScoresHelperBase.new))
  (if (= self.gameInfo nil)
    (do
      (set self.gameInfo nil)))
  (if (= self.highScoresCanvasInputProcessor nil)
    (do
      (set self.highScoresCanvasInputProcessor nil)))
  (set self.currentCommand (. self.highScoreCommandsFactory.HIGH_SCORE_COMMANDS 1))
  (set self.hasPainted false))
(fn HighScoresCanvas._jinit [self commandListener allBinaryGameLayerManager gameInfo paintable highScoresFactoryInterface highScoresCanvasInputProcessorFactoryInterface]
  (java_super_init GameCommandCanvas self commandListener HighScoresCanvas.NAME (allBinaryGameLayerManager:getBackgroundBasicColor) (allBinaryGameLayerManager:getForegroundBasicColor))
  (HighScoresCanvas._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (set self.highScoresPaintable paintable)
  (set self.highScoresFactoryInterface highScoresFactoryInterface)
  (set self.highScoresCanvasInputProcessor (highScoresCanvasInputProcessorFactoryInterface:getInstance self))
  (set self.gameInfo gameInfo)
  (self.waitPaintable:setBasicColorP (allBinaryGameLayerManager:getForegroundBasicColor))
  (: (self:getHighScoresPaintable) "setBasicColorP" (allBinaryGameLayerManager:getForegroundBasicColor))
  (set self.colorFillPaintable (: (ColorFillPaintableFactory.getInstance) "getInstance" (allBinaryGameLayerManager:getBackgroundBasicColor) false))
  (if (rawequal (or (. (self.highScoresHelper:getHighScoresArray) "n") (length (self.highScoresHelper:getHighScoresArray))) (or (. (. (NoHighScoresFactory.getInstance) "NO_HIGH_SCORES") "n") (length (. (NoHighScoresFactory.getInstance) "NO_HIGH_SCORES"))))
    (do
      (self:setPaintable self.waitPaintable))
    (do
      (self.logUtil:putF "Show HighScores that are already loaded" self self.commonStrings.CONSTRUCTOR)
      (self:updateCommand self.currentCommand)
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
      (and true (or (= java_a1 nil) (java_is java_a1 "CommandListener"))))))
(fn HighScoresCanvas.open [self]
  ((java_super GameCommandCanvas "open" 0) self)
  (self.highScoresCanvasInputProcessor:open)
  (values))
(java_overload HighScoresCanvas "open" 0)
(fn HighScoresCanvas.close [self]
  ((java_super GameCommandCanvas "close" 0) self)
  (self.highScoresCanvasInputProcessor:close)
  (values))
(java_overload HighScoresCanvas "close" 0)
(fn HighScoresCanvas.paint [self graphics]
  (self.colorFillPaintable:paint graphics)
  (self.paintable:paint graphics)
  (if (not (rawequal self.waitPaintable self.paintable))
    (do
      (self.highScoresCanvasInputProcessor:paint graphics)))
  ((java_super GameCommandCanvas "paint" 1) self graphics)
  (set self.hasPainted true))
(do
  (java_overload HighScoresCanvas "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn HighScoresCanvas.executeUpdate [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.highScoresFactoryInterface:fetchHighScores (self:getGameInfo) self)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.UPDATE e))))
(java_overload HighScoresCanvas "executeUpdate" 0)
(fn HighScoresCanvas.getHighScoresPaintable [self]
  self.highScoresPaintable)
(java_overload HighScoresCanvas "getHighScoresPaintable" 0)
(fn HighScoresCanvas.setHighScoresArray [self highScoresArray]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (rawequal highScoresArray nil))
        (do
          (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.commonStrings.START) "appendint" (or highScoresArray.n (length highScoresArray)))) self "setHighScoresArray"))
        (do
          (self.logUtil:putF self.commonStrings.START self "setHighScoresArray")))
      (self.highScoresHelper:setHighScoresArray highScoresArray)
      (self:updateCommand self.currentCommand)
      (self:setPaintable (self:getHighScoresPaintable))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.UPDATE e))))
(do
  (java_overload HighScoresCanvas "setHighScoresArray" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (and (and (and (= (type java_a1) "table") (= (getmetatable java_a1) nil)) (= java_a1.jt nil)) (or (= (. java_a1 1) nil) (= (type (. java_a1 1)) "table"))))))))
(fn HighScoresCanvas.updateCommand [self command]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.commonStrings.START) "append" (self.stringUtil:toString command))) self self.commonStrings.UPDATE)
  (var gameCommandsFactory (GameCommandsFactory.getInstance))
  (if (self.highScoreCommandsFactory:isHighScoreCommand command)
    (do
      (var index (self.highScoreCommandsFactory:getIndex command))
      (var nextIndex (+ index 1))
      (var highScoresArray (self.highScoresHelper:getHighScoresArray))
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
          (self:addCommand (. self.highScoreCommandsFactory.HIGH_SCORE_COMMANDS (+ nextIndex 1)))))))
  (set self.currentCommand command)
  (self:close)
  ((java_super GameCommandCanvas "initMenu" 0) self)
  (self:open)
  (self.repaintBehavior:onChangeRepaint self)
  (values))
(do
  (java_overload HighScoresCanvas "updateCommand" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Command"))))))
(fn HighScoresCanvas.getGameInfo [self]
  self.gameInfo)
(java_overload HighScoresCanvas "getGameInfo" 0)
(fn HighScoresCanvas.setPaintable [self paintable]
  (set self.paintable paintable)
  (self.repaintBehavior:onChangeRepaint self)
  (values))
(do
  (java_overload HighScoresCanvas "setPaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Paintable"))))))
(set HighScoresCanvas.NAME "HighScoresCanvas")
HighScoresCanvas

