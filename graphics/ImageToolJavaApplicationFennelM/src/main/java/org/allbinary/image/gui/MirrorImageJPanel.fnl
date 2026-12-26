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
(var MirrorImageJPanel {})
(tset package.loaded "org.allbinary.image.gui.MirrorImageJPanel" MirrorImageJPanel)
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
(var ImageIO (java_lazy "javax.imageio.ImageIO"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ImageProcessorInput (java_lazy "org.allbinary.media.image.ImageProcessorInput"))
(var ImageProcessorInputCompositeInterface (java_lazy "org.allbinary.media.image.ImageProcessorInputCompositeInterface"))
(var ImageStrings (java_lazy "org.allbinary.media.image.ImageStrings"))
(var MirrorImageUtil (java_lazy "org.allbinary.media.image.MirrorImageUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ActionEvent (java_lazy "java.awt.event.ActionEvent"))
(var ActionListener (java_lazy "java.awt.event.ActionListener"))
(var ButtonGroup (java_lazy "javax.swing.ButtonGroup"))
(var JButton (java_lazy "javax.swing.JButton"))
(var JCheckBox (java_lazy "javax.swing.JCheckBox"))
(var JLabel (java_lazy "javax.swing.JLabel"))
(var JLayeredPane (java_lazy "javax.swing.JLayeredPane"))
(var JPanel (java_lazy "javax.swing.JPanel"))
(var JRadioButton (java_lazy "javax.swing.JRadioButton"))
(var GroupLayout (java_lazy "org.jdesktop.layout.GroupLayout"))
(var LayoutStyle (java_lazy "org.jdesktop.layout.LayoutStyle"))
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
(set MirrorImageJPanel.__index MirrorImageJPanel)
(set MirrorImageJPanel.className "MirrorImageJPanel")
(set MirrorImageJPanel.javaClassName "org.allbinary.image.gui.MirrorImageJPanel")
(setmetatable MirrorImageJPanel {"__index" JPanel})
(set MirrorImageJPanel.java_implements " ImageProcessorInputCompositeInterface ")
(do
  (set MirrorImageJPanel.java_interfaces (fn []
      [ImageProcessorInputCompositeInterface])))
(fn MirrorImageJPanel._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pMirrorImageJPanel (CommonStrings.getInstance))
  (set self.imageStrings_pMirrorImageJPanel (ImageStrings.getInstance))
  (if (= self.imageProcessorInput_pMirrorImageJPanel nil)
    (do
      (set self.imageProcessorInput_pMirrorImageJPanel nil)))
  (if (= self.result_pMirrorImageJPanel nil)
    (do
      (set self.result_pMirrorImageJPanel nil)))
  (if (= self.buttonGroup_pMirrorImageJPanel nil)
    (do
      (set self.buttonGroup_pMirrorImageJPanel nil)))
  (if (= self.generateJButton_pMirrorImageJPanel nil)
    (do
      (set self.generateJButton_pMirrorImageJPanel nil)))
  (if (= self.horizontalJCheckBox_pMirrorImageJPanel nil)
    (do
      (set self.horizontalJCheckBox_pMirrorImageJPanel nil)))
  (if (= self.jLabel2_pMirrorImageJPanel nil)
    (do
      (set self.jLabel2_pMirrorImageJPanel nil)))
  (if (= self.jLayeredPane1_pMirrorImageJPanel nil)
    (do
      (set self.jLayeredPane1_pMirrorImageJPanel nil)))
  (if (= self.jPanel1_pMirrorImageJPanel nil)
    (do
      (set self.jPanel1_pMirrorImageJPanel nil)))
  (if (= self.jPanel2_pMirrorImageJPanel nil)
    (do
      (set self.jPanel2_pMirrorImageJPanel nil)))
  (if (= self.jPanel3_pMirrorImageJPanel nil)
    (do
      (set self.jPanel3_pMirrorImageJPanel nil)))
  (if (= self.renameJRadioButton_pMirrorImageJPanel nil)
    (do
      (set self.renameJRadioButton_pMirrorImageJPanel nil)))
  (if (= self.verticleJCheckBox_pMirrorImageJPanel nil)
    (do
      (set self.verticleJCheckBox_pMirrorImageJPanel nil)))
  (if (= self.writeOverOriginalJRadioButton_pMirrorImageJPanel nil)
    (do
      (set self.writeOverOriginalJRadioButton_pMirrorImageJPanel nil))))
(fn MirrorImageJPanel._jinit [self imageProcessorInput]
  (java_super_init JPanel self)
  (MirrorImageJPanel._init_fields self)
  (self.logUtil:putF "Starting" self self.commonStrings_pMirrorImageJPanel.CONSTRUCTOR)
  (self:initComponents)
  (set self.imageProcessorInput_pMirrorImageJPanel imageProcessorInput)
  self)
(fn MirrorImageJPanel.new [...]
  (var self (setmetatable {} MirrorImageJPanel))
  (MirrorImageJPanel._jinit self ...)
  self)
(fn MirrorImageJPanel.process [self]
  (: ((fn []
      (var java_outer_self self)
      (var o (or (and (. (require "java.lang.Thread") "new") ((. (require "java.lang.Thread") "new"))) (setmetatable {} {"__index" (require "java.lang.Thread")})))
      (fn o.run [self]
        (var logUtil (LogUtil.getInstance))
        (var (try_ok try_error try_value) (pcall (fn []
      (var imageProcessorInput (java_outer_self:getImageProcessorInput))
      (var bufferedImageArray (imageProcessorInput:getBufferedImageArray))
      (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
        (set java_outer_self.result_pMirrorImageJPanel (: (MirrorImageUtil.getInstance) "getImage" (. bufferedImageArray (+ index 1)) (java_outer_self.verticleJCheckBox_pMirrorImageJPanel:isSelected) (java_outer_self.horizontalJCheckBox_pMirrorImageJPanel:isSelected)))
        (var file (. (imageProcessorInput:getFiles) (+ index 1)))
        (if (java_outer_self.writeOverOriginalJRadioButton_pMirrorImageJPanel:isSelected)
          nil (java_outer_self.renameJRadioButton_pMirrorImageJPanel:isSelected)
          (do
            (var filePath (file:getAbsolutePath))
            (var extensionIndex (- (or (string.find filePath java_outer_self.imageStrings_pMirrorImageJPanel.PNG_EXTENSION 1 true) 0) 1))
            (set filePath (.. ((. (require "allbinary_java") "to_string") (string.sub filePath (+ 0 1) extensionIndex)) (.. "_mirror" ((. (require "allbinary_java") "to_string") java_outer_self.imageStrings_pMirrorImageJPanel.PNG_EXTENSION))))
            (logUtil:putF (.. "Renamed File: " ((. (require "allbinary_java") "to_string") filePath)) self java_outer_self.commonStrings_pMirrorImageJPanel.RUN)
            (set file (File.new filePath))))
        (var isWritten (ImageIO.write java_outer_self.result_pMirrorImageJPanel java_outer_self.imageStrings_pMirrorImageJPanel.PNG file))
        (logUtil:putF (.. "File: " (.. ((. (require "allbinary_java") "to_string") file) (.. " Wrote: " ((. (require "allbinary_java") "to_string") isWritten)))) self java_outer_self.commonStrings_pMirrorImageJPanel.RUN)
        (: (java_outer_self:getParent) "repaint")))))
        (if (not try_ok)
          (do
            (set try_error ((. (require "allbinary_java") "throwable") try_error))
            (if ((. (require "allbinary_java") "catches") try_error "Exception")
              (do
                (set try_ok true)
                (var e try_error)
                (logUtil:put java_outer_self.commonStrings_pMirrorImageJPanel.EXCEPTION self java_outer_self.commonStrings_pMirrorImageJPanel.RUN e)))))
        (if (not try_ok)
          (do
            (error try_error 0))))
      (java_overload o "run" 0 nil "")
      o)) "start")
  (values))
(java_overload MirrorImageJPanel "process" 0 nil "")
(fn MirrorImageJPanel.initComponents [self]
  (set self.jLayeredPane1_pMirrorImageJPanel (JLayeredPane.new))
  (set self.buttonGroup_pMirrorImageJPanel (ButtonGroup.new))
  (set self.jPanel1_pMirrorImageJPanel ((fn []
      (var java_outer_self self)
      (var o (or (and JPanel.new (JPanel.new)) (setmetatable {} {"__index" JPanel})))
      (fn o.paint [self graphics]
        (if (not (rawequal java_outer_self.result_pMirrorImageJPanel nil))
          (do
            (graphics:drawImage java_outer_self.result_pMirrorImageJPanel 0 0 (java_outer_self.result_pMirrorImageJPanel:getWidth nil) (java_outer_self.result_pMirrorImageJPanel:getHeight nil) nil))))
      (java_overload o "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics")
      o)))
  (set self.jPanel2_pMirrorImageJPanel (JPanel.new))
  (set self.horizontalJCheckBox_pMirrorImageJPanel (JCheckBox.new))
  (set self.verticleJCheckBox_pMirrorImageJPanel (JCheckBox.new))
  (set self.generateJButton_pMirrorImageJPanel (JButton.new))
  (set self.renameJRadioButton_pMirrorImageJPanel (JRadioButton.new))
  (set self.writeOverOriginalJRadioButton_pMirrorImageJPanel (JRadioButton.new))
  (set self.jPanel3_pMirrorImageJPanel (JPanel.new))
  (set self.jLabel2_pMirrorImageJPanel (JLabel.new))
  (var jPanel1Layout (GroupLayout.new self.jPanel1_pMirrorImageJPanel))
  (self.jPanel1_pMirrorImageJPanel:setLayout jPanel1Layout)
  (jPanel1Layout:setHorizontalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.LEADING) "add" 0 522 (. (require "java.lang.Short") "MAX_VALUE")))
  (jPanel1Layout:setVerticalGroup (: (jPanel1Layout:createParallelGroup GroupLayout.LEADING) "add" 0 230 (. (require "java.lang.Short") "MAX_VALUE")))
  (self.horizontalJCheckBox_pMirrorImageJPanel:setSelected true)
  (self.horizontalJCheckBox_pMirrorImageJPanel:setText "Horizontal")
  (self.horizontalJCheckBox_pMirrorImageJPanel:setEnabled false)
  (self.verticleJCheckBox_pMirrorImageJPanel:setText "Verticle")
  (self.verticleJCheckBox_pMirrorImageJPanel:setEnabled false)
  (self.generateJButton_pMirrorImageJPanel:setText "Generate")
  (self.generateJButton_pMirrorImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.generateJButtonActionPerformed self) java_outer_self) "generateJButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.renameJRadioButton_pMirrorImageJPanel:setText "Save As filename_mirror")
  (self.renameJRadioButton_pMirrorImageJPanel:addActionListener ((fn []
      (var java_outer_self self)
      (var o (or (and ActionListener.new (ActionListener.new)) (setmetatable {} {"__index" ActionListener})))
      (fn o.actionPerformed [self evt]
        (: (or (and self.renameJRadioButtonActionPerformed self) java_outer_self) "renameJRadioButtonActionPerformed" evt)
        (values))
      (java_overload o "actionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent")
      o)))
  (self.writeOverOriginalJRadioButton_pMirrorImageJPanel:setText "Write Over Original")
  (var jPanel2Layout (GroupLayout.new self.jPanel2_pMirrorImageJPanel))
  (self.jPanel2_pMirrorImageJPanel:setLayout jPanel2Layout)
  (jPanel2Layout:setHorizontalGroup (: (jPanel2Layout:createParallelGroup GroupLayout.LEADING) "add" (: (: (: (: (: (: (: (: (: (: (: (jPanel2Layout:createSequentialGroup) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "add" self.verticleJCheckBox_pMirrorImageJPanel) "addPreferredGap" LayoutStyle.UNRELATED) "add" self.horizontalJCheckBox_pMirrorImageJPanel) "addPreferredGap" LayoutStyle.RELATED) "add" self.writeOverOriginalJRadioButton_pMirrorImageJPanel) "addPreferredGap" LayoutStyle.UNRELATED) "add" self.renameJRadioButton_pMirrorImageJPanel) "addPreferredGap" LayoutStyle.RELATED) "add" self.generateJButton_pMirrorImageJPanel) "add" 37 37 37)))
  (jPanel2Layout:setVerticalGroup (: (jPanel2Layout:createParallelGroup GroupLayout.LEADING) "add" (: (: (jPanel2Layout:createSequentialGroup) "add" (: (: (: (: (: (jPanel2Layout:createParallelGroup GroupLayout.BASELINE) "add" self.horizontalJCheckBox_pMirrorImageJPanel) "add" self.verticleJCheckBox_pMirrorImageJPanel) "add" self.writeOverOriginalJRadioButton_pMirrorImageJPanel) "add" self.renameJRadioButton_pMirrorImageJPanel) "add" self.generateJButton_pMirrorImageJPanel)) "addContainerGap")))
  (self.jLabel2_pMirrorImageJPanel:setText "Results:")
  (var jPanel3Layout (GroupLayout.new self.jPanel3_pMirrorImageJPanel))
  (self.jPanel3_pMirrorImageJPanel:setLayout jPanel3Layout)
  (jPanel3Layout:setHorizontalGroup (: (jPanel3Layout:createParallelGroup GroupLayout.LEADING) "add" (: (: (jPanel3Layout:createSequentialGroup) "add" self.jLabel2_pMirrorImageJPanel) "addContainerGap" 433 (. (require "java.lang.Short") "MAX_VALUE"))))
  (jPanel3Layout:setVerticalGroup (: (jPanel3Layout:createParallelGroup GroupLayout.LEADING) "add" self.jLabel2_pMirrorImageJPanel))
  (var layout (GroupLayout.new self))
  (self:setLayout layout)
  (layout:setHorizontalGroup (: (: (: (layout:createParallelGroup GroupLayout.LEADING) "add" GroupLayout.TRAILING (: (: (: (layout:createSequentialGroup) "addContainerGap") "add" self.jPanel3_pMirrorImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addContainerGap")) "add" self.jPanel1_pMirrorImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "add" (: (: (layout:createSequentialGroup) "add" self.jPanel2_pMirrorImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE")) "addContainerGap" GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (layout:setVerticalGroup (: (layout:createParallelGroup GroupLayout.LEADING) "add" (: (: (: (: (: (layout:createSequentialGroup) "add" self.jPanel2_pMirrorImageJPanel GroupLayout.PREFERRED_SIZE 25 GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.RELATED) "add" self.jPanel3_pMirrorImageJPanel GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE) "addPreferredGap" LayoutStyle.RELATED) "add" self.jPanel1_pMirrorImageJPanel GroupLayout.DEFAULT_SIZE GroupLayout.DEFAULT_SIZE (. (require "java.lang.Short") "MAX_VALUE"))))
  (values))
(java_overload MirrorImageJPanel "initComponents" 0 nil "")
(fn MirrorImageJPanel.generateJButtonActionPerformed [self evt]
  (self:process)
  (values))
(do
  (java_overload MirrorImageJPanel "generateJButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MirrorImageJPanel.renameJRadioButtonActionPerformed [self evt] nil)
(do
  (java_overload MirrorImageJPanel "renameJRadioButtonActionPerformed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ActionEvent")))) "ClassOrInterfaceType:ActionEvent"))
(fn MirrorImageJPanel.getImageProcessorInput [self]
  self.imageProcessorInput_pMirrorImageJPanel)
(java_overload MirrorImageJPanel "getImageProcessorInput" 0 nil "")
(fn MirrorImageJPanel.setImageProcessorInput [self imageProcessorInput]
  (set self.imageProcessorInput_pMirrorImageJPanel imageProcessorInput))
(do
  (java_overload MirrorImageJPanel "setImageProcessorInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ImageProcessorInput")))) "ClassOrInterfaceType:ImageProcessorInput"))
MirrorImageJPanel

