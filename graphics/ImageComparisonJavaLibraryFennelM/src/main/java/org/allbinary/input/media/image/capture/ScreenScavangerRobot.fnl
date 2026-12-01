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
;; package org.allbinary.input.media.image.capture
(var ScreenScavangerRobot {})
(tset package.loaded "org.allbinary.input.media.image.capture.ScreenScavangerRobot" ScreenScavangerRobot)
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
(var Dimension (java_lazy "java.awt.Dimension"))
(var Rectangle (java_lazy "java.awt.Rectangle"))
(var Toolkit (java_lazy "java.awt.Toolkit"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var InputRobotFactory (java_lazy "org.allbinary.input.automation.robot.InputRobotFactory"))
(var InputRobotInterface (java_lazy "org.allbinary.input.automation.robot.InputRobotInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(set ScreenScavangerRobot.__index ScreenScavangerRobot)
(set ScreenScavangerRobot.className "ScreenScavangerRobot")
(set ScreenScavangerRobot.javaClassName "org.allbinary.input.media.image.capture.ScreenScavangerRobot")
(fn ScreenScavangerRobot._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance)))
(fn ScreenScavangerRobot._jinit [self]
  (ScreenScavangerRobot._init_fields self)
  self)
(fn ScreenScavangerRobot.new [...]
  (var self (setmetatable {} ScreenScavangerRobot))
  (ScreenScavangerRobot._jinit self ...)
  self)
(fn ScreenScavangerRobot.getScreenAsBufferedImages [self]
  (self.logUtil:putF self.commonStrings.START self "getScreenAsBufferedImages")
  (var dimScreenSize (: (Toolkit.getDefaultToolkit) "getScreenSize"))
  (var rectScreenSize (Rectangle.new dimScreenSize))
  (var robotHashtable (: (InputRobotFactory.getInstance) "get"))
  (var bufferedImageArray (java_new_array nil 1))
  (var index 0)
  (var inputRobotInterface (robotHashtable:get "Java Robot"))
  (tset bufferedImageArray (+ index 1) (inputRobotInterface:createScreenCapture rectScreenSize))
  (self.logUtil:putF "Finish" self "getScreenAsBufferedImages")
  bufferedImageArray)
ScreenScavangerRobot

