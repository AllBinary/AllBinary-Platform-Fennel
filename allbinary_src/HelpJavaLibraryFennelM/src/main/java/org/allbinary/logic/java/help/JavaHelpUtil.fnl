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
;; package org.allbinary.logic.java.help
(var JavaHelpUtil {})
(tset package.loaded "org.allbinary.logic.java.help.JavaHelpUtil" JavaHelpUtil)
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
(var Dimension (java_lazy "java.awt.Dimension"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var File (java_lazy "java.io.File"))
(var URI (java_lazy "java.net.URI"))
(var URL (java_lazy "java.net.URL"))
(var CSH (java_lazy "javax.help.CSH"))
(var HelpBroker (java_lazy "javax.help.HelpBroker"))
(var HelpSet (java_lazy "javax.help.HelpSet"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set JavaHelpUtil.__index JavaHelpUtil)
(set JavaHelpUtil.className "JavaHelpUtil")
(set JavaHelpUtil.javaClassName "org.allbinary.logic.java.help.JavaHelpUtil")
(fn JavaHelpUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.point (Point.new 0 0))
  (set self.dimension (Dimension.new 640 480))
  (set self.contextSensitiveHelpActionEvent (ActionEvent.new (JLabel.new) ActionEvent.ACTION_FIRST nil))
  (set self.commonStrings (CommonStrings.getInstance)))
(fn JavaHelpUtil.getInstance []
  JavaHelpUtil.instance_f)
(fn JavaHelpUtil._jinit [self]
  (JavaHelpUtil._init_fields self)
  self)
(fn JavaHelpUtil.new [...]
  (var self (setmetatable {} JavaHelpUtil))
  (JavaHelpUtil._jinit self ...)
  self)
(fn JavaHelpUtil.getHelpSet_j1_1 [self filePath]
  (var (try_ok try_error try_value) (pcall (fn []
      (var helpSetURI (: (File.new filePath) "toURI"))
      (var helpSetURL (helpSetURI:toURL))
      (do
        (values "__jreturn" (self:getHelpSet helpSetURL))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION (JavaHelpUtil.getInstance) "set" e)
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn JavaHelpUtil.getHelpSet_j1_2 [self url]
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (HelpSet.new nil url))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION (JavaHelpUtil.getInstance) "set" e)
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn JavaHelpUtil.getHelpSet [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:getHelpSet_j1 ...))
    (do
      (error (.. "No method getHelpSet takes " (.. count " arguments")))
      (values))))
(set JavaHelpUtil.getHelpSet__jdispatcher JavaHelpUtil.getHelpSet)
(fn JavaHelpUtil.getHelpSet_j1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (= (type java_a1) "string")))
    (do
      (JavaHelpUtil.getHelpSet_j1_1 self ...))
    (do
      (JavaHelpUtil.getHelpSet_j1_2 self ...))))
(fn JavaHelpUtil.show [self helpSet]
  (var (try_ok try_error try_value) (pcall (fn []
      (var helpBroker (helpSet:createHelpBroker))
      (helpBroker:setLocation self.point)
      (helpBroker:setSize self.dimension)
      (: (CSH.DisplayHelpFromSource.new helpBroker) "actionPerformed" self.contextSensitiveHelpActionEvent)
      (self.logUtil:putF "CSH Action" (JavaHelpUtil.getInstance) "show")
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION (JavaHelpUtil.getInstance) "show" e))))
(fn JavaHelpUtil.main [args]
  (var (try_ok try_error try_value) (pcall (fn []
      (var javaHelpUtil (JavaHelpUtil.getInstance))
      (javaHelpUtil:show (javaHelpUtil:getHelpSet "G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"))
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e))))))))
(set JavaHelpUtil.instance_f (JavaHelpUtil.new))
JavaHelpUtil

