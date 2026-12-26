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
;; package org.allbinary.input.automation.robot
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var NullInputRobot {})
(tset package.loaded "org.allbinary.input.automation.robot.NullInputRobot" NullInputRobot)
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
(var Point (java_lazy "java.awt.Point"))
(var Rectangle (java_lazy "java.awt.Rectangle"))
(var Color (java_lazy "java.awt.Color"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var HelpSet (java_lazy "javax.help.HelpSet"))
(var AbstractInputRobot (require "org.allbinary.input.automation.AbstractInputRobot"))
(var PointFactory (java_lazy "org.allbinary.input.automation.PointFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var InputRobotInterface (require "org.allbinary.input.automation.robot.InputRobotInterface"))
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
(set NullInputRobot.__index NullInputRobot)
(set NullInputRobot.className "NullInputRobot")
(set NullInputRobot.javaClassName "org.allbinary.input.automation.robot.NullInputRobot")
(setmetatable NullInputRobot {"__index" AbstractInputRobot})
(set NullInputRobot.java_implements " InputRobotInterface ")
(do
  (set NullInputRobot.java_interfaces (fn []
      [InputRobotInterface])))
(fn NullInputRobot._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn NullInputRobot._jinit [self]
  (java_super_init AbstractInputRobot self nil)
  (NullInputRobot._init_fields self)
  self)
(fn NullInputRobot.new [...]
  (var self (setmetatable {} NullInputRobot))
  (NullInputRobot._jinit self ...)
  self)
(fn NullInputRobot.getName [self]
  NullInputRobot.NAME)
(java_overload NullInputRobot "getName" 0 nil "")
(fn NullInputRobot.getHelpSet [self]
  nil)
(java_overload NullInputRobot "getHelpSet" 0 nil "")
(fn NullInputRobot.getMousePoint [self]
  (PointFactory.getInstance 0 0))
(java_overload NullInputRobot "getMousePoint" 0 nil "")
(fn NullInputRobot.keyPress [self keycode]
  (self.logUtil:putF (.. "KeyCode: " ((. (require "allbinary_java") "to_string") keycode)) self "keyPress")
  (values))
(do
  (java_overload NullInputRobot "keyPress" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer")))) "ClassOrInterfaceType:Integer"))
(fn NullInputRobot.keyRelease [self keycode]
  (self.logUtil:putF (.. "KeyCode: " ((. (require "allbinary_java") "to_string") keycode)) self "keyRelease")
  (values))
(do
  (java_overload NullInputRobot "keyRelease" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer")))) "ClassOrInterfaceType:Integer"))
(fn NullInputRobot.mouseMove_j2 [self x y]
  (self.logUtil:putF (.. "X: " (.. ((. (require "allbinary_java") "to_string") x) (.. " Y: " ((. (require "allbinary_java") "to_string") y)))) self "mouseMove")
  (values))
(fn NullInputRobot.mousePress [self buttons]
  (self.logUtil:putF (.. "Buttons: " ((. (require "allbinary_java") "to_string") buttons)) self "mousePress")
  (values))
(do
  (java_overload NullInputRobot "mousePress" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer")))) "ClassOrInterfaceType:Integer"))
(fn NullInputRobot.mouseRelease [self buttons]
  (self.logUtil:putF (.. "Buttons: " ((. (require "allbinary_java") "to_string") buttons)) self "mouseRelease")
  (values))
(do
  (java_overload NullInputRobot "mouseRelease" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer")))) "ClassOrInterfaceType:Integer"))
(fn NullInputRobot.createScreenCapture [self screenRect]
  nil)
(do
  (java_overload NullInputRobot "createScreenCapture" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Rectangle")))) "ClassOrInterfaceType:Rectangle"))
(fn NullInputRobot.delay [self ms] nil)
(do
  (java_overload NullInputRobot "delay" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer")))) "ClassOrInterfaceType:Integer"))
(fn NullInputRobot.getAutoDelay [self]
  (- 1))
(java_overload NullInputRobot "getAutoDelay" 0 nil "")
(fn NullInputRobot.getPixelColor [self x y]
  nil)
(do
  (java_overload NullInputRobot "getPixelColor" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))) (or (= java_a2 nil) (= (math.type java_a2) "integer")))) "ClassOrInterfaceType:Integer,ClassOrInterfaceType:Integer"))
(fn NullInputRobot.isAutoWaitForIdle [self]
  false)
(java_overload NullInputRobot "isAutoWaitForIdle" 0 nil "")
(fn NullInputRobot.mouseWheel [self wheelAmt] nil)
(do
  (java_overload NullInputRobot "mouseWheel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer")))) "ClassOrInterfaceType:Integer"))
(fn NullInputRobot.setAutoDelay [self ms] nil)
(do
  (java_overload NullInputRobot "setAutoDelay" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer")))) "ClassOrInterfaceType:Integer"))
(fn NullInputRobot.setAutoWaitForIdle [self isOn] nil)
(do
  (java_overload NullInputRobot "setAutoWaitForIdle" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn NullInputRobot.toString [self]
  "DirectXWindowsInputRobot")
(java_overload NullInputRobot "toString" 0 nil "")
(do
  (set NullInputRobot.__tostring (fn [self]
      (self:toString))))
(fn NullInputRobot.waitForIdle [self] nil)
(java_overload NullInputRobot "waitForIdle" 0 nil "")
(fn NullInputRobot.mouseMove_j1 [self point]
  ((java_super AbstractInputRobot "mouseMove" 1) self point)
  (values))
(fn NullInputRobot.mouseMove [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:mouseMove_j2 ...))
    (do
      (if (= count 1)
        (do
          (self:mouseMove_j1 ...))
        (do
          (var parent (. (getmetatable NullInputRobot) "__index"))
          (if parent.mouseMove
            (do
              (parent.mouseMove self ...))
            (do
              (error (.. "No method mouseMove takes " (.. count " arguments")))
              (values))))))))
(set NullInputRobot.mouseMove__jdispatcher NullInputRobot.mouseMove)
(fn NullInputRobot.mouseMoveToTarget_j1 [self rectangle]
  ((java_super AbstractInputRobot "mouseMoveToTarget" 1) self rectangle)
  (values))
(fn NullInputRobot.mouseMoveToTarget_j3 [self rectangle x y]
  ((java_super AbstractInputRobot "mouseMoveToTarget" 3) self rectangle x y)
  (values))
(fn NullInputRobot.mouseMoveToTarget [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:mouseMoveToTarget_j1 ...))
    (do
      (if (= count 3)
        (do
          (self:mouseMoveToTarget_j3 ...))
        (do
          (var parent (. (getmetatable NullInputRobot) "__index"))
          (if parent.mouseMoveToTarget
            (do
              (parent.mouseMoveToTarget self ...))
            (do
              (error (.. "No method mouseMoveToTarget takes " (.. count " arguments")))
              (values))))))))
(set NullInputRobot.mouseMoveToTarget__jdispatcher NullInputRobot.mouseMoveToTarget)
(set NullInputRobot.LIBRARY_NAME "null")
(set NullInputRobot.NAME "NULL")
NullInputRobot

