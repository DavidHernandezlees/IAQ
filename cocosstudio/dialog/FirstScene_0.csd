<GameFile>
  <PropertyGroup Name="FirstScene_0" Type="Layer" ID="1b68116a-a423-5314-90c9-d60f9c3bb838" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="251" Speed="1" ActivedAnimationName="active">
        <Timeline ActionTag="517059351" Property="BlendFunc">
          <BlendFuncFrame FrameIndex="85" Tween="False" Src="1" Dst="1" />
        </Timeline>
        <Timeline ActionTag="177108068" Property="Position">
          <PointFrame FrameIndex="161" Tween="True" X="360" Y="1480">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="188" Tween="True" X="360" Y="960">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="194" Tween="True" X="360" Y="990">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="198" Tween="True" X="360" Y="972">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="202" Tween="True" X="360" Y="986">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="208" Tween="True" X="360" Y="975">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="217" Tween="True" X="360" Y="980">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="177108068" Property="Scale">
          <ScaleFrame FrameIndex="161" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="188" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="191" Tween="True" X="1.05" Y="0.92">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="194" Tween="True" X="0.97" Y="1.04">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1352291938" Property="Position">
          <PointFrame FrameIndex="236" Tween="True" X="360" Y="-200">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="251" Tween="True" X="360" Y="200">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="start" StartIndex="0" EndIndex="226">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="active" StartIndex="226" EndIndex="251">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="last" StartIndex="251" EndIndex="880">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Layer" Tag="20" ctype="GameLayerObjectData">
        <Size X="720" Y="1280" />
        <Children>
          <AbstractNodeData Name="logo" ActionTag="177108068" Tag="56" IconVisible="False" VisibleForFrame="False" LeftMargin="133" RightMargin="133" TopMargin="204" BottomMargin="884" Scale9Enable="False" Scale9OriginX="176" Scale9OriginY="63" Scale9Width="302" Scale9Height="265" LeftEage="176" RightEage="176" TopEage="63" BottomEage="63" ctype="ImageViewObjectData">
            <Size X="454" Y="192" />
            <Children>
              <AbstractNodeData Name="Particle_1" ActionTag="517059351" Tag="216" IconVisible="True" LeftMargin="235.5014038" RightMargin="218.4985962" TopMargin="94.0347977" BottomMargin="97.9652023" ctype="ParticleObjectData">
                <Size X="0" Y="0" />
                <AnchorPoint ScaleX="0" ScaleY="0" />
                <Position X="235.5014038" Y="97.9652023" />
                <Scale ScaleX="1.7" ScaleY="1.7" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0.5187" Y="0.5102" />
                <PreSize X="0" Y="0" />
                <FileData Type="Normal" Path="effect/particle/star1.plist" Plist="" />
                <BlendFunc Src="1" Dst="1" />
              </AbstractNodeData>
            </Children>
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="360" Y="980" />
            <Scale ScaleX="0.97" ScaleY="1.04" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0.5" Y="0.7656" />
            <PreSize X="0.6306" Y="0.15" />
            <FileData Type="PlistSubImage" Path="images/plist/UI/title-logo.png" Plist="images/plist/img_UI.plist" />
          </AbstractNodeData>
          <AbstractNodeData Name="btnPlay" ActionTag="-1352291938" Tag="55" IconVisible="False" TouchEnable="True" LeftMargin="132" RightMargin="132" TopMargin="1442.5" BottomMargin="-237.5" Scale9Enable="True" Scale9OriginX="15" Scale9OriginY="11" Scale9Width="426" Scale9Height="53" LeftEage="15" RightEage="15" TopEage="11" BottomEage="11" DisplayState="True" FontSize="14" OutlineEnabled="False" OutlineSize="1" ShadowEnabled="False" ShadowOffsetX="2" ShadowOffsetY="-2" ShadowBlurRadius="0" ButtonText="" ctype="ButtonObjectData">
            <Size X="456" Y="75" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="360" Y="-200" />
            <Scale ScaleX="1.05" ScaleY="1.05" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0.5" Y="-0.1563" />
            <PreSize X="0.6333" Y="0.0586" />
            <OutlineColor A="255" R="255" G="0" B="0" />
            <ShadowColor A="255" R="110" G="110" B="110" />
            <TextColor A="255" R="65" G="65" B="70" />
            <DisabledFileData Type="PlistSubImage" Path="images/plist/UI/play.png" Plist="images/plist/img_UI.plist" />
            <PressedFileData Type="PlistSubImage" Path="images/plist/UI/play.png" Plist="images/plist/img_UI.plist" />
            <NormalFileData Type="PlistSubImage" Path="images/plist/UI/play.png" Plist="images/plist/img_UI.plist" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>