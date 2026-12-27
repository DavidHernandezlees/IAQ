<GameFile>
  <PropertyGroup Name="hori_5" Type="Node" ID="458c436f-bad2-5813-ac52-771bf9f6b463" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="50" Speed="1.3333" ActivedAnimationName="normal">
        <Timeline ActionTag="509275415" Property="Position">
          <PointFrame FrameIndex="10" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="50" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="509275415" Property="Scale">
          <ScaleFrame FrameIndex="10" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="30" Tween="True" X="0.93" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="50" Tween="True" X="1" Y="1">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="509275415" Property="RotationSkew">
          <ScaleFrame FrameIndex="10" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="30" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="50" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="509275415" Property="FileData">
          <TextureFrame FrameIndex="10" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_candy/Rocket1_H_05.png" Plist="images/plist/img_candy.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="30" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_candy/Rocket1_H_05.png" Plist="images/plist/img_candy.plist" />
          </TextureFrame>
          <TextureFrame FrameIndex="50" Tween="False">
            <TextureFile Type="PlistSubImage" Path="images/plist/img_candy/Rocket1_H_05.png" Plist="images/plist/img_candy.plist" />
          </TextureFrame>
        </Timeline>
        <Timeline ActionTag="509275415" Property="BlendFunc">
          <BlendFuncFrame FrameIndex="10" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="30" Tween="False" Src="1" Dst="771" />
          <BlendFuncFrame FrameIndex="50" Tween="False" Src="1" Dst="771" />
        </Timeline>
        <Timeline ActionTag="910809020" Property="Position">
          <PointFrame FrameIndex="10" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="910809020" Property="Scale">
          <ScaleFrame FrameIndex="10" Tween="True" X="0.95" Y="0.95">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="5">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="10" EndIndex="50">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="27" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="Node_1" ActionTag="910809020" Tag="1734" IconVisible="True" ctype="SingleNodeObjectData">
            <Size X="0" Y="0" />
            <Children>
              <AbstractNodeData Name="Sprite_10_0" ActionTag="509275415" Tag="1736" IconVisible="False" LeftMargin="-40" RightMargin="-40" TopMargin="-40" BottomMargin="-40" ctype="SpriteObjectData">
                <Size X="80" Y="80" />
                <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
                <Position X="0" Y="0" />
                <Scale ScaleX="1" ScaleY="1" />
                <CColor A="255" R="255" G="255" B="255" />
                <PrePosition X="0" Y="0" />
                <PreSize X="0" Y="0" />
                <FileData Type="PlistSubImage" Path="images/plist/img_candy/Rocket1_H_05.png" Plist="images/plist/img_candy.plist" />
                <BlendFunc Src="1" Dst="771" />
              </AbstractNodeData>
            </Children>
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="0" Y="0" />
            <Scale ScaleX="0.95" ScaleY="0.95" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>