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
;; package org.allbinary.input.motion.button
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CurrentlyPressedTouchButtonSingletonDebug {})
(tset package.loaded "org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingletonDebug" CurrentlyPressedTouchButtonSingletonDebug)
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
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CurrentlyPressedTouchButtonSingleton (require "org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingleton"))
(var TouchButtonInput (java_lazy "org.allbinary.input.motion.button.TouchButtonInput"))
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
(set CurrentlyPressedTouchButtonSingletonDebug.__index CurrentlyPressedTouchButtonSingletonDebug)
(set CurrentlyPressedTouchButtonSingletonDebug.className "CurrentlyPressedTouchButtonSingletonDebug")
(set CurrentlyPressedTouchButtonSingletonDebug.javaClassName "org.allbinary.input.motion.button.CurrentlyPressedTouchButtonSingletonDebug")
(setmetatable CurrentlyPressedTouchButtonSingletonDebug {"__index" CurrentlyPressedTouchButtonSingleton})
(fn CurrentlyPressedTouchButtonSingletonDebug._init_fields [self]
  (set self.string_ (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.listString (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.appendText (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.PRESSED_AND_FIRED "pressed & fired")
  (set self.PRESSED_AND_NOT_FIRED "pressed in button but not fired")
  (set self.ASSOCIATED_RELEASED_AND_FIRED "assoc. rel & fired")
  (set self.RELEASED_AND_FIRED "rel & fired 1")
  (set self.RELEASED_AND_FIRED_2 "rel & fired 2")
  (set self.RELEASED_AND_NOT_FIRED "rel & not fired"))
(fn CurrentlyPressedTouchButtonSingletonDebug._jinit [self]
  (java_super_init CurrentlyPressedTouchButtonSingleton self)
  (CurrentlyPressedTouchButtonSingletonDebug._init_fields self)
  self)
(fn CurrentlyPressedTouchButtonSingletonDebug.new []
  (CurrentlyPressedTouchButtonSingletonDebug._jinit (setmetatable {} CurrentlyPressedTouchButtonSingletonDebug)))
(fn CurrentlyPressedTouchButtonSingletonDebug.getInstance []
  CurrentlyPressedTouchButtonSingletonDebug.instanceC)
(fn CurrentlyPressedTouchButtonSingletonDebug.appendTouchButtonInput [self append touchButtonInput]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (tostring touchButtonInput))
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (stringBuffer:append append)
  (set self.appendText (tostring stringBuffer))
  (set self.string_ (tostring (: (: (StringMaker.new) "append" self.listString) "append" self.appendText))))
(do
  (java_overload CurrentlyPressedTouchButtonSingletonDebug "appendTouchButtonInput" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (java_is java_a2 "TouchButtonInput"))))))
(fn CurrentlyPressedTouchButtonSingletonDebug.append [self append]
  (set self.appendText (tostring (: (: (StringMaker.new) "append" self.appendText) "append" append)))
  (set self.string_ (tostring (: (: (StringMaker.new) "append" self.listString) "append" self.appendText))))
(do
  (java_overload CurrentlyPressedTouchButtonSingletonDebug "append" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn CurrentlyPressedTouchButtonSingletonDebug.clearLog [self x y]
  (set self.appendText (tostring (: (: (StringMaker.new) "append" (GPoint.toStringStatic x y 0)) "append" (. (CommonSeps.getInstance) "SPACE"))))
  (set self.string_ (tostring (: (: (StringMaker.new) "append" self.listString) "append" self.appendText))))
(do
  (java_overload CurrentlyPressedTouchButtonSingletonDebug "clearLog" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn CurrentlyPressedTouchButtonSingletonDebug.releaseAndNotFired [self]
  (self:append self.RELEASED_AND_NOT_FIRED)
  (values))
(java_overload CurrentlyPressedTouchButtonSingletonDebug "releaseAndNotFired" 0)
(fn CurrentlyPressedTouchButtonSingletonDebug.releaseAndFired [self touchButtonInput]
  (self:appendTouchButtonInput self.RELEASED_AND_FIRED touchButtonInput)
  (values))
(do
  (java_overload CurrentlyPressedTouchButtonSingletonDebug "releaseAndFired" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TouchButtonInput"))))))
(fn CurrentlyPressedTouchButtonSingletonDebug.releaseAndFired2 [self touchButtonInput]
  (self:appendTouchButtonInput self.RELEASED_AND_FIRED_2 touchButtonInput)
  (values))
(do
  (java_overload CurrentlyPressedTouchButtonSingletonDebug "releaseAndFired2" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TouchButtonInput"))))))
(fn CurrentlyPressedTouchButtonSingletonDebug.releaseAndFiredAssociated [self touchButtonInput]
  (self:appendTouchButtonInput self.ASSOCIATED_RELEASED_AND_FIRED touchButtonInput)
  (values))
(do
  (java_overload CurrentlyPressedTouchButtonSingletonDebug "releaseAndFiredAssociated" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TouchButtonInput"))))))
(fn CurrentlyPressedTouchButtonSingletonDebug.pressedAndFired [self touchButtonInput]
  (self:appendTouchButtonInput self.PRESSED_AND_FIRED touchButtonInput)
  (values))
(do
  (java_overload CurrentlyPressedTouchButtonSingletonDebug "pressedAndFired" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TouchButtonInput"))))))
(fn CurrentlyPressedTouchButtonSingletonDebug.pressedAndNotFired [self touchButtonInput]
  (self:appendTouchButtonInput self.PRESSED_AND_NOT_FIRED touchButtonInput)
  (values))
(do
  (java_overload CurrentlyPressedTouchButtonSingletonDebug "pressedAndNotFired" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TouchButtonInput"))))))
(fn CurrentlyPressedTouchButtonSingletonDebug.removeAt [self index]
  (var touchButtonInput ((java_super CurrentlyPressedTouchButtonSingleton "removeAt" 1) self index))
  (set self.listString (tostring (. self "list")))
  (set self.string_ (tostring (: (: (StringMaker.new) "append" self.listString) "append" self.appendText)))
  touchButtonInput)
(do
  (java_overload CurrentlyPressedTouchButtonSingletonDebug "removeAt" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn CurrentlyPressedTouchButtonSingletonDebug.remove [self touchButtonInput]
  (var isRemoved ((java_super CurrentlyPressedTouchButtonSingleton "remove" 1) self touchButtonInput))
  (set self.listString (tostring (. self "list")))
  (set self.string_ (tostring (: (: (StringMaker.new) "append" self.listString) "append" self.appendText)))
  isRemoved)
(do
  (java_overload CurrentlyPressedTouchButtonSingletonDebug "remove" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TouchButtonInput"))))))
(fn CurrentlyPressedTouchButtonSingletonDebug.add [self touchButtonInput]
  ((java_super CurrentlyPressedTouchButtonSingleton "add" 1) self touchButtonInput)
  (set self.listString (tostring (. self "list")))
  (set self.string_ (tostring (: (: (StringMaker.new) "append" self.listString) "append" self.appendText))))
(do
  (java_overload CurrentlyPressedTouchButtonSingletonDebug "add" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "TouchButtonInput"))))))
(fn CurrentlyPressedTouchButtonSingletonDebug.toString [self]
  self.string_)
(java_overload CurrentlyPressedTouchButtonSingletonDebug "toString" 0)
(do
  (set CurrentlyPressedTouchButtonSingletonDebug.__tostring (fn [self]
      (self:toString))))
(set CurrentlyPressedTouchButtonSingletonDebug.instanceC (CurrentlyPressedTouchButtonSingletonDebug.new))
CurrentlyPressedTouchButtonSingletonDebug

