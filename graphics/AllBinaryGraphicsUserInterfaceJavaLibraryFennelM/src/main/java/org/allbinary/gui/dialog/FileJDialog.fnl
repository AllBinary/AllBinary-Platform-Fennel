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
;; package org.allbinary.gui.dialog
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var FileJDialog {})
(tset package.loaded "org.allbinary.gui.dialog.FileJDialog" FileJDialog)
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
(var ARunnable (java_lazy "org.allbinary.thread.ARunnable"))
(var File (java_lazy "java.io.File"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var EventQueue (java_lazy "java.awt.EventQueue"))
(var Frame (java_lazy "java.awt.Frame"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var JFileChooser (java_lazy "javax.swing.JFileChooser"))
(var JFrame (java_lazy "javax.swing.JFrame"))
(var WindowConstants (java_lazy "javax.swing.WindowConstants"))
(var GroupLayout (java_lazy "org.jdesktop.layout.GroupLayout"))
(var FileJDialogListenerInterface (java_lazy "org.allbinary.gui.dialog.FileJDialogListenerInterface"))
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
(set FileJDialog.__index FileJDialog)
(set FileJDialog.className "FileJDialog")
(set FileJDialog.javaClassName "org.allbinary.gui.dialog.FileJDialog")
(setmetatable FileJDialog {"__index" JDialog})
(fn FileJDialog._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.finishedListenerInterface_pFileJDialog nil)
    (do
      (set self.finishedListenerInterface_pFileJDialog nil)))
  (if (= self.jFileChooser1_pFileJDialog nil)
    (do
      (set self.jFileChooser1_pFileJDialog nil))))
(fn FileJDialog._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (FileJDialog._new0 self ...)) (= count 2)
    (do
      (FileJDialog._new2 self ...))
    (do
      (error (.. "No constructor of FileJDialog takes " (.. count " arguments")))
      (values))))
(fn FileJDialog.new [...]
  (var self (setmetatable {} FileJDialog))
  (FileJDialog._jinit self ...)
  self)
(fn FileJDialog._new0 [self]
  (java_super_init JDialog self)
  (FileJDialog._init_fields self)
  (self:initComponents)
  (: (self:getJFileChooser1) "setMultiSelectionEnabled" true)
  self)
(fn FileJDialog._new2 [self parent modal]
  (java_super_init JDialog self parent modal)
  (FileJDialog._init_fields self)
  (self:initComponents)
  (: (self:getJFileChooser1) "setMultiSelectionEnabled" true)
  self)
(fn FileJDialog.addFinishedListener [self finishedListenerInterface]
  (set self.finishedListenerInterface_pFileJDialog finishedListenerInterface))
(do
  (java_overload FileJDialog "addFinishedListener" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "FileJDialogListenerInterface")))) "ClassOrInterfaceType:FileJDialogListenerInterface"))
(fn FileJDialog.initComponents [self]
  (set self.jFileChooser1_pFileJDialog (JFileChooser.new))
  (self:setDefaultCloseOperation WindowConstants.DISPOSE_ON_CLOSE)
  (self.jFileChooser1_pFileJDialog:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jFileChooser1ActionPerformed self) java_outer_self) "jFileChooser1ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (var layout (GroupLayout.new (self:getContentPane)))
  (: (self:getContentPane) "setLayout" layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.LEADING) "add" GroupLayout.TRAILING (: (: (: (layout:createSequentialGroup) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "add" self.jFileChooser1_pFileJDialog GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addContainerGap")))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.LEADING) "add" (: (: (: (layout:createSequentialGroup) "addContainerGap") "add" self.jFileChooser1_pFileJDialog GroupLayout.PREFERRED_SIZE 357 GroupLayout.PREFERRED_SIZE) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (self:pack)
  (values))
(java_overload FileJDialog "initComponents" 0 nil "")
(fn FileJDialog.jFileChooser1ActionPerformed [self evt]
  (self.logUtil:putF (.. "Starting Action Command: " ((. (require "allbinary_java") "to_string") (evt:getActionCommand))) self "ActionPerformed")
  (var files (: (self:getJFileChooser1) "getSelectedFiles"))
  (if (rawequal (evt:getActionCommand) (. (self:getJFileChooser1) "CANCEL_SELECTION"))
    (do
      (self:setVisible false)))
  (if (rawequal (evt:getActionCommand) (. (self:getJFileChooser1) "APPROVE_SELECTION"))
    (do
      (if (and (not (rawequal files nil)) (> (or files.n (length files)) 0))
        (do
          (self.finishedListenerInterface_pFileJDialog:onFiles files))))))
(do
  (java_overload FileJDialog "jFileChooser1ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn FileJDialog.main [args]
  (EventQueue.invokeLater ((fn []
      (var o (or (and ARunnable.new (ARunnable.new)) (setmetatable {} {"__index" ARunnable})))
      (fn o.run [self]
        (: (FileJDialog.new (JFrame.new) true) "setVisible" true)
        (values))
      (java_overload o "run" 0 nil "")
      o)))
  (values))
(fn FileJDialog.getJFileChooser1 [self]
  self.jFileChooser1_pFileJDialog)
(java_overload FileJDialog "getJFileChooser1" 0 nil "")
(fn FileJDialog.setJFileChooser1 [self jFileChooser1]
  (set self.jFileChooser1_pFileJDialog jFileChooser1))
(do
  (java_overload FileJDialog "setJFileChooser1" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JFileChooser")))) "ClassOrInterfaceType:JFileChooser"))
FileJDialog

