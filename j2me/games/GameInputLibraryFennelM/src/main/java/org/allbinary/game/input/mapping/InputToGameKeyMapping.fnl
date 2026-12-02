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
;; package org.allbinary.game.input.mapping
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var InputToGameKeyMapping {})
(tset package.loaded "org.allbinary.game.input.mapping.InputToGameKeyMapping" InputToGameKeyMapping)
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
(var GameKey (java_lazy "org.allbinary.game.input.GameKey"))
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var InputMapping (require "org.allbinary.game.input.mapping.InputMapping"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
  (var jf_ret_14 false)
  (var jf_val_14 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_14]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_14 true) (set jf_val_14 true))))))
          (if jf_ret_14 jf_val_14
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var class class)
  (while (and (not jf_ret_16) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_16 true) (set jf_val_16 true)))
    (when (not jf_ret_16)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_16 true) (set jf_val_16 true)))
      (when (not jf_ret_16)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_16 true) (set jf_val_16 true))))))
        (when (not jf_ret_16)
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
  (if jf_ret_16 jf_val_16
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
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_25) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_25 true) (set jf_val_25 method)))
    (when (not jf_ret_25)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_25 true) (set jf_val_25 method)))
      (when (not jf_ret_25)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_25 jf_val_25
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
(set InputToGameKeyMapping.__index InputToGameKeyMapping)
(set InputToGameKeyMapping.className "InputToGameKeyMapping")
(set InputToGameKeyMapping.javaClassName "org.allbinary.game.input.mapping.InputToGameKeyMapping")
(setmetatable InputToGameKeyMapping {"__index" InputMapping})
(fn InputToGameKeyMapping._init_fields [self]
  (set self.gameKeyFactory (GameKeyFactory.getInstance))
  (set self.mappedGameKeys [self.gameKeyFactory.UP self.gameKeyFactory.DOWN self.gameKeyFactory.LEFT self.gameKeyFactory.RIGHT])
  (set self.platformToGameKeyMapping (java_new_array nil (. (InputFactory.getInstance) "MAX")))
  (set self.negativePlatformToGameKeyMapping (java_new_array nil 0)))
(fn InputToGameKeyMapping.getNullInstance []
  (if (rawequal InputToGameKeyMapping.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set InputToGameKeyMapping.instance_f (InputToGameKeyMapping.new))))
  InputToGameKeyMapping.instance_f)
(fn InputToGameKeyMapping._jinit [self]
  (java_super_init InputMapping self)
  (InputToGameKeyMapping._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (self:clear)
  self)
(fn InputToGameKeyMapping.new [...]
  (var self (setmetatable {} InputToGameKeyMapping))
  (InputToGameKeyMapping._jinit self ...)
  self)
(fn InputToGameKeyMapping.clear [self]
  (for [index (- (or self.platformToGameKeyMapping.n (length self.platformToGameKeyMapping)) 1) 0 (- 1)]
    (tset self.platformToGameKeyMapping (+ index 1) self.gameKeyFactory.NONE)))
(java_overload InputToGameKeyMapping "clear" 0)
(fn InputToGameKeyMapping.removeAll [self]
  ((java_super InputMapping "removeAll" 0) self)
  (self:clear)
  (values))
(java_overload InputToGameKeyMapping "removeAll" 0)
(fn InputToGameKeyMapping.addMapping [self inputToGameKeyMapping]
  (for [index (- (inputToGameKeyMapping:getMaxMappable) 1) 0 (- 1)]
    (var input (inputToGameKeyMapping:getInstance index))
    (if (not (rawequal input self.gameKeyFactory.NONE))
      (do
        (self:addAll input (inputToGameKeyMapping:getMappedInput input))))))
(do
  (java_overload InputToGameKeyMapping "addMapping" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "InputToGameKeyMapping"))))))
(fn InputToGameKeyMapping.addAll [self input list_jf]
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (var mappedToInput (. list_jf.objectArray (+ index 1)))
    (self:add input mappedToInput)))
(do
  (java_overload InputToGameKeyMapping "addAll" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Input"))) (or (= java_a2 nil) (java_is java_a2 "BasicArrayList"))))))
(fn InputToGameKeyMapping.add [self input mappedToInput]
  ((java_super InputMapping "add" 2) self input mappedToInput)
  (: self "set" input mappedToInput)
  (values))
(do
  (java_overload InputToGameKeyMapping "add" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Input"))) (or (= java_a2 nil) (java_is java_a2 "Input"))))))
(fn InputToGameKeyMapping.remove [self input mappedToInput]
  (self.logUtil:putF (tostring (: (: (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "START_LABEL")) "append" (: (StringUtil.getInstance) "toString" input)) "append" " == ") "append" (: (StringUtil.getInstance) "toString" mappedToInput))) self "InputToGameKeyMapping::remove")
  ((java_super InputMapping "remove" 2) self input mappedToInput)
  (: self "set" input self.gameKeyFactory.NONE)
  (values))
(do
  (java_overload InputToGameKeyMapping "remove" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Input"))) (or (= java_a2 nil) (java_is java_a2 "Input"))))))
(tset InputToGameKeyMapping "set" (fn [self input mappedToInput]
  (var id (mappedToInput:getId))
  (if (and (>= id 0) (< id (or self.platformToGameKeyMapping.n (length self.platformToGameKeyMapping))))
    (do
      (tset self.platformToGameKeyMapping (+ id 1) input)))))
(do
  (java_overload InputToGameKeyMapping "set" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Input"))) (or (= java_a2 nil) (java_is java_a2 "Input"))))))
(fn InputToGameKeyMapping.getMaxMappable [self]
  (or self.platformToGameKeyMapping.n (length self.platformToGameKeyMapping)))
(java_overload InputToGameKeyMapping "getMaxMappable" 0)
(fn InputToGameKeyMapping.getReverseInstance [self id]
  (var list_jf (BasicArrayListD.new))
  (var inputFactory (InputFactory.getInstance))
  (for [index 0 (- (or self.platformToGameKeyMapping.n (length self.platformToGameKeyMapping)) 1)]
    (if (rawequal (: (. self.platformToGameKeyMapping (+ index 1)) "getId") id)
      (do
        (var input (inputFactory:getInstanceById index))
        (if (not (rawequal input nil))
          (do
            (list_jf:add input))))))
  list_jf)
(do
  (java_overload InputToGameKeyMapping "getReverseInstance" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn InputToGameKeyMapping.initGameKey [self canvas gameKey]
  (var key (canvas:getKeyCode (gameKey:getId)))
  (if (and (< key 0) (< (- key) (or self.negativePlatformToGameKeyMapping.n (length self.negativePlatformToGameKeyMapping))))
    (do
      (tset self.negativePlatformToGameKeyMapping (+ (- key) 1) gameKey)) (> key 0)
    (do
      (if (rawequal (. self.platformToGameKeyMapping (+ key 1)) self.gameKeyFactory.NONE)
        (do
          (tset self.platformToGameKeyMapping (+ key 1) gameKey))))
    (do
      (PreLogUtil.putOE (tostring (: (: (: (StringMaker.new) "append" (tostring gameKey)) "append" (. (CommonSeps.getInstance) "COLON_SEP")) "appendint" key)) self self.commonStrings.INIT ((. (require "java.lang.Exception") "new"))))))
(do
  (java_overload InputToGameKeyMapping "initGameKey" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Canvas"))) (or (= java_a2 nil) (java_is java_a2 "GameKey"))))))
(fn InputToGameKeyMapping.getSmallestCanvasGameKeyCode [self canvas]
  (var nextKey 0)
  (var smallestKey 0)
  (do
    (var index (or self.mappedGameKeys.n (length self.mappedGameKeys)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (set nextKey (canvas:getKeyCode (: (. self.mappedGameKeys (+ index 1)) "getId")))
      (if (< nextKey smallestKey)
        (do
          (set smallestKey nextKey)))))
  smallestKey)
(do
  (java_overload InputToGameKeyMapping "getSmallestCanvasGameKeyCode" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Canvas"))))))
(fn InputToGameKeyMapping.init [self canvas]
  (var (try_ok try_error try_value) (pcall (fn []
      (var negativePlatformToGameKeyMapping (java_new_array nil 0))
      (var smallestKey (self:getSmallestCanvasGameKeyCode canvas))
      (if (< smallestKey 0)
        (do
          (set smallestKey (- smallestKey 1))
          (if (< smallestKey (- 256))
            (do
              (set smallestKey (- 256))))
          (set negativePlatformToGameKeyMapping (java_new_array nil (- smallestKey)))
          (do
            (var index (or negativePlatformToGameKeyMapping.n (length negativePlatformToGameKeyMapping)))
            (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
              (tset negativePlatformToGameKeyMapping (+ index 1) self.gameKeyFactory.NONE)))
          (set self.negativePlatformToGameKeyMapping negativePlatformToGameKeyMapping)))
      (do
        (var index (or self.mappedGameKeys.n (length self.mappedGameKeys)))
        (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
          (self:initGameKey canvas (. self.mappedGameKeys (+ index 1))))))))
  (if (not try_ok)
    (do
      (var t try_error)
      (if (not= (type t) "table")
        (do
          (set t ((. (require "java.lang.RuntimeException") "new") (tostring t)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.INIT t))))
(do
  (java_overload InputToGameKeyMapping "init" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Canvas"))))))
(fn InputToGameKeyMapping.getInstanceForCanvas [self canvas id]
  (if (and (>= id 0) (< id (or self.platformToGameKeyMapping.n (length self.platformToGameKeyMapping))))
    (do
      (. self.platformToGameKeyMapping (+ id 1))) (and (< id 0) (< (- id) (or self.negativePlatformToGameKeyMapping.n (length self.negativePlatformToGameKeyMapping))))
    (do
      (. self.negativePlatformToGameKeyMapping (+ (- id) 1)))
    (do
      self.gameKeyFactory.NONE)))
(do
  (java_overload InputToGameKeyMapping "getInstanceForCanvas" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Canvas"))) (= (type java_a2) "number")))))
(fn InputToGameKeyMapping.getInstance [self id]
  (if (and (>= id 0) (< id (or self.platformToGameKeyMapping.n (length self.platformToGameKeyMapping))))
    (do
      (. self.platformToGameKeyMapping (+ id 1))) (and (< id 0) (< (- id) (or self.negativePlatformToGameKeyMapping.n (length self.negativePlatformToGameKeyMapping))))
    (do
      (. self.negativePlatformToGameKeyMapping (+ (- id) 1)))
    (do
      self.gameKeyFactory.NONE)))
(do
  (java_overload InputToGameKeyMapping "getInstance" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(set InputToGameKeyMapping.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
InputToGameKeyMapping

