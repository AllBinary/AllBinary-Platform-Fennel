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
(var InputRobot {})
(tset package.loaded "org.allbinary.input.automation.robot.InputRobot" InputRobot)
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
(var Robot (java_lazy "java.awt.Robot"))
(var GraphicsDevice (java_lazy "java.awt.GraphicsDevice"))
(var MouseInfo (java_lazy "java.awt.MouseInfo"))
(var Point (java_lazy "java.awt.Point"))
(var Rectangle (java_lazy "java.awt.Rectangle"))
(var Color (java_lazy "java.awt.Color"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var HelpSet (java_lazy "javax.help.HelpSet"))
(var PointHelper (java_lazy "org.allbinary.input.automation.PointHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set InputRobot.__index InputRobot)
(set InputRobot.className "InputRobot")
(set InputRobot.javaClassName "org.allbinary.input.automation.robot.InputRobot")
(set InputRobot.java_implements " InputRobotInterface ")
(do
  (set InputRobot.java_interfaces (fn []
      [InputRobotInterface])))
(fn InputRobot._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.robot_pInputRobot nil)
    (do
      (set self.robot_pInputRobot nil))))
(fn InputRobot._jinit [self graphicsDevice]
  (InputRobot._init_fields self)
  (set self.robot_pInputRobot (Robot.new graphicsDevice))
  self)
(fn InputRobot.new [...]
  (var self (setmetatable {} InputRobot))
  (InputRobot._jinit self ...)
  self)
(fn InputRobot.getName [self]
  InputRobot.NAME)
(fn InputRobot.getHelpSet [self]
  nil)
(fn InputRobot.getMousePoint [self]
  (var point (: (MouseInfo.getPointerInfo) "getLocation"))
  point)
(fn InputRobot.mouseMoveToTarget_j3 [self rectangle x y]
  (var point (PointHelper.getCenterPoint rectangle))
  (self.robot_pInputRobot:mouseMove (+ point.x x) (+ point.y y))
  (var message ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (StringMaker.new) "append" "Moved Mouse To: x: ") "appendint" (java_int point.x)) "append" " y: ") "appendint" (java_int point.y)) "append" " in the middle of: ") "append" (: (StringUtil.getInstance) "toString" rectangle))))
  (self.logUtil:putF message self "moveMouseToTarget")
  (values))
(fn InputRobot.mouseMove_j1 [self point]
  (self:mouseMove point.x point.y)
  (values))
(fn InputRobot.mouseMove_j2_1 [self x y]
  (self.robot_pInputRobot:mouseMove x y)
  (var message ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "Moved Mouse To: x: ") "appendint" x) "append" " y: ") "appendint" y)))
  (self.logUtil:putF message self "moveMouse")
  (values))
(fn InputRobot.mouseMoveToTarget_j1 [self rectangle]
  (self:mouseMoveToTarget rectangle 0 0)
  (values))
(fn InputRobot.mouseMoveToTarget [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:mouseMoveToTarget_j3 ...))
    (do
      (if (= count 1)
        (do
          (self:mouseMoveToTarget_j1 ...))
        (do
          (error (.. "No method mouseMoveToTarget takes " (.. count " arguments")))
          (values))))))
(set InputRobot.mouseMoveToTarget__jdispatcher InputRobot.mouseMoveToTarget)
(fn InputRobot.createScreenCapture [self screenRect]
  (self.robot_pInputRobot:createScreenCapture screenRect))
(fn InputRobot.delay [self ms]
  (self.robot_pInputRobot:delay ms)
  (values))
(fn InputRobot.getAutoDelay [self]
  (self.robot_pInputRobot:getAutoDelay))
(fn InputRobot.getPixelColor [self x y]
  (self.robot_pInputRobot:getPixelColor x y))
(fn InputRobot.isAutoWaitForIdle [self]
  (self.robot_pInputRobot:isAutoWaitForIdle))
(fn InputRobot.keyPress [self keycode]
  (self.robot_pInputRobot:keyPress keycode)
  (values))
(fn InputRobot.keyRelease [self keycode]
  (self.robot_pInputRobot:keyRelease keycode)
  (values))
(fn InputRobot.mouseMove_j2_2 [self x y]
  (self.robot_pInputRobot:mouseMove x y)
  (values))
(fn InputRobot.mouseMove [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:mouseMove_j1 ...))
    (do
      (if (= count 2)
        (do
          (self:mouseMove_j2 ...))
        (do
          (error (.. "No method mouseMove takes " (.. count " arguments")))
          (values))))))
(set InputRobot.mouseMove__jdispatcher InputRobot.mouseMove)
(fn InputRobot.mouseMove_j2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (= (math.type java_a1) "integer")) (= (math.type java_a2) "integer"))
    (do
      (InputRobot.mouseMove_j2_1 self ...))
    (do
      (InputRobot.mouseMove_j2_2 self ...))))
(fn InputRobot.mousePress [self buttons]
  (self.robot_pInputRobot:mousePress buttons)
  (values))
(fn InputRobot.mouseRelease [self buttons]
  (self.robot_pInputRobot:mouseRelease buttons)
  (values))
(fn InputRobot.mouseWheel [self wheelAmt]
  (self.robot_pInputRobot:mouseWheel wheelAmt)
  (values))
(fn InputRobot.setAutoDelay [self ms]
  (self.robot_pInputRobot:setAutoDelay ms)
  (values))
(fn InputRobot.setAutoWaitForIdle [self isOn]
  (self.robot_pInputRobot:setAutoWaitForIdle isOn)
  (values))
(fn InputRobot.toString [self]
  ((. (require "allbinary_java") "to_string") self.robot_pInputRobot))
(do
  (set InputRobot.__tostring (fn [self]
      (self:toString))))
(fn InputRobot.waitForIdle [self]
  (self.robot_pInputRobot:waitForIdle)
  (values))
(fn InputRobot.on [self] nil)
(fn InputRobot.off [self] nil)
(set InputRobot.NAME "Java Robot")
InputRobot

