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
(java_overload NullInputRobot "getName" 0)
(fn NullInputRobot.getHelpSet [self]
  nil)
(java_overload NullInputRobot "getHelpSet" 0)
(fn NullInputRobot.getMousePoint [self]
  (PointFactory.getInstance 0 0))
(java_overload NullInputRobot "getMousePoint" 0)
(fn NullInputRobot.keyPress [self keycode]
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "KeyCode: ") ((. (require "allbinary_java") "to_string") keycode)) self "keyPress")
  (values))
(do
  (java_overload NullInputRobot "keyPress" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn NullInputRobot.keyRelease [self keycode]
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "KeyCode: ") ((. (require "allbinary_java") "to_string") keycode)) self "keyRelease")
  (values))
(do
  (java_overload NullInputRobot "keyRelease" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn NullInputRobot.mouseMove_j2 [self x y]
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "X: ") ((. (require "allbinary_java") "to_string") x))) ((. (require "allbinary_java") "to_string") " Y: "))) ((. (require "allbinary_java") "to_string") y)) self "mouseMove")
  (values))
(fn NullInputRobot.mousePress [self buttons]
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Buttons: ") ((. (require "allbinary_java") "to_string") buttons)) self "mousePress")
  (values))
(do
  (java_overload NullInputRobot "mousePress" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn NullInputRobot.mouseRelease [self buttons]
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Buttons: ") ((. (require "allbinary_java") "to_string") buttons)) self "mouseRelease")
  (values))
(do
  (java_overload NullInputRobot "mouseRelease" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn NullInputRobot.createScreenCapture [self screenRect]
  nil)
(do
  (java_overload NullInputRobot "createScreenCapture" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Rectangle"))))))
(fn NullInputRobot.delay [self ms] nil)
(do
  (java_overload NullInputRobot "delay" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn NullInputRobot.getAutoDelay [self]
  (- 1))
(java_overload NullInputRobot "getAutoDelay" 0)
(fn NullInputRobot.getPixelColor [self x y]
  nil)
(do
  (java_overload NullInputRobot "getPixelColor" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))) (or (= java_a2 nil) (= (math.type java_a2) "integer"))))))
(fn NullInputRobot.isAutoWaitForIdle [self]
  false)
(java_overload NullInputRobot "isAutoWaitForIdle" 0)
(fn NullInputRobot.mouseWheel [self wheelAmt] nil)
(do
  (java_overload NullInputRobot "mouseWheel" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn NullInputRobot.setAutoDelay [self ms] nil)
(do
  (java_overload NullInputRobot "setAutoDelay" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (math.type java_a1) "integer"))))))
(fn NullInputRobot.setAutoWaitForIdle [self isOn] nil)
(do
  (java_overload NullInputRobot "setAutoWaitForIdle" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean")))))
(fn NullInputRobot.toString [self]
  "DirectXWindowsInputRobot")
(java_overload NullInputRobot "toString" 0)
(do
  (set NullInputRobot.__tostring (fn [self]
      (self:toString))))
(fn NullInputRobot.waitForIdle [self] nil)
(java_overload NullInputRobot "waitForIdle" 0)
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

