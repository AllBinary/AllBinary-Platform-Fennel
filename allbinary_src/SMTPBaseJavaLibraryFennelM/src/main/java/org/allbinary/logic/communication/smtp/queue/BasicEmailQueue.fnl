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
;; package org.allbinary.logic.communication.smtp.queue
(var BasicEmailQueue {})
(tset package.loaded "org.allbinary.logic.communication.smtp.queue.BasicEmailQueue" BasicEmailQueue)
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
(var Transport (java_lazy "javax.mail.Transport"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var EmailInterface (java_lazy "org.allbinary.logic.communication.smtp.EmailInterface"))
(var BasicQueue (require "org.allbinary.logic.util.queue.BasicQueue"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var EmailQueueInterface (require "org.allbinary.logic.communication.smtp.queue.EmailQueueInterface"))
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
(set BasicEmailQueue.__index BasicEmailQueue)
(set BasicEmailQueue.className "BasicEmailQueue")
(set BasicEmailQueue.javaClassName "org.allbinary.logic.communication.smtp.queue.BasicEmailQueue")
(setmetatable BasicEmailQueue {"__index" BasicQueue})
(set BasicEmailQueue.java_implements " EmailQueueInterface ")
(do
  (set BasicEmailQueue.java_interfaces (fn []
      [EmailQueueInterface])))
(fn BasicEmailQueue._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn BasicEmailQueue._jinit [self]
  (java_super_init BasicQueue self)
  (BasicEmailQueue._init_fields self)
  self)
(fn BasicEmailQueue.new [...]
  (var self (setmetatable {} BasicEmailQueue))
  (BasicEmailQueue._jinit self ...)
  self)
(fn BasicEmailQueue.getInstance []
  (if (rawequal BasicEmailQueue.basicEmailQueue nil)
    (do
      (set BasicEmailQueue.basicEmailQueue (BasicEmailQueue.new))))
  BasicEmailQueue.basicEmailQueue)
(fn BasicEmailQueue.offer [self emailInterface]
  (self:offer emailInterface)
  (self:post emailInterface)
  true)
(do
  (java_overload BasicEmailQueue "offer" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "EmailInterface"))))))
(fn BasicEmailQueue.remove_j1 [self emailInterface]
  (self:remove emailInterface)
  (values))
(fn BasicEmailQueue.remove_j0 [self]
  nil)
(fn BasicEmailQueue.remove [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (self:remove_j1 ...))
    (do
      (if (= count 0)
        (do
          (self:remove_j0 ...))
        (do
          (var parent (. (getmetatable BasicEmailQueue) "__index"))
          (if parent.remove
            (do
              (parent.remove self ...))
            (do
              (error (.. "No method remove takes " (.. count " arguments")))
              (values))))))))
(set BasicEmailQueue.remove__jdispatcher BasicEmailQueue.remove)
(fn BasicEmailQueue.post [self emailInterface]
  (if (self:send emailInterface)
    (do
      (self:remove emailInterface)
      (self:processAllUnsent))))
(do
  (java_overload BasicEmailQueue "post" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "EmailInterface"))))))
(fn BasicEmailQueue.processAllUnsent [self]
  (var size (self.queueVector:size))
  (for [index 0 (- size 1)]
    (var emailInterface (self.queueVector:get index))
    (if (self:send emailInterface)
      (do
        (self:remove emailInterface)
        (self:processAllUnsent)))))
(java_overload BasicEmailQueue "processAllUnsent" 0)
(fn BasicEmailQueue.send [self emailInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Sending: ") ((. (require "allbinary_java") "to_string") (emailInterface:log))) self "send")))
      (Transport.send (emailInterface:getMimeMessage))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
        (do
          (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Email Send Debug: ") ((. (require "allbinary_java") "to_string") (emailInterface:getDebugInfo))) self "send")))
      (do
        (values "__jreturn" true)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "EMAILLOGGING"))
        (do
          (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") "Failed Email Send Debug: ") ((. (require "allbinary_java") "to_string") (emailInterface:getDebugInfo))) self "send" e)))
      false)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(do
  (java_overload BasicEmailQueue "send" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "EmailInterface"))))))
(set BasicEmailQueue.instance_f (BasicEmailQueue.new))
(set BasicEmailQueue.basicEmailQueue nil)
BasicEmailQueue

