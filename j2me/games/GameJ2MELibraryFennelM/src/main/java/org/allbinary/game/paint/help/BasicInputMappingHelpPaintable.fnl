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
;; package org.allbinary.game.paint.help
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BasicInputMappingHelpPaintable {})
(tset package.loaded "org.allbinary.game.paint.help.BasicInputMappingHelpPaintable" BasicInputMappingHelpPaintable)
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
(var GameKey (java_lazy "org.allbinary.game.input.GameKey"))
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var PlatformInputMappingFactory (java_lazy "org.allbinary.game.input.PlatformInputMappingFactory"))
(var GameInputMapping (java_lazy "org.allbinary.game.input.mapping.GameInputMapping"))
(var PersistentInputMapping (java_lazy "org.allbinary.game.input.mapping.PersistentInputMapping"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var HelpPaintable (require "org.allbinary.game.paint.help.HelpPaintable"))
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
(fn java_super [class name count]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_20) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_20 true) (set jf_val_20 method)))
    (when (not jf_ret_20)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_20 true) (set jf_val_20 method)))
      (when (not jf_ret_20)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_20 jf_val_20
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
(set BasicInputMappingHelpPaintable.__index BasicInputMappingHelpPaintable)
(set BasicInputMappingHelpPaintable.className "BasicInputMappingHelpPaintable")
(set BasicInputMappingHelpPaintable.javaClassName "org.allbinary.game.paint.help.BasicInputMappingHelpPaintable")
(setmetatable BasicInputMappingHelpPaintable {"__index" HelpPaintable})
(fn BasicInputMappingHelpPaintable._init_fields [self]
  (if (= self.gameInputMappingArray nil)
    (do
      (set self.gameInputMappingArray nil)))
  (set self.NONE (. (GameKeyFactory.getInstance) "NONE")))
(fn BasicInputMappingHelpPaintable._jinit [self gameInputMappingArray basicColor]
  (java_super_init HelpPaintable self "Help Screen" (. (BasicColorFactory.getInstance) "BLACK") basicColor)
  (BasicInputMappingHelpPaintable._init_fields self)
  (set self.gameInputMappingArray gameInputMappingArray)
  (self:update self.NONE self.NONE)
  self)
(fn BasicInputMappingHelpPaintable.new [...]
  (var self (setmetatable {} BasicInputMappingHelpPaintable))
  (BasicInputMappingHelpPaintable._jinit self ...)
  self)
(fn BasicInputMappingHelpPaintable.update [self selectedGameKey selectedInput]
  (var gameKeyMapping (: (PlatformInputMappingFactory.getInstance) "getPersistentInputMappingInstance"))
  (var EQUAL " = ")
  (var stringMaker (StringMaker.new))
  (var size (or self.gameInputMappingArray.n (length self.gameInputMappingArray)))
  (var keyInfo (java_new_array nil size))
  (var gameInputMapping nil)
  (var gameKey nil)
  (var list_jf nil)
  (for [index 0 (- size 1)]
    (set gameInputMapping (. self.gameInputMappingArray (+ index 1)))
    (set gameKey (gameInputMapping:getGameKey))
    (set list_jf (: (gameKeyMapping:getInputMapping) "getMappedInput" gameKey))
    (stringMaker:delete 0 (: stringMaker "length"))
    (tset keyInfo (+ index 1) (tostring (: (: (stringMaker:append (gameInputMapping:getName)) "append" EQUAL) "append" (self:get list_jf)))))
  ((java_super HelpPaintable "setInputInfoP" 1) self keyInfo)
  (values))
(do
  (java_overload BasicInputMappingHelpPaintable "update" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "GameKey"))) (or (= java_a2 nil) (java_is java_a2 "Input"))))))
(fn BasicInputMappingHelpPaintable.get [self keyList]
  (var commonSeps (CommonSeps.getInstance))
  (var stringBuffer (StringMaker.new))
  (var AND "and ")
  (var key nil)
  (var size (keyList:size))
  (for [index 0 (- size 1)]
    (set key (. keyList.objectArray (+ index 1)))
    (stringBuffer:append (key:getName))
    (if (< (+ index 1) (keyList:size))
      (do
        (if (rawequal (keyList:size) 2)
          (do
            (: (stringBuffer:append commonSeps.SPACE) "append" AND))
          (do
            (if (rawequal (+ index 2) (keyList:size))
              (do
                (stringBuffer:append commonSeps.COMMA_SEP)
                (stringBuffer:append AND))
              (do
                (stringBuffer:append commonSeps.COMMA_SEP))))))))
  (tostring stringBuffer))
(do
  (java_overload BasicInputMappingHelpPaintable "get" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicArrayList"))))))
BasicInputMappingHelpPaintable

