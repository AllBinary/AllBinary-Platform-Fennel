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
;; package org.allbinary.input.automation.module.actions.script.condition.processors.output
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageActionScriptOutputJPanel {})
(tset package.loaded "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel" ImageActionScriptOutputJPanel)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var DefaultListModel (java_lazy "javax.swing.DefaultListModel"))
(var InputImageType (java_lazy "org.allbinary.input.media.image.InputImageType"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Dimension (java_lazy "java.awt.Dimension"))
(var Insets (java_lazy "java.awt.Insets"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var AbstractListModel (java_lazy "javax.swing.AbstractListModel"))
(var BorderFactory (java_lazy "javax.swing.BorderFactory"))
(var GroupLayout (java_lazy "javax.swing.GroupLayout"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JCheckBox (java_lazy "javax.swing.JCheckBox"))
(var JDialog (java_lazy "javax.swing.JDialog"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JList (java_lazy "javax.swing.JList"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JScrollPane (java_lazy "javax.swing.JScrollPane"))
(var LayoutStyle (java_lazy "javax.swing.LayoutStyle"))
(var ImageActionScriptOutputInterface (java_lazy "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputInterface"))
(var ImageTypes (java_lazy "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageTypes"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
        (var jf_ret_19 false)
        (var jf_val_19 nil)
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
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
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
(set ImageActionScriptOutputJPanel.__index ImageActionScriptOutputJPanel)
(set ImageActionScriptOutputJPanel.className "ImageActionScriptOutputJPanel")
(set ImageActionScriptOutputJPanel.javaClassName "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel")
(setmetatable ImageActionScriptOutputJPanel {"__index" JPanel})
(fn ImageActionScriptOutputJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel nil)
    (do
      (set self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel nil)))
  (if (= self.capturedImageActionJButton_pImageActionScriptOutputJPanel nil)
    (do
      (set self.capturedImageActionJButton_pImageActionScriptOutputJPanel nil)))
  (if (= self.capturedImageActionJDialog_pImageActionScriptOutputJPanel nil)
    (do
      (set self.capturedImageActionJDialog_pImageActionScriptOutputJPanel nil)))
  (if (= self.displayJCheckBox_pImageActionScriptOutputJPanel nil)
    (do
      (set self.displayJCheckBox_pImageActionScriptOutputJPanel nil)))
  (if (= self.itemTypesJList_pImageActionScriptOutputJPanel nil)
    (do
      (set self.itemTypesJList_pImageActionScriptOutputJPanel nil)))
  (if (= self.jLabel1_pImageActionScriptOutputJPanel nil)
    (do
      (set self.jLabel1_pImageActionScriptOutputJPanel nil)))
  (if (= self.jScrollPane1_pImageActionScriptOutputJPanel nil)
    (do
      (set self.jScrollPane1_pImageActionScriptOutputJPanel nil)))
  (if (= self.okJButton_pImageActionScriptOutputJPanel nil)
    (do
      (set self.okJButton_pImageActionScriptOutputJPanel nil)))
  (if (= self.saveJCheckBox_pImageActionScriptOutputJPanel nil)
    (do
      (set self.saveJCheckBox_pImageActionScriptOutputJPanel nil)))
  (if (= self.titleJLabel_pImageActionScriptOutputJPanel nil)
    (do
      (set self.titleJLabel_pImageActionScriptOutputJPanel nil))))
(fn ImageActionScriptOutputJPanel._jinit [self capturedImageActionScriptOutputInterface]
  (java_super_init JPanel self)
  (ImageActionScriptOutputJPanel._init_fields self)
  (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
  (self:initComponents)
  (set self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel capturedImageActionScriptOutputInterface)
  (: self "set")
  self)
(fn ImageActionScriptOutputJPanel.new [...]
  (var self (setmetatable {} ImageActionScriptOutputJPanel))
  (ImageActionScriptOutputJPanel._jinit self ...)
  self)
(tset ImageActionScriptOutputJPanel "set" (fn [self]
  (self:setImageTypeJlistModel)
  (var imageTypes (self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel:getImageTypes))
  (var vector (imageTypes:getVector))
  (var selectedArray (java_typed_array "I" (java_new_array 0 (vector:size))))
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (var index index)
    (var imageType (vector:get index))
    (do
      (var (java_a java_i) (values selectedArray ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
      (tset java_a (+ java_i 1) (imageType:getIndex))))
  (self.itemTypesJList_pImageActionScriptOutputJPanel:setSelectedIndices selectedArray)
  (if (self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel:isSaved)
    (do
      (self.saveJCheckBox_pImageActionScriptOutputJPanel:setSelected true)))
  (if (self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel:isSaved)
    (do
      (self.displayJCheckBox_pImageActionScriptOutputJPanel:setSelected true)))
  (self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel:log)
  (values)))
(java_overload ImageActionScriptOutputJPanel "set" 0 nil "")
(fn ImageActionScriptOutputJPanel.update [self]
  (var anyType (self.itemTypesJList_pImageActionScriptOutputJPanel:getSelectedValues))
  (var imageTypes (ImageTypes.valueOf anyType))
  (self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel:setImageTypes imageTypes)
  (if (self.saveJCheckBox_pImageActionScriptOutputJPanel:isSelected)
    (do
      (self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel:setSaved true))
    (do
      (self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel:setSaved false)))
  (if (self.displayJCheckBox_pImageActionScriptOutputJPanel:isSelected)
    (do
      (self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel:setDisplay true))
    (do
      (self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel:setDisplay false)))
  (self.capturedImageActionScriptOutputInterface_pImageActionScriptOutputJPanel:log)
  (values))
(java_overload ImageActionScriptOutputJPanel "update" 0 nil "")
(fn ImageActionScriptOutputJPanel.setImageTypeJlistModel [self]
  (var defaultListModel (DefaultListModel.new))
  (var vector (InputImageType.getAllAsVector))
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (var imageType (vector:get index))
    (defaultListModel:addElement (imageType:getName)))
  (self.itemTypesJList_pImageActionScriptOutputJPanel:setModel defaultListModel)
  (values))
(java_overload ImageActionScriptOutputJPanel "setImageTypeJlistModel" 0 nil "")
(fn ImageActionScriptOutputJPanel.getCapturedImageActionJDialog [self]
  self.capturedImageActionJDialog_pImageActionScriptOutputJPanel)
(java_overload ImageActionScriptOutputJPanel "getCapturedImageActionJDialog" 0 nil "")
(fn ImageActionScriptOutputJPanel.setCapturedImageActionJDialog [self capturedImageActionJDialog]
  (set self.capturedImageActionJDialog_pImageActionScriptOutputJPanel capturedImageActionJDialog))
(do
  (java_overload ImageActionScriptOutputJPanel "setCapturedImageActionJDialog" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "JDialog")))) "ClassOrInterfaceType:JDialog"))
(fn ImageActionScriptOutputJPanel.initComponents [self]
  (set self.capturedImageActionJDialog_pImageActionScriptOutputJPanel (JDialog.new))
  (set self.titleJLabel_pImageActionScriptOutputJPanel (JLabel.new))
  (set self.okJButton_pImageActionScriptOutputJPanel (JButton.new))
  (set self.saveJCheckBox_pImageActionScriptOutputJPanel (JCheckBox.new))
  (set self.displayJCheckBox_pImageActionScriptOutputJPanel (JCheckBox.new))
  (set self.jScrollPane1_pImageActionScriptOutputJPanel (JScrollPane.new))
  (set self.itemTypesJList_pImageActionScriptOutputJPanel (JList.new))
  (set self.capturedImageActionJButton_pImageActionScriptOutputJPanel (JButton.new))
  (set self.jLabel1_pImageActionScriptOutputJPanel (JLabel.new))
  (self.capturedImageActionJDialog_pImageActionScriptOutputJPanel:setMinimumSize (Dimension.new 250 250))
  (self.titleJLabel_pImageActionScriptOutputJPanel:setText "Image Output Options")
  (self.okJButton_pImageActionScriptOutputJPanel:setText "OK")
  (self.okJButton_pImageActionScriptOutputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.okJButtonActionPerformed self) java_outer_self) "okJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.saveJCheckBox_pImageActionScriptOutputJPanel:setText "Save To File")
  (self.saveJCheckBox_pImageActionScriptOutputJPanel:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.saveJCheckBox_pImageActionScriptOutputJPanel:setMargin (Insets.new 0 0 0 0))
  (self.displayJCheckBox_pImageActionScriptOutputJPanel:setText "Display")
  (self.displayJCheckBox_pImageActionScriptOutputJPanel:setBorder (BorderFactory.createEmptyBorder 0 0 0 0))
  (self.displayJCheckBox_pImageActionScriptOutputJPanel:setMargin (Insets.new 0 0 0 0))
  (self.displayJCheckBox_pImageActionScriptOutputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.displayJCheckBoxActionPerformed self) java_outer_self) "displayJCheckBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.itemTypesJList_pImageActionScriptOutputJPanel:setModel ((fn []
      (var o (or (and AbstractListModel.new (AbstractListModel.new)) (setmetatable {} {"__index" AbstractListModel})))
      (set o.strings ["Item 1" "Item 2" "Item 3" "Item 4" "Item 5"])
      (fn o.getSize [self]
        (or self.strings.n (length self.strings)))
      (java_overload o "getSize" 0 nil "")
      (fn o.getElementAt [self i]
        (. self.strings (+ i 1)))
      (java_overload o "getElementAt" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:")
      o)))
  (self.jScrollPane1_pImageActionScriptOutputJPanel:setViewportView self.itemTypesJList_pImageActionScriptOutputJPanel)
  (var capturedImageActionJDialogLayout (GroupLayout.new (self.capturedImageActionJDialog_pImageActionScriptOutputJPanel:getContentPane)))
  (: (self.capturedImageActionJDialog_pImageActionScriptOutputJPanel:getContentPane) "setLayout" capturedImageActionJDialogLayout)
  (capturedImageActionJDialogLayout:setHorizontalGroup (: (capturedImageActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (capturedImageActionJDialogLayout:createSequentialGroup) "addGroup" (: (: (: (capturedImageActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (capturedImageActionJDialogLayout:createSequentialGroup) "addGap" 61 61 61) "addComponent" self.titleJLabel_pImageActionScriptOutputJPanel)) "addGroup" (: (: (capturedImageActionJDialogLayout:createSequentialGroup) "addContainerGap") "addGroup" (: (: (capturedImageActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (capturedImageActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addComponent" self.displayJCheckBox_pImageActionScriptOutputJPanel) "addComponent" self.saveJCheckBox_pImageActionScriptOutputJPanel GroupLayout.Alignment.TRAILING)) "addGroup" (: (: (capturedImageActionJDialogLayout:createSequentialGroup) "addGap" 84 84 84) "addComponent" self.okJButton_pImageActionScriptOutputJPanel)))) "addGroup" (: (: (capturedImageActionJDialogLayout:createSequentialGroup) "addContainerGap") "addComponent" self.jScrollPane1_pImageActionScriptOutputJPanel GroupLayout.DEFAULT_SIZE 216 (. (require "java.lang.Short") "MAX_VALUE")))) "addContainerGap")))
  (capturedImageActionJDialogLayout:setVerticalGroup (: (capturedImageActionJDialogLayout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (: (: (: (: (: (: (: (capturedImageActionJDialogLayout:createSequentialGroup) "addComponent" self.titleJLabel_pImageActionScriptOutputJPanel) "addGap" 5 5 5) "addComponent" self.jScrollPane1_pImageActionScriptOutputJPanel GroupLayout.DEFAULT_SIZE 105 (. (require "java.lang.Short") "MAX_VALUE")) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.saveJCheckBox_pImageActionScriptOutputJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED) "addComponent" self.displayJCheckBox_pImageActionScriptOutputJPanel) "addGap" 9 9 9) "addComponent" self.okJButton_pImageActionScriptOutputJPanel) "addContainerGap")))
  (self:setMinimumSize (Dimension.new 100 0))
  (self.capturedImageActionJButton_pImageActionScriptOutputJPanel:setText "Edit")
  (self.capturedImageActionJButton_pImageActionScriptOutputJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.capturedImageActionJButtonActionPerformed self) java_outer_self) "capturedImageActionJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel1_pImageActionScriptOutputJPanel:setText "Capture Image:")
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (: (layout:createSequentialGroup) "addComponent" self.jLabel1_pImageActionScriptOutputJPanel) "addPreferredGap" LayoutStyle.ComponentPlacement.RELATED GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addComponent" self.capturedImageActionJButton_pImageActionScriptOutputJPanel)))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.Alignment.LEADING) "addGroup" (: (: (layout:createParallelGroup GroupLayout.Alignment.BASELINE) "addComponent" self.jLabel1_pImageActionScriptOutputJPanel) "addComponent" self.capturedImageActionJButton_pImageActionScriptOutputJPanel)))
  (values))
(java_overload ImageActionScriptOutputJPanel "initComponents" 0 nil "")
(fn ImageActionScriptOutputJPanel.displayJCheckBoxActionPerformed [self evt] nil)
(do
  (java_overload ImageActionScriptOutputJPanel "displayJCheckBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageActionScriptOutputJPanel.okJButtonActionPerformed [self evt]
  (self:update)
  (: (self:getCapturedImageActionJDialog) "setVisible" false)
  (values))
(do
  (java_overload ImageActionScriptOutputJPanel "okJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn ImageActionScriptOutputJPanel.capturedImageActionJButtonActionPerformed [self evt]
  (: (self:getCapturedImageActionJDialog) "setVisible" true)
  (values))
(do
  (java_overload ImageActionScriptOutputJPanel "capturedImageActionJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
ImageActionScriptOutputJPanel

