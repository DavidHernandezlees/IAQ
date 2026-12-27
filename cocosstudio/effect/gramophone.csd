<GameFile>
  <PropertyGroup Name="gramophone" Type="Node" ID="cb411f36-cadb-5145-8bf2-925f5f004d6a" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="130" Speed="1" ActivedAnimationName="play2">
        <Timeline ActionTag="1059968428" Property="Scale">
          <ScaleFrame FrameIndex="5" Tween="True" X="0.7" Y="0.7">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="35" Tween="True" X="0.638" Y="0.638">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="65" Tween="True" X="0.7" Y="0.7">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="70" Tween="True" X="0.7" Y="0.7">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="85" Tween="True" X="0.638" Y="0.638">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="100" Tween="True" X="0.7827" Y="0.7827">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="115" Tween="True" X="0.638" Y="0.638">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="130" Tween="True" X="0.7" Y="0.7">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="0">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="0" EndIndex="0">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="play1" StartIndex="5" EndIndex="65">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="play2" StartIndex="70" EndIndex="130">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="0" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="note_1" ActionTag="1059968428" Tag="4" IconVisible="False" LeftMargin="-47.5" RightMargin="-47.5" TopMargin="-53" BottomMargin="-53" ctype="SpriteObjectData">
            <Size X="95" Y="106" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="0.7" ScaleY="0.7" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="temp/note.png" Plist="temp/img_temp.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>