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
(var BasicTextJDialog {})
(tset package.loaded "org.allbinary.gui.dialog.BasicTextJDialog" BasicTextJDialog)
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
(var ARunnable (java_lazy "org.allbinary.thread.ARunnable"))
(var EventQueue (java_lazy "java.awt.EventQueue"))
(var Frame (java_lazy "java.awt.Frame"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var JFrame (java_lazy "javax.swing.JFrame"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var WindowConstants (java_lazy "javax.swing.WindowConstants"))
(var CloseJDialogListenerInterface (java_lazy "org.allbinary.gui.dialog.CloseJDialogListenerInterface"))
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
(set BasicTextJDialog.__index BasicTextJDialog)
(set BasicTextJDialog.className "BasicTextJDialog")
(set BasicTextJDialog.javaClassName "org.allbinary.gui.dialog.BasicTextJDialog")
(setmetatable BasicTextJDialog {"__index" JDialog})
(fn BasicTextJDialog._init_fields [self]
  (if (= self.closeListenerInterface nil)
    (do
      (set self.closeListenerInterface nil)))
  (if (= self.jButton1 nil)
    (do
      (set self.jButton1 nil)))
  (if (= self.textJLabel nil)
    (do
      (set self.textJLabel nil))))
(fn BasicTextJDialog._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (BasicTextJDialog._new3 self ...)) (= count 1)
    (do
      (BasicTextJDialog._new1 self ...))
    (do
      (error (.. "No constructor of BasicTextJDialog takes " (.. count " arguments")))
      (values))))
(fn BasicTextJDialog.new [...]
  (var self (setmetatable {} BasicTextJDialog))
  (BasicTextJDialog._jinit self ...)
  self)
(fn BasicTextJDialog._new3 [self parent modal text]
  (java_super_init JDialog self parent modal)
  (BasicTextJDialog._init_fields self)
  (self:initComponents)
  (self:setText text)
  self)
(fn BasicTextJDialog.setText [self text]
  (self.textJLabel:setText text)
  (values))
(do
  (java_overload BasicTextJDialog "setText" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn BasicTextJDialog.addCloseListener [self closeListenerInterface]
  (set self.closeListenerInterface closeListenerInterface))
(do
  (java_overload BasicTextJDialog "addCloseListener" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CloseJDialogListenerInterface"))))))
(fn BasicTextJDialog._new1 [self text]
  (java_super_init JDialog self)
  (BasicTextJDialog._init_fields self)
  (self:initComponents)
  (self.textJLabel:setText text)
  self)
(fn BasicTextJDialog.initComponents [self]
  (set self.jButton1 (JButton.new))
  (set self.textJLabel (JLabel.new))
  (self:setDefaultCloseOperation WindowConstants.DISPOSE_ON_CLOSE)
  (self.jButton1:setText "OK")
  (self.jButton1:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jButton1ActionPerformed self) java_outer_self) "jButton1ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))))
      o)))
  (self.textJLabel:setText "No Text Set")
  (var layout (GroupLayout.new (self:getContentPane)))
  (: (self:getContentPane) "setLayout" layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createSequentialGroup) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createSequentialGroup) "addGap" 80 80 80) "addComponent" self.jButton1)) "addGroup" (: (: (layout:createSequentialGroup) "addContainerGap") "addComponent" self.textJLabel GroupLayout.DEFAULT_SIZE 184 (. (require "java.lang.Short") "MAX_VALUE")))) "addContainerGap")))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (layout:createSequentialGroup) "addGap" 20 20 20) "addComponent" self.textJLabel GroupLayout.PREFERRED_SIZE 20 GroupLayout.PREFERRED_SIZE) "addGap" 30 30 30) "addComponent" self.jButton1)))
  (self:pack)
  (values))
(java_overload BasicTextJDialog "initComponents" 0)
(fn BasicTextJDialog.jButton1ActionPerformed [self evt]
  (self:setVisible false)
  (if (not (rawequal self.closeListenerInterface nil))
    (do
      (self.closeListenerInterface:onClose))))
(do
  (java_overload BasicTextJDialog "jButton1ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent"))))))
(fn BasicTextJDialog.main [args]
  (EventQueue.invokeLater ((fn []
      (var o (or (and ARunnable.new (ARunnable.new)) (setmetatable {} {"__index" ARunnable})))
      (fn o.run [self]
        (: (BasicTextJDialog.new (JFrame.new) true "Test") "setVisible" true)
        (values))
      (java_overload o "run" 0)
      o)))
  (values))
BasicTextJDialog

