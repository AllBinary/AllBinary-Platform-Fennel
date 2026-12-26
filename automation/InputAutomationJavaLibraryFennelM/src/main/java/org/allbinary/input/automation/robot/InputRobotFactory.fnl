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
(var InputRobotFactory {})
(tset package.loaded "org.allbinary.input.automation.robot.InputRobotFactory" InputRobotFactory)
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
(var GraphicsDevice (java_lazy "java.awt.GraphicsDevice"))
(var GraphicsEnvironment (java_lazy "java.awt.GraphicsEnvironment"))
(var Collection (java_lazy "java.util.Collection"))
(var Iterator (java_lazy "java.util.Iterator"))
(var Set (java_lazy "java.util.Set"))
(var HelpSet (java_lazy "javax.help.HelpSet"))
(var HelpSetEvent (java_lazy "javax.help.event.HelpSetEvent"))
(var HelpSetListener (java_lazy "javax.help.event.HelpSetListener"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var JavaHelpSetNotifier (java_lazy "org.allbinary.logic.java.help.JavaHelpSetNotifier"))
(var InterfaceUtil (java_lazy "org.allbinary.logic.java.anyType.InterfaceUtil"))
(var SecuredNativeLibraryInterface (java_lazy "org.allbinary.logic.system.loader.SecuredNativeLibraryInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var InputRobot (java_lazy "org.allbinary.input.automation.robot.InputRobot"))
(var InputRobotInterface (java_lazy "org.allbinary.input.automation.robot.InputRobotInterface"))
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
(set InputRobotFactory.__index InputRobotFactory)
(set InputRobotFactory.className "InputRobotFactory")
(set InputRobotFactory.javaClassName "org.allbinary.input.automation.robot.InputRobotFactory")
(fn InputRobotFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pInputRobotFactory (CommonStrings.getInstance))
  (set self.hashtable_pInputRobotFactory (: (StdUtil.getInstance) "createHashtable"))
  (if (= self.helpSetListenerInterface_pInputRobotFactory nil)
    (do
      (set self.helpSetListenerInterface_pInputRobotFactory nil))))
(fn InputRobotFactory.getInstance []
  InputRobotFactory.inputRobotFactory)
(fn InputRobotFactory._jinit [self]
  (InputRobotFactory._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (var graphenv (GraphicsEnvironment.getLocalGraphicsEnvironment))
      (var screens (graphenv:getScreenDevices))
      (var inputRobotInterface nil)
      (for [i 0 (- (or screens.n (length screens)) 1)]
        (set inputRobotInterface (InputRobot.new (. screens (+ i 1))))
        (self.logUtil:putF (.. "Adding Robot: " ((. (require "allbinary_java") "to_string") (inputRobotInterface:getName))) self "getRobots")
        (: (self:get) "put" (inputRobotInterface:getName) inputRobotInterface))
      (self.logUtil:putF (.. "Number Of Robots: " ((. (require "allbinary_java") "to_string") (self.hashtable_pInputRobotFactory:size))) self "getRobots")
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:putF self.commonStrings_pInputRobotFactory.EXCEPTION self self.commonStrings_pInputRobotFactory.CONSTRUCTOR)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn InputRobotFactory.new [...]
  (var self (setmetatable {} InputRobotFactory))
  (InputRobotFactory._jinit self ...)
  self)
(fn InputRobotFactory.addListener [self helpSetListenerInterface]
  (set self.helpSetListenerInterface_pInputRobotFactory helpSetListenerInterface))
(fn InputRobotFactory.add [self inputRobotInterface]
  (self.logUtil:putF (.. "Adding InputRobotInterface: " ((. (require "allbinary_java") "to_string") (inputRobotInterface:getName))) self "add")
  (: (self:get) "put" (inputRobotInterface:getName) inputRobotInterface)
  (var helpSet (inputRobotInterface:getHelpSet))
  (if (not (rawequal self.helpSetListenerInterface_pInputRobotFactory nil))
    (do
      (if (not (rawequal helpSet nil))
        (do
          (if (not (pick-values 1 (JavaHelpSetNotifier.isNotified helpSet)))
            (do
              (var helpSetEvent (HelpSetEvent.new self helpSet HelpSetEvent.HELPSET_ADDED))
              (self.helpSetListenerInterface_pInputRobotFactory:helpSetAdded helpSetEvent))))
        (do
          (self.logUtil:putF (.. "Null HelpSet For: " ((. (require "allbinary_java") "to_string") (inputRobotInterface:getName))) self "add"))))
    (do
      (self.logUtil:putF "No HelpSet Listener" self "add"))))
(fn InputRobotFactory.loadLibraries [self]
  (var set_jf (: (self:get) "keySet"))
  (self.logUtil:putF "Loading Libraries" self "loadLibraries")
  (var nameArray (set_jf:toArray))
  (var size (or nameArray.n (length nameArray)))
  (for [index 0 (- size 1)]
    (var inputRobotInterface (: (InputRobotFactory.getInstance) "get" (. nameArray (+ index 1))))
    (InputRobotFactory.loadLibrary inputRobotInterface)))
(fn InputRobotFactory.loadLibraries [collection]
  (var logUtil (LogUtil.getInstance))
  (logUtil:putF "Loading Libraries" "InputRobotFactory" "loadLibraries")
  (var iterator (collection:iterator))
  (while (iterator:hasNext)
    (InputRobotFactory.loadLibrary (iterator:next))))
(fn InputRobotFactory.loadLibrary [inputRobotInterface]
  (var logUtil (LogUtil.getInstance))
  (if (InterfaceUtil.isImplemented SecuredNativeLibraryInterface inputRobotInterface)
    (do
      (logUtil:putF (.. "Loading Library: " ((. (require "allbinary_java") "to_string") (inputRobotInterface:getName))) "InputRobotFactory" "loadLibraries")
      (var securedNativeLibraryInterface inputRobotInterface)
      (securedNativeLibraryInterface:load))))
(fn InputRobotFactory.unloadLibraries [self]
  (self.logUtil:putF "Unloading Libraries" self "unloadLibraries")
  (var set_jf (: (self:get) "keySet"))
  (var inputRobotInterface nil)
  (var inputRobotArray (set_jf:toArray))
  (var size (or inputRobotArray.n (length inputRobotArray)))
  (for [index 0 (- size 1)]
    (set inputRobotInterface (self:get (. inputRobotArray (+ index 1))))
    (if (InterfaceUtil.isImplemented SecuredNativeLibraryInterface inputRobotInterface)
      (do
        (self.logUtil:putF (.. "Unloading Library: " ((. (require "allbinary_java") "to_string") (inputRobotInterface:getName))) self "unloadLibraries")
        (var securedNativeLibraryInterface inputRobotInterface)
        (securedNativeLibraryInterface:unload)))))
(fn InputRobotFactory.get_j0 [self]
  self.hashtable_pInputRobotFactory)
(fn InputRobotFactory.get_j1 [self name]
  (self.logUtil:putF (.. "Getting Robot: " ((. (require "allbinary_java") "to_string") name)) self "getRobots")
  (self.hashtable_pInputRobotFactory:get name))
(fn InputRobotFactory.get [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:get_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:get_j1 ...))
        (do
          (error (.. "No method get takes " (.. count " arguments")))
          (values))))))
(set InputRobotFactory.get__jdispatcher InputRobotFactory.get)
(set InputRobotFactory.inputRobotFactory (InputRobotFactory.new))
InputRobotFactory

