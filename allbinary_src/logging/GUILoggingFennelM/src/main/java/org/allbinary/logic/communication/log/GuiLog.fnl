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
;; package org.allbinary.logic.communication.log
(var GuiLog {})
(tset package.loaded "org.allbinary.logic.communication.log.GuiLog" GuiLog)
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
(var GridLayout (java_lazy "java.awt.GridLayout"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JScrollPane (java_lazy "javax.swing.JScrollPane"))
(var JTextArea (java_lazy "javax.swing.JTextArea"))
(var LogFormatUtil (java_lazy "org.allbinary.logic.communication.log.LogFormatUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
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
(set GuiLog.__index GuiLog)
(set GuiLog.className "GuiLog")
(set GuiLog.javaClassName "org.allbinary.logic.communication.log.GuiLog")
(fn GuiLog._init_fields [self]
  (set self.logFormatUtil (LogFormatUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance)))
(fn GuiLog.getInstance []
  GuiLog.instance_f)
(fn GuiLog._jinit [self]
  (GuiLog._init_fields self)
  self)
(fn GuiLog.new [...]
  (var self (setmetatable {} GuiLog))
  (GuiLog._jinit self ...)
  self)
(fn GuiLog.showDialog [self msg]
  (var error (JDialog.new))
  (var size (* (length msg) 9))
  (var x size)
  (if (> x 550)
    (do
      (set x 550)))
  (: (error:getContentPane) "setLayout" (GridLayout.new 1 1))
  (if (> size 255)
    (do
      (var y 550)
      (error:setSize x y)
      (: (error:getContentPane) "add" (JScrollPane.new (JTextArea.new msg)))) (> size 0)
    (do
      (var y 50)
      (error:setSize x y)
      (: (error:getContentPane) "add" (JScrollPane.new (JLabel.new msg)))))
  (error:show)
  (values))
(fn GuiLog.put_j3_1 [self specialMessage anyType functionName]
  (self:put specialMessage anyType functionName nil))
(fn GuiLog.put_j4_1 [self specialMessage anyType functionName exception]
  (var (try_ok try_error try_value) (pcall (fn []
      (var data (self.logFormatUtil:get specialMessage (or (. (getmetatable anyType) "javaClassName") (. (getmetatable anyType) "className")) functionName exception))
      (self:showDialog data)
      (print data)
      (do
        (values "__jreturn" data)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putOE self.commonStrings.EXCEPTION self "put" e)
      "Logging Error")
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn GuiLog.put_j3_2 [self specialMessage className functionName]
  (self:put specialMessage className functionName nil))
(fn GuiLog.put_j4_2 [self specialMessage className functionName exception]
  (var (try_ok try_error try_value) (pcall (fn []
      (var data (self.logFormatUtil:get specialMessage className functionName exception))
      (self:showDialog data)
      (print data)
      (do
        (values "__jreturn" data)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (PreLogUtil.putOE self.commonStrings.EXCEPTION self "put" e)
      "Logging Error")
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn GuiLog.put [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (self:put_j3 ...))
    (do
      (if (= count 4)
        (do
          (self:put_j4 ...))
        (do
          (error (.. "No method put takes " (.. count " arguments")))
          (values))))))
(set GuiLog.put__jdispatcher GuiLog.put)
(fn GuiLog.put_j3 [self ...]
  (var (java_a1 java_a2 java_a3) ...)
  (if (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (= (type java_a3) "string")))
    (do
      (GuiLog.put_j3_2 self ...))
    (do
      (GuiLog.put_j3_1 self ...))))
(fn GuiLog.put_j4 [self ...]
  (var (java_a1 java_a2 java_a3 java_a4) ...)
  (if (and (and (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (or (= java_a3 nil) (= (type java_a3) "string"))) (or (= java_a4 nil) (java_is java_a4 "Exception")))
    (do
      (GuiLog.put_j4_2 self ...))
    (do
      (GuiLog.put_j4_1 self ...))))
(set GuiLog.instance_f (GuiLog.new))
GuiLog

