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
;; package org.allbinary.image.gui
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var RotationImageJPanel {})
(tset package.loaded "org.allbinary.image.gui.RotationImageJPanel" RotationImageJPanel)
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
(var Graphics (java_lazy "java.awt.Graphics"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var RenderedImage (java_lazy "java.awt.image.RenderedImage"))
(var File (java_lazy "java.io.File"))
(var IOException (java_lazy "java.io.IOException"))
(var ImageIO (java_lazy "javax.imageio.ImageIO"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ImageArrayRotationUtil (java_lazy "org.allbinary.media.image.ImageArrayRotationUtil"))
(var ImageProcessedVisitor (java_lazy "org.allbinary.media.image.ImageProcessedVisitor"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
(var ImageStrings (java_lazy "org.allbinary.media.image.ImageStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var DefaultComboBoxModel (java_lazy "javax.swing.DefaultComboBoxModel"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JCheckBox (java_lazy "javax.swing.JCheckBox"))
(var JComboBox (java_lazy "javax.swing.JComboBox"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var GroupLayout (java_lazy "org.jdesktop.layout.GroupLayout"))
(var LayoutStyle (java_lazy "org.jdesktop.layout.LayoutStyle"))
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
(set RotationImageJPanel.__index RotationImageJPanel)
(set RotationImageJPanel.className "RotationImageJPanel")
(set RotationImageJPanel.javaClassName "org.allbinary.image.gui.RotationImageJPanel")
(setmetatable RotationImageJPanel {"__index" JPanel})
(set RotationImageJPanel.java_implements " ImageProcessedVisitor ")
(do
  (set RotationImageJPanel.java_interfaces (fn []
      [ImageProcessedVisitor])))
(fn RotationImageJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pRotationImageJPanel (CommonStrings.getInstance))
  (set self.imageStrings_pRotationImageJPanel (ImageStrings.getInstance))
  (if (= self.imageProcessorInput_pRotationImageJPanel nil)
    (do
      (set self.imageProcessorInput_pRotationImageJPanel nil)))
  (if (= self.result_pRotationImageJPanel nil)
    (do
      (set self.result_pRotationImageJPanel nil)))
  (if (= self.generateJButton_pRotationImageJPanel nil)
    (do
      (set self.generateJButton_pRotationImageJPanel nil)))
  (if (= self.jLabel1_pRotationImageJPanel nil)
    (do
      (set self.jLabel1_pRotationImageJPanel nil)))
  (if (= self.jLabel2_pRotationImageJPanel nil)
    (do
      (set self.jLabel2_pRotationImageJPanel nil)))
  (if (= self.jLabel3_pRotationImageJPanel nil)
    (do
      (set self.jLabel3_pRotationImageJPanel nil)))
  (if (= self.jPanel1_pRotationImageJPanel nil)
    (do
      (set self.jPanel1_pRotationImageJPanel nil)))
  (if (= self.jPanel2_pRotationImageJPanel nil)
    (do
      (set self.jPanel2_pRotationImageJPanel nil)))
  (if (= self.jPanel3_pRotationImageJPanel nil)
    (do
      (set self.jPanel3_pRotationImageJPanel nil)))
  (if (= self.totalAngleJComboBox_pRotationImageJPanel nil)
    (do
      (set self.totalAngleJComboBox_pRotationImageJPanel nil)))
  (if (= self.writeOverOriginalJCheckBox_pRotationImageJPanel nil)
    (do
      (set self.writeOverOriginalJCheckBox_pRotationImageJPanel nil))))
(fn RotationImageJPanel._jinit [self imageProcessorInput]
  (java_super_init JPanel self)
  (RotationImageJPanel._init_fields self)
  (self:initComponents)
  (set self.imageProcessorInput_pRotationImageJPanel imageProcessorInput)
  self)
(fn RotationImageJPanel.new [...]
  (var self (setmetatable {} RotationImageJPanel))
  (RotationImageJPanel._jinit self ...)
  self)
(fn RotationImageJPanel.process [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and (. (require "java.lang.Thread") "new") ((. (require "java.lang.Thread") "new"))) (setmetatable {} {"__index" (require "java.lang.Thread")})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var angleAsString (java_outer_self.totalAngleJComboBox_pRotationImageJPanel:getSelectedItem))
      (: (ImageArrayRotationUtil.getInstance) "process" (java_outer_self:getImageProcessorInput) angleAsString java_outer_self)
      (values))))
        (if (not try_ok)
          (do
            (set try_error ((. (require "allbinary_java") "throwable") try_error))
            (if ((. (require "allbinary_java") "catches") try_error "Exception")
              (do
                (set try_ok true)
                (var e try_error)
                (logUtil:put java_outer_self.commonStrings_pRotationImageJPanel.EXCEPTION self java_outer_self.commonStrings_pRotationImageJPanel.RUN e)))))
        (if (not try_ok)
          (do
            (error try_error 0))))
      (java_overload o "run" 0 nil "")
      o)) "start")
  (values))
(java_overload RotationImageJPanel "process" 0 nil "")
(fn RotationImageJPanel.initComponents [self]
  (set self.jPanel1_pRotationImageJPanel ((fn []
      (var java_outer_self self)
      (var o (or (and JPanel.new (JPanel.new)) (setmetatable {} {"__index" JPanel})))
      (fn o.paint [self graphics]
        (if (not (rawequal java_outer_self.result_pRotationImageJPanel nil))
          (do
            (graphics:drawImage java_outer_self.result_pRotationImageJPanel 0 0 (java_outer_self.result_pRotationImageJPanel:getWidth nil) (java_outer_self.result_pRotationImageJPanel:getHeight nil) nil))))
      (java_overload o "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics")
      o)))
  (set self.jPanel2_pRotationImageJPanel (JPanel.new))
  (set self.jLabel1_pRotationImageJPanel (JLabel.new))
  (set self.generateJButton_pRotationImageJPanel (JButton.new))
  (set self.totalAngleJComboBox_pRotationImageJPanel (JComboBox.new))
  (set self.jLabel3_pRotationImageJPanel (JLabel.new))
  (set self.writeOverOriginalJCheckBox_pRotationImageJPanel (JCheckBox.new))
  (set self.jPanel3_pRotationImageJPanel (JPanel.new))
  (set self.jLabel2_pRotationImageJPanel (JLabel.new))
  (var jPanel1Layout (GroupLayout.new self.jPanel1_pRotationImageJPanel))
  (self.jPanel1_pRotationImageJPanel:setLayout jPanel1Layout)
  (jPanel1Layout:setHorizontalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.LEADING) "add" 0 436 (. (require "java.lang.Short") "MAX_VALUE")))
  (jPanel1Layout:setVerticalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.LEADING) "add" 0 227 (. (require "java.lang.Short") "MAX_VALUE")))
  (self.generateJButton_pRotationImageJPanel:setText "Generate")
  (self.generateJButton_pRotationImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateJButtonActionPerformed self) java_outer_self) "generateJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.totalAngleJComboBox_pRotationImageJPanel:setModel (DefaultComboBoxModel.new [self.commonStrings_pRotationImageJPanel.UP self.commonStrings_pRotationImageJPanel.DOWN "-90" "90"]))
  (self.totalAngleJComboBox_pRotationImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.totalAngleJComboBoxActionPerformed self) java_outer_self) "totalAngleJComboBoxActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.jLabel3_pRotationImageJPanel:setText "Total Angle:")
  (self.writeOverOriginalJCheckBox_pRotationImageJPanel:setText "Write Over Original")
  (var jPanel2Layout (GroupLayout.new self.jPanel2_pRotationImageJPanel))
  (self.jPanel2_pRotationImageJPanel:setLayout jPanel2Layout)
  (jPanel2Layout:setHorizontalGroup (: (jPanel2Layout:createParallelGroup GroupLayout.LEADING) "add" (: (: (: (: (: (: (: (: (: (: (: (jPanel2Layout:createSequentialGroup) "add" 8 8 8) "add" self.jLabel1_pRotationImageJPanel) "addPreferredGap" LayoutStyle.RELATED) "add" self.jLabel3_pRotationImageJPanel) "addPreferredGap" LayoutStyle.RELATED) "add" self.totalAngleJComboBox_pRotationImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.RELATED) "add" self.writeOverOriginalJCheckBox_pRotationImageJPanel) "addPreferredGap" LayoutStyle.RELATED) "add" self.generateJButton_pRotationImageJPanel) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (jPanel2Layout:setVerticalGroup (: (jPanel2Layout:createParallelGroup GroupLayout.LEADING) "add" (: (: (: (: (: (jPanel2Layout:createParallelGroup GroupLayout.BASELINE) "add" self.jLabel1_pRotationImageJPanel) "add" self.generateJButton_pRotationImageJPanel) "add" self.totalAngleJComboBox_pRotationImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "add" self.jLabel3_pRotationImageJPanel) "add" self.writeOverOriginalJCheckBox_pRotationImageJPanel)))
  (self.jLabel2_pRotationImageJPanel:setText "Results:")
  (var jPanel3Layout (GroupLayout.new self.jPanel3_pRotationImageJPanel))
  (self.jPanel3_pRotationImageJPanel:setLayout jPanel3Layout)
  (jPanel3Layout:setHorizontalGroup (: (jPanel3Layout:createParallelGroup GroupLayout.LEADING) "add" (: (: (jPanel3Layout:createSequentialGroup) "add" self.jLabel2_pRotationImageJPanel) "addContainerGap" 377 (. (require "java.lang.Short") "MAX_VALUE"))))
  (jPanel3Layout:setVerticalGroup (: (jPanel3Layout:createParallelGroup GroupLayout.LEADING) "add" self.jLabel2_pRotationImageJPanel))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (: (: (layout:createParallelGroup GroupLayout.LEADING) "add" GroupLayout.TRAILING self.jPanel2_pRotationImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "add" (: (: (: (layout:createSequentialGroup) "addContainerGap") "add" self.jPanel3_pRotationImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addContainerGap")) "add" self.jPanel1_pRotationImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.LEADING) "add" (: (: (: (: (: (layout:createSequentialGroup) "add" self.jPanel2_pRotationImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.UNRELATED) "add" self.jPanel3_pRotationImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.RELATED) "add" self.jPanel1_pRotationImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (values))
(java_overload RotationImageJPanel "initComponents" 0 nil "")
(fn RotationImageJPanel.generateJButtonActionPerformed [self evt]
  (self:process)
  (values))
(do
  (java_overload RotationImageJPanel "generateJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn RotationImageJPanel.totalAngleJComboBoxActionPerformed [self evt] nil)
(do
  (java_overload RotationImageJPanel "totalAngleJComboBoxActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn RotationImageJPanel.getImageProcessorInput [self]
  self.imageProcessorInput_pRotationImageJPanel)
(java_overload RotationImageJPanel "getImageProcessorInput" 0 nil "")
(fn RotationImageJPanel.setImageProcessorInput [self imageProcessorInput]
  (set self.imageProcessorInput_pRotationImageJPanel imageProcessorInput))
(do
  (java_overload RotationImageJPanel "setImageProcessorInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageProcessorInput")))) "ClassOrInterfaceType:ImageProcessorInput"))
(fn RotationImageJPanel.visit [self generatedBufferedImage name index]
  (set self.result_pRotationImageJPanel generatedBufferedImage)
  (: (self:getParent) "repaint")
  (var file (. (self.imageProcessorInput_pRotationImageJPanel:getFiles) (+ index 1)))
  (if (not (pick-values 1 (self.writeOverOriginalJCheckBox_pRotationImageJPanel:isSelected)))
    (do
      (var filePath (file:getAbsolutePath))
      (var extensionIndex (- (or (string.find filePath self.imageStrings_pRotationImageJPanel.PNG_EXTENSION 1 true) 0) 1))
      (set filePath ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" (string.sub filePath (+ 0 1) extensionIndex)) "append" (. (CommonSeps.getInstance) "UNDERSCORE")) "append" name) "append" self.imageStrings_pRotationImageJPanel.PNG_EXTENSION)))
      (set file (File.new filePath))))
  (var isWritten (ImageIO.write self.result_pRotationImageJPanel self.imageStrings_pRotationImageJPanel.PNG file))
  (self.logUtil:putF (.. "File: " (.. ((. (require "allbinary_java") "to_string") file) (.. " Wrote: " ((. (require "allbinary_java") "to_string") isWritten)))) self self.commonStrings_pRotationImageJPanel.RUN)
  (values))
(do
  (java_overload RotationImageJPanel "visit" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "BufferedImage"))) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number"))) "ClassOrInterfaceType:BufferedImage,ClassOrInterfaceType:String,INT:"))
RotationImageJPanel

