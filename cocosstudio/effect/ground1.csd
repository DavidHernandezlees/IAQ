<GameFile>
  <PropertyGroup Name="ground1" Type="Node" ID="267b1d95-ce63-5cda-848f-b5793c3fa2d3" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="50" Speed="0.75">
        <Timeline ActionTag="1145197480" Property="Scale">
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
        <Timeline ActionTag="1145197480" Property="RotationSkew">
          <ScaleFrame FrameIndex="22" Tween="True" X="0" Y="0.001">
            <EasingData Type="20" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="1145197480" Property="Position">
          <PointFrame FrameIndex="10" Tween="True" X="0" Y="-85.7907028">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="22" Tween="True" X="-0.0001" Y="-85.7907028">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="32" Tween="True" X="0" Y="-53.2723999">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="43" Tween="True" X="0" Y="-85.7907028">
            <EasingData Type="0" />
          </PointFrame>
          <PointFrame FrameIndex="50" Tween="True" X="0" Y="-85.7907028">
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
          <AbstractNodeData Name="ground_1_1" ActionTag="1145197480" Tag="1255" IconVisible="False" RotationSkewX="0" RotationSkewY="0.001" LeftMargin="-38" RightMargin="-38" TopMargin="-51.4892998" BottomMargin="-91.5106964" ctype="SpriteObjectData">
            <Size X="76" Y="143" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.04" />
            <Position X="0" Y="-85.7907028" />
            <Scale ScaleX="1.3" ScaleY="1.3" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/ground_1.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>