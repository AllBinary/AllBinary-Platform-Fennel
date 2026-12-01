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
;; package org.allbinary.game.displayable.canvas
(var CheatGameInputProcessor {})
(tset package.loaded "org.allbinary.game.displayable.canvas.CheatGameInputProcessor" CheatGameInputProcessor)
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
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
(var PlayerGameInput (require "org.allbinary.game.input.PlayerGameInput"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var GameKeyEventUtil (java_lazy "org.allbinary.game.input.event.GameKeyEventUtil"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var SpecialGameInputFactory (java_lazy "org.allbinary.game.layer.special.SpecialGameInputFactory"))
(var SpecialGameInputInterface (java_lazy "org.allbinary.game.layer.special.SpecialGameInputInterface"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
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
(set CheatGameInputProcessor.__index CheatGameInputProcessor)
(set CheatGameInputProcessor.className "CheatGameInputProcessor")
(set CheatGameInputProcessor.javaClassName "org.allbinary.game.displayable.canvas.CheatGameInputProcessor")
(setmetatable CheatGameInputProcessor {"__index" PlayerGameInput})
(fn CheatGameInputProcessor._init_fields [self]
  (set self.PROCESS_GAME "processGame")
  (if (= self.gameCanvas nil)
    (do
      (set self.gameCanvas nil)))
  (set self.gameKeyFactory (GameKeyFactory.getInstance)))
(fn CheatGameInputProcessor._jinit [self gameCanvas]
  (java_super_init PlayerGameInput self (BasicArrayListD.new) (BasicArrayListD.new) (- 1))
  (CheatGameInputProcessor._init_fields self)
  (set self.gameCanvas gameCanvas)
  self)
(fn CheatGameInputProcessor.new [...]
  (var self (setmetatable {} CheatGameInputProcessor))
  (CheatGameInputProcessor._jinit self ...)
  self)
(fn CheatGameInputProcessor.update [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gameLayerManager (self.gameCanvas:getLayerManager))
      (var list_jf (self:getGameKeyEventList))
      (var size (list_jf:size))
      (var jf_brk_24 false)
      (for [index 0 (- size 1) &until jf_brk_24]
        (var anyType (. list_jf.objectArray (+ index 1)))
        (var key (GameKeyEventUtil.getKey anyType))
        (if (rawequal key (self.gameKeyFactory.LEVEL_DOWN:getId))
          (do
            (CheatGameInputProcessor.inputProcessor:strafeLeft)
            (set jf_brk_24 true)) (rawequal key (self.gameKeyFactory.LEVEL_UP:getId))
          (do
            (CheatGameInputProcessor.inputProcessor:strafeRight)
            (set jf_brk_24 true)))
        (when (not jf_brk_24)
          (if (rawequal key (self.gameKeyFactory.LEFT:getId))
            (do
              (CheatGameInputProcessor.inputProcessor:left)
              (set jf_brk_24 true)) (rawequal key (self.gameKeyFactory.RIGHT:getId))
            (do
              (CheatGameInputProcessor.inputProcessor:right)
              (set jf_brk_24 true)) (rawequal key (self.gameKeyFactory.UP:getId))
            (do
              (CheatGameInputProcessor.inputProcessor:up)
              (set jf_brk_24 true)) (rawequal key (self.gameKeyFactory.DOWN:getId))
            (do
              (CheatGameInputProcessor.inputProcessor:down)
              (set jf_brk_24 true)) (rawequal key (self.gameKeyFactory.KEY_NUM1:getId))
            (do
              (CheatGameInputProcessor.inputProcessor:special1 gameLayerManager GameKeyEvent.NONE)
              (set jf_brk_24 true)) (rawequal key (self.gameKeyFactory.KEY_NUM3:getId))
            (do
              (CheatGameInputProcessor.inputProcessor:special2 gameLayerManager GameKeyEvent.NONE)
              (set jf_brk_24 true)))))
      (list_jf:clear)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.UPDATE e))))
(java_overload CheatGameInputProcessor "update" 0)
(set CheatGameInputProcessor.inputProcessor SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT)
CheatGameInputProcessor

