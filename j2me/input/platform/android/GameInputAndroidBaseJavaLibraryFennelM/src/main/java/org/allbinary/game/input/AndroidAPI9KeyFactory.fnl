;; Generated Code Do Not Modify
;; package org.allbinary.game.input
(var AndroidAPI9KeyFactory {})
(tset package.loaded "org.allbinary.game.input.AndroidAPI9KeyFactory" AndroidAPI9KeyFactory)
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
(var KeyEvent (java_lazy "android.view.KeyEvent"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var AndroidKeyFactory (require "org.allbinary.game.input.AndroidKeyFactory"))
(var AndroidGameKey (java_lazy "org.allbinary.game.input.AndroidGameKey"))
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
(set AndroidAPI9KeyFactory.__index AndroidAPI9KeyFactory)
(set AndroidAPI9KeyFactory.className "AndroidAPI9KeyFactory")
(set AndroidAPI9KeyFactory.javaClassName "org.allbinary.game.input.AndroidAPI9KeyFactory")
(setmetatable AndroidAPI9KeyFactory {"__index" AndroidKeyFactory})
(fn AndroidAPI9KeyFactory.getInstance []
  (if (rawequal AndroidAPI9KeyFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set AndroidAPI9KeyFactory.instance_f (AndroidAPI9KeyFactory.new))))
  AndroidAPI9KeyFactory.instance_f)
(fn AndroidAPI9KeyFactory._jinit [self]
  (java_super_init AndroidKeyFactory self)
  (set self.KEYCODE_BUTTON_L1 (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_L1 "BUTTON L1"))
  (set self.KEYCODE_BUTTON_R1 (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_R1 "BUTTON R1"))
  (set self.KEYCODE_BUTTON_THUMBR (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_THUMBR "BUTTON THUMBR"))
  (set self.KEYCODE_BUTTON_THUMBL (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_THUMBL "BUTTON THUMBL"))
  (set self.KEYCODE_BUTTON_START (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_START "BUTTON START"))
  (set self.KEYCODE_BUTTON_MODE (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_MODE "BUTTON MODE"))
  (set self.KEYCODE_BUTTON_B (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_B "BUTTON B"))
  (set self.KEYCODE_BUTTON_A (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_A "BUTTON A"))
  (set self.KEYCODE_BUTTON_X (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_X "BUTTON X"))
  (set self.KEYCODE_BUTTON_Y (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_Y "BUTTON Y"))
  (set self.KEYCODE_BUTTON_L2 (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_L2 "BUTTON L2"))
  (set self.KEYCODE_BUTTON_R2 (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_R2 "BUTTON R2"))
  (set self.KEYCODE_BUTTON_SELECT (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_SELECT "BUTTON SELECT"))
  (set self.KEYCODE_BUTTON_C (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_C "BUTTON C"))
  (set self.KEYCODE_BUTTON_Z (AndroidGameKey.new KeyEvent.KEYCODE_BUTTON_Z "BUTTON Z"))
  self)
(fn AndroidAPI9KeyFactory.new [...]
  (var self (setmetatable {} AndroidAPI9KeyFactory))
  (AndroidAPI9KeyFactory._jinit self ...)
  self)
(set AndroidAPI9KeyFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
AndroidAPI9KeyFactory

