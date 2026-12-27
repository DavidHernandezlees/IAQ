<GameFile>
  <PropertyGroup Name="ground4" Type="Node" ID="8fc4f595-fcb7-5219-96e5-912cfa453211" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="50" Speed="0.75" ActivedAnimationName="explode">
        <Timeline ActionTag="711690806" Property="Scale">
          <ScaleFrame FrameIndex="10" Tween="True" X="1.3" Y="1.3">
            <EasingData Type="20" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="22" Tween="True" X="1.3" Y="0.979">
            <EasingData Type="20" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="32" Tween="True" X="1.3" Y="1.3322999">
            <EasingData Type="20" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="43" Tween="True" X="1.3" Y="1.0401">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="50" Tween="True" X="1.3" Y="1.3">
            <EasingData Type="20" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="711690806" Property="RotationSkew">
          <ScaleFrame FrameIndex="22" Tween="True" X="0" Y="0.001">
            <EasingData Type="20" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="711690806" Property="Position">
          <PointFrame FrameIndex="10" Tween="True" X="0.0002" Y="-118.2639008">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="22" Tween="True" X="0.0002" Y="-118.2639008">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="32" Tween="True" X="0.0003" Y="-83.3162994">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="43" Tween="True" X="0.0002" Y="-118.2639008">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="50" Tween="True" X="0.0002" Y="-118.2639008">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
      </Animation>
      <AnimationList>
        <AnimationInfo Name="spawn" StartIndex="0" EndIndex="5">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="normal" StartIndex="0" EndIndex="5">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
        <AnimationInfo Name="explode" StartIndex="10" EndIndex="50">
          <RenderColor A="255" R="174" G="218" B="241" />
        </AnimationInfo>
      </AnimationList>
      <ObjectData Name="Node" Tag="1254" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="ground_1_1" ActionTag="711690806" Tag="752" IconVisible="False" RotationSkewX="0" RotationSkewY="0.001" LeftMargin="-99.9998016" RightMargin="-100.0001984" TopMargin="-70.856102" BottomMargin="-126.143898" ctype="SpriteObjectData">
            <Size X="200" Y="197" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.04" />
            <Position X="0.0002" Y="-118.2639008" />
            <Scale ScaleX="1.3" ScaleY="1.3" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/ground_4.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>