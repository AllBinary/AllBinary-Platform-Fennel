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
;; package org.allbinary.game.layer
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AllBinaryGameLayerManager {})
(tset package.loaded "org.allbinary.game.layer.AllBinaryGameLayerManager" AllBinaryGameLayerManager)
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
(var GameInfo (java_lazy "org.allbinary.game.GameInfo"))
(var NullPlayerGameInputComposite (java_lazy "org.allbinary.game.input.NullPlayerGameInputComposite"))
(var PlayerGameInputCompositeInterface (java_lazy "org.allbinary.game.input.PlayerGameInputCompositeInterface"))
(var ItemColorFactory (java_lazy "org.allbinary.graphics.ItemColorFactory"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var AllBinaryLayerManager (require "org.allbinary.layer.AllBinaryLayerManager"))
(var LayerProcessor (java_lazy "org.allbinary.layer.LayerProcessor"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set AllBinaryGameLayerManager.__index AllBinaryGameLayerManager)
(set AllBinaryGameLayerManager.className "AllBinaryGameLayerManager")
(set AllBinaryGameLayerManager.javaClassName "org.allbinary.game.layer.AllBinaryGameLayerManager")
(setmetatable AllBinaryGameLayerManager {"__index" AllBinaryLayerManager})
(fn AllBinaryGameLayerManager._init_fields [self]
  (if (= self.backgroundBasicColor nil)
    (do
      (set self.backgroundBasicColor nil)))
  (if (= self.foregroundBasicColor nil)
    (do
      (set self.foregroundBasicColor nil)))
  (if (= self.gameInfo nil)
    (do
      (set self.gameInfo nil)))
  (set self.playerGameInputCompositeInterface NullPlayerGameInputComposite.NULL_PLAYER_GAME_INPUT_COMPOSITE))
(fn AllBinaryGameLayerManager.getNullInstance []
  (if (rawequal AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER (AllBinaryGameLayerManager.new (. (BasicColorFactory.getInstance) "BLACK") (. (BasicColorFactory.getInstance) "WHITE") GameInfo.NONE))))
  AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER)
(fn AllBinaryGameLayerManager._jinit [self backgroundBasicColor foregroundBasicColor gameInfo]
  (java_super_init AllBinaryLayerManager self)
  (AllBinaryGameLayerManager._init_fields self)
  (set self.backgroundBasicColor backgroundBasicColor)
  (set self.foregroundBasicColor foregroundBasicColor)
  (var itemColorFactory (ItemColorFactory.getInstance))
  (set itemColorFactory.INVERT_PAINT ((. (require "allbinary_java") "number_value") self.backgroundBasicColor "intValue"))
  (set itemColorFactory.PAINT ((. (require "allbinary_java") "number_value") self.foregroundBasicColor "intValue"))
  (set self.gameInfo gameInfo)
  self)
(fn AllBinaryGameLayerManager.new [...]
  (var self (setmetatable {} AllBinaryGameLayerManager))
  (AllBinaryGameLayerManager._jinit self ...)
  self)
(fn AllBinaryGameLayerManager.getLayerManager [self]
  self)
(java_overload AllBinaryGameLayerManager "getLayerManager" 0)
(fn AllBinaryGameLayerManager.init [self] nil)
(java_overload AllBinaryGameLayerManager "init" 0)
(fn AllBinaryGameLayerManager.getBackgroundBasicColor [self]
  self.backgroundBasicColor)
(java_overload AllBinaryGameLayerManager "getBackgroundBasicColor" 0)
(fn AllBinaryGameLayerManager.setBackgroundBasicColor [self backgroundBasicColor]
  (set self.backgroundBasicColor backgroundBasicColor)
  (tset (ItemColorFactory.getInstance) "INVERT_PAINT" ((. (require "allbinary_java") "number_value") self.backgroundBasicColor "intValue")))
(do
  (java_overload AllBinaryGameLayerManager "setBackgroundBasicColor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor"))))))
(fn AllBinaryGameLayerManager.getForegroundBasicColor [self]
  self.foregroundBasicColor)
(java_overload AllBinaryGameLayerManager "getForegroundBasicColor" 0)
(fn AllBinaryGameLayerManager.setForegroundBasicColor [self foregroundBasicColor]
  (set self.foregroundBasicColor foregroundBasicColor)
  (tset (ItemColorFactory.getInstance) "PAINT" ((. (require "allbinary_java") "number_value") self.foregroundBasicColor "intValue")))
(do
  (java_overload AllBinaryGameLayerManager "setForegroundBasicColor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor"))))))
(fn AllBinaryGameLayerManager.getGameInfo [self]
  self.gameInfo)
(java_overload AllBinaryGameLayerManager "getGameInfo" 0)
(fn AllBinaryGameLayerManager.setGameInfo [self gameInfo]
  (set self.gameInfo gameInfo))
(do
  (java_overload AllBinaryGameLayerManager "setGameInfo" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "GameInfo"))))))
(fn AllBinaryGameLayerManager.setLayerProcessorList [self list_jf]
  (var layerProcessorInterfaceArray (java_new_array nil (list_jf:size)))
  (var size (or layerProcessorInterfaceArray.n (length layerProcessorInterfaceArray)))
  (for [index 0 (- size 1)]
    (tset layerProcessorInterfaceArray (+ index 1) (. list_jf.objectArray (+ index 1))))
  (self:setLayerProcessorArray layerProcessorInterfaceArray)
  (values))
(do
  (java_overload AllBinaryGameLayerManager "setLayerProcessorList" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
(fn AllBinaryGameLayerManager.setPlayerGameInputCompositeInterface [self playerGameInputCompositeInterface]
  (set self.playerGameInputCompositeInterface playerGameInputCompositeInterface))
(do
  (java_overload AllBinaryGameLayerManager "setPlayerGameInputCompositeInterface" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PlayerGameInputCompositeInterface"))))))
(fn AllBinaryGameLayerManager.getPlayerGameInputCompositeInterface [self]
  self.playerGameInputCompositeInterface)
(java_overload AllBinaryGameLayerManager "getPlayerGameInputCompositeInterface" 0)
(set AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER (. (NullUtil.getInstance) "NULL_OBJECT"))
(set AllBinaryGameLayerManager.ID (: (SmallIntegerSingletonFactory.getInstance) "getAt" 22))
AllBinaryGameLayerManager

