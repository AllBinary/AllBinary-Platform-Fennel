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
;; package org.allbinary.game.input
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var TestingInputSingleton {})
(tset package.loaded "org.allbinary.game.input.TestingInputSingleton" TestingInputSingleton)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var AllBinaryGameLayer (require "org.allbinary.game.layer.AllBinaryGameLayer"))
(var RectangleFactory (java_lazy "org.allbinary.graphics.RectangleFactory"))
(var NullPaintable (java_lazy "org.allbinary.graphics.paint.NullPaintable"))
(var PaintableInterface (java_lazy "org.allbinary.graphics.paint.PaintableInterface"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var ViewPosition (java_lazy "org.allbinary.view.ViewPosition"))
(var GameInputInterface (require "org.allbinary.game.input.GameInputInterface"))
(var GameInputProcessor (java_lazy "org.allbinary.game.input.GameInputProcessor"))
(var GameInputProcessorUtil (java_lazy "org.allbinary.game.input.GameInputProcessorUtil"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var TestInputInterface (java_lazy "org.allbinary.game.input.TestInputInterface"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set TestingInputSingleton.__index TestingInputSingleton)
(set TestingInputSingleton.className "TestingInputSingleton")
(set TestingInputSingleton.javaClassName "org.allbinary.game.input.TestingInputSingleton")
(setmetatable TestingInputSingleton {"__index" AllBinaryGameLayer})
(set TestingInputSingleton.java_implements " GameInputInterface ")
(do
  (set TestingInputSingleton.java_interfaces (fn []
      [GameInputInterface])))
(fn TestingInputSingleton._init_fields [self]
  (set self.inputProcessorArray (java_new_array nil (. (InputFactory.getInstance) "MAX")))
  (set self.testInputPaintable (NullPaintable.getInstance)))
(fn TestingInputSingleton.getInstance []
  TestingInputSingleton.instance_f)
(fn TestingInputSingleton._jinit [self]
  (java_super_init AllBinaryGameLayer self (. (StringUtil.getInstance) "EMPTY_STRING") RectangleFactory.SINGLETON (ViewPosition.getInstanceD))
  (TestingInputSingleton._init_fields self)
  (GameInputProcessorUtil.init self.inputProcessorArray)
  self)
(fn TestingInputSingleton.new [...]
  (var self (setmetatable {} TestingInputSingleton))
  (TestingInputSingleton._jinit self ...)
  self)
(fn TestingInputSingleton.initInputProcessors [self] nil)
(java_overload TestingInputSingleton "initInputProcessors" 0)
(fn TestingInputSingleton.initInputProcessorsForTestInput [self aTestInputInterface]
  (var testInputInterface aTestInputInterface)
  (set self.testInputPaintable testInputInterface)
  (tset self.inputProcessorArray (+ Canvas.UP 1) ((fn []
      (var o (or (and GameInputProcessor.new (GameInputProcessor.new)) (setmetatable {} {"__index" GameInputProcessor})))
      (fn o.processEvent [self allbinaryLayerManager gameKeyEvent]
        (testInputInterface:up)
        (values))
      (java_overload o "processEvent" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent")))))
      o)))
  (tset self.inputProcessorArray (+ Canvas.DOWN 1) ((fn []
      (var o (or (and GameInputProcessor.new (GameInputProcessor.new)) (setmetatable {} {"__index" GameInputProcessor})))
      (fn o.processEvent [self allbinaryLayerManager gameKeyEvent]
        (testInputInterface:down)
        (values))
      (java_overload o "processEvent" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent")))))
      o)))
  (tset self.inputProcessorArray (+ Canvas.LEFT 1) ((fn []
      (var o (or (and GameInputProcessor.new (GameInputProcessor.new)) (setmetatable {} {"__index" GameInputProcessor})))
      (fn o.processEvent [self allbinaryLayerManager gameKeyEvent]
        (testInputInterface:left)
        (values))
      (java_overload o "processEvent" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent")))))
      o)))
  (tset self.inputProcessorArray (+ Canvas.RIGHT 1) ((fn []
      (var o (or (and GameInputProcessor.new (GameInputProcessor.new)) (setmetatable {} {"__index" GameInputProcessor})))
      (fn o.processEvent [self allbinaryLayerManager gameKeyEvent]
        (testInputInterface:right)
        (values))
      (java_overload o "processEvent" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent")))))
      o)))
  (tset self.inputProcessorArray (+ Canvas.KEY_NUM7 1) ((fn []
      (var o (or (and GameInputProcessor.new (GameInputProcessor.new)) (setmetatable {} {"__index" GameInputProcessor})))
      (fn o.processEvent [self allbinaryLayerManager gameKeyEvent]
        (testInputInterface:strafeLeft)
        (values))
      (java_overload o "processEvent" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent")))))
      o)))
  (tset self.inputProcessorArray (+ Canvas.KEY_NUM9 1) ((fn []
      (var o (or (and GameInputProcessor.new (GameInputProcessor.new)) (setmetatable {} {"__index" GameInputProcessor})))
      (fn o.processEvent [self allbinaryLayerManager gameKeyEvent]
        (testInputInterface:strafeRight)
        (values))
      (java_overload o "processEvent" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "GameKeyEvent")))))
      o)))
  (GameInputProcessorUtil.init self.inputProcessorArray)
  (values))
(do
  (java_overload TestingInputSingleton "initInputProcessorsForTestInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TestInputInterface"))))))
(fn TestingInputSingleton.processInputList [self allbinaryLayerManager list_jf]
  (var key 0)
  (var gameKeyEvent nil)
  (var size (list_jf:size))
  (for [index 0 (- size 1)]
    (set gameKeyEvent (. list_jf.objectArray (+ index 1)))
    (set key (gameKeyEvent:getKey))
    (: (. self.inputProcessorArray (+ key 1)) "processEvent" allbinaryLayerManager GameKeyEvent.NONE)))
(do
  (java_overload TestingInputSingleton "processInputList" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList"))))))
(fn TestingInputSingleton.processInput [self allbinaryLayerManager]
  (self:processInputList allbinaryLayerManager (self:getGameKeyEventList))
  (: (self:getGameKeyEventList) "clear")
  (values))
(do
  (java_overload TestingInputSingleton "processInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))))))
(fn TestingInputSingleton.paint [self graphics]
  (self.testInputPaintable:paint graphics)
  (values))
(do
  (java_overload TestingInputSingleton "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn TestingInputSingleton.implmentsGameInputInterface [self]
  true)
(java_overload TestingInputSingleton "implmentsGameInputInterface" 0)
(set TestingInputSingleton.instance_f (TestingInputSingleton.new))
TestingInputSingleton

