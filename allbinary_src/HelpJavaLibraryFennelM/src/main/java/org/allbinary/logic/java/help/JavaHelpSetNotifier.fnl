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
(var JavaHelpSetNotifier {})
(tset package.loaded "org.allbinary.logic.java.help.JavaHelpSetNotifier" JavaHelpSetNotifier)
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
(var URL (java_lazy "java.net.URL"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HelpSet (java_lazy "javax.help.HelpSet"))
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
(set JavaHelpSetNotifier.__index JavaHelpSetNotifier)
(set JavaHelpSetNotifier.className "JavaHelpSetNotifier")
(set JavaHelpSetNotifier.javaClassName "org.allbinary.logic.java.help.JavaHelpSetNotifier")
(fn JavaHelpSetNotifier._jinit [self]
  self)
(fn JavaHelpSetNotifier.new [...]
  (var self (setmetatable {} JavaHelpSetNotifier))
  (JavaHelpSetNotifier._jinit self ...)
  self)
(fn JavaHelpSetNotifier.get []
  JavaHelpSetNotifier.vector)
(fn JavaHelpSetNotifier.isNotified [helpSet]
  (var isNotified false)
  (var url (helpSet:getHelpSetURL))
  (var size (JavaHelpSetNotifier.vector:size))
  (var urlArray (JavaHelpSetNotifier.vector:toArray))
  (for [i 0 (- size 1)]
    (var nextURL (. urlArray (+ i 1)))
    (if (rawequal (or (or (and (< (tostring url) (tostring nextURL)) (- 1)) (and (> (tostring url) (tostring nextURL)) 1)) 0) 0)
      (do
        (set isNotified true))))
  (JavaHelpSetNotifier.vector:add url)
  isNotified)
(set JavaHelpSetNotifier.vector (BasicArrayListD.new))
JavaHelpSetNotifier

