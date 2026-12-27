<GameFile>
  <PropertyGroup Name="explode_rainbow_light_tail_zoo" Type="Node" ID="d5f5f3d4-5fc3-5282-b60c-d049a3799bf5" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="60" Speed="1">
        <Timeline ActionTag="-1097420888" Property="Scale">
          <ScaleFrame FrameIndex="0" Tween="True" X="0.1834" Y="0.1834">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="25" Tween="True" X="0.2618" Y="0.2618">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="60" Tween="True" X="0.1834" Y="0.1834">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1097420888" Property="Alpha">
          <IntFrame FrameIndex="25" Tween="True" Value="171">
            <EasingData Type="0" />
          </IntFrame>
        </Timeline>
        <Timeline ActionTag="671269404" Property="Scale">
          <ScaleFrame FrameIndex="0" Tween="True" X="0.1472" Y="0.1472">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="35" Tween="True" X="0.2048" Y="0.2048">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="60" Tween="True" X="0.1472" Y="0.1472">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
      </Animation>
      <ObjectData Name="Node" Tag="337" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="white_circle2_1" ActionTag="-1097420888" Tag="230" IconVisible="False" Alpha="171" LeftMargin="-95" RightMargin="-95" TopMargin="-95.5" BottomMargin="-95.5" ctype="SpriteObjectData">
            <Size X="190" Y="191" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="0" Y="0" />
            <Scale ScaleX="0.1834" ScaleY="0.1834" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_effect/white_circle2.png" Plist="images/plist/img_effect.plist" />
            <BlendFunc Src="1" Dst="1" />
          </AbstractNodeData>
          <AbstractNodeData Name="Particle_1" ActionTag="671269404" Tag="229" IconVisible="True" ctype="ParticleObjectData">
            <Size X="0" Y="0" />
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="0" Y="0" />
            <Scale ScaleX="0.1472" ScaleY="0.1472" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="Normal" Path="effect/particle/rainbow_2.plist" Plist="" />
            <BlendFunc Src="770" Dst="1" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>