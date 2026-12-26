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
;; package org.allbinary.graphics.j2me.dialog
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var RotateJDialog {})
(tset package.loaded "org.allbinary.graphics.j2me.dialog.RotateJDialog" RotateJDialog)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var HashMapJDialogListenerInterface (java_lazy "org.allbinary.gui.dialog.HashMapJDialogListenerInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var EventQueue (java_lazy "java.awt.EventQueue"))
(var Frame (java_lazy "java.awt.Frame"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var WindowAdapter (java_lazy "java.awt.event.WindowAdapter"))
(var WindowEvent (java_lazy "java.awt.event.WindowEvent"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var JFrame (java_lazy "javax.swing.JFrame"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JTextField (java_lazy "javax.swing.JTextField"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(var WindowConstants (java_lazy "javax.swing.WindowConstants"))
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
(set RotateJDialog.__index RotateJDialog)
(set RotateJDialog.className "RotateJDialog")
(set RotateJDialog.javaClassName "org.allbinary.graphics.j2me.dialog.RotateJDialog")
(setmetatable RotateJDialog {"__index" JDialog})
(fn RotateJDialog._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.hashMap_pRotateJDialog (: (StdUtil.getInstance) "createHashMap"))
  (if (= self.angleIncrementJTextField_pRotateJDialog nil)
    (do
      (set self.angleIncrementJTextField_pRotateJDialog nil)))
  (if (= self.jButton1_pRotateJDialog nil)
    (do
      (set self.jButton1_pRotateJDialog nil)))
  (if (= self.jLabel1_pRotateJDialog nil)
    (do
      (set self.jLabel1_pRotateJDialog nil)))
  (if (= self.jLabel2_pRotateJDialog nil)
    (do
      (set self.jLabel2_pRotateJDialog nil)))
  (if (= self.jPanel1_pRotateJDialog nil)
    (do
      (set self.jPanel1_pRotateJDialog nil)))
  (if (= self.totalRotationJTextField_pRotateJDialog nil)
    (do
      (set self.totalRotationJTextField_pRotateJDialog nil))))
(fn RotateJDialog._jinit [self parent modal]
  (java_super_init JDialog self parent modal)
  (RotateJDialog._init_fields self)
  (self:initComponents)
  self)
(fn RotateJDialog.new [...]
  (var self (setmetatable {} RotateJDialog))
  (RotateJDialog._jinit self ...)
  self)
(fn RotateJDialog.initComponents [self]
  (set self.angleIncrementJTextField_pRotateJDialog (JTextField.new))
  (set self.jLabel1_pRotateJDialog (JLabel.new))
  (set self.totalRotationJTextField_pRotateJDialog (JTextField.new))
  (set self.jLabel2_pRotateJDialog (JLabel.new))
  (set self.jPanel1_pRotateJDialog (JPanel.new))
  (set self.jButton1_pRotateJDialog (JButton.new))
  (self:setDefaultCloseOperation WindowConstants.DISPOSE_ON_CLOSE)
  (self.angleIncrementJTextField_pRotateJDialog:setText "36")
  (self.jLabel1_pRotateJDialog:setText "Angle Increment:")
  (self.totalRotationJTextField_pRotateJDialog:setText "360")
  (self.jLabel2_pRotateJDialog:setText "Total Angular Rotation:")
  (self.jButton1_pRotateJDialog:setText "OK")
  (self.jButton1_pRotateJDialog:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.jButton1ActionPerformed self) java_outer_self) "jButton1ActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (var jPanel1Layout (GroupLayout.new self.jPanel1_pRotateJDialog))
  (self.jPanel1_pRotateJDialog:setLayout jPanel1Layout)
  (jPanel1Layout:setHorizontalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (jPanel1Layout:createSequentialGroup) "addGap" 62 62 62) "addComponent" self.jButton1_pRotateJDialog) "addContainerGap" 62 (. (require "java.lang.Short") "MAX_VALUE"))))
  (jPanel1Layout:setVerticalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.jButton1_pRotateJDialog))
  (var layout (GroupLayout.new (self:getContentPane)))
  (: (self:getContentPane) "setLayout" layout)
  (layout:setHorizontalGroup (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (layout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.TRAILING) "addComponent" self.jLabel1_pRotateJDialog) "addComponent" self.jLabel2_pRotateJDialog)) "addPreferredGap" LayoutStyle.ComponentPlacement.UNRELATED) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.totalRotationJTextField_pRotateJDialog GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 31 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.angleIncrementJTextField_pRotateJDialog GroupLayout.Alignment.TRAILING GroupLayout.PREFERRED_SIZE 31 GroupLayout.PREFERRED_SIZE)) "addContainerGap")) "addComponent" self.jPanel1_pRotateJDialog GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (layout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.angleIncrementJTextField_pRotateJDialog GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel1_pRotateJDialog)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.totalRotationJTextField_pRotateJDialog GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addComponent" self.jLabel2_pRotateJDialog)) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED 16 (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.jPanel1_pRotateJDialog GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addContainerGap")))
  (self:pack)
  (values))
(java_overload RotateJDialog "initComponents" 0 nil "")
(fn RotateJDialog.jButton1ActionPerformed [self evt]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.hashMap_pRotateJDialog:put ((. (require "java.lang.Integer") "valueOf") 0) ((. (require "java.lang.Integer") "valueOf") (self.angleIncrementJTextField_pRotateJDialog:getText)))
      (self.hashMap_pRotateJDialog:put ((. (require "java.lang.Integer") "valueOf") 1) ((. (require "java.lang.Integer") "valueOf") (self.totalRotationJTextField_pRotateJDialog:getText)))
      (: (pick-values 1 (self:getParent)) "onHashMap" self.hashMap_pRotateJDialog)
      (self:setVisible false)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:putF commonStrings.EXCEPTION self "jButton1ActionPerformed")))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload RotateJDialog "jButton1ActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn RotateJDialog.main [args]
  (EventQueue.invokeLater ((fn []
      (var o (or (and ARunnable.new (ARunnable.new)) (setmetatable {} {"__index" ARunnable})))
      (fn o.run [self]
        (var dialog (RotateJDialog.new (JFrame.new) true))
        (dialog:addWindowListener ((fn []
      (var o (or (and WindowAdapter.new (WindowAdapter.new)) (setmetatable {} {"__index" WindowAdapter})))
      (fn o.windowClosing [self e]
        (os.exit 0)
        (values))
      (java_overload o "windowClosing" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "WindowEvent")))) "ClassOrInterfaceType:WindowEvent")
      o)))
        (dialog:setVisible true)
        (values))
      (java_overload o "run" 0 nil "")
      o)))
  (values))
RotateJDialog

