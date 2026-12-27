<GameFile>
  <PropertyGroup Name="efx_score_star_small" Type="Node" ID="8f4dfa67-aa48-5098-8298-492f9189e76a" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="19" Speed="1">
        <Timeline ActionTag="-1302007731" Property="Scale">
          <ScaleFrame FrameIndex="0" Tween="True" X="5" Y="5">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1905938200" Property="Position">
          <PointFrame FrameIndex="19" Tween="True" X="1.2029999" Y="-0.0016">
            <EasingData Type="0" />
          </PointFrame>
        </Timeline>
        <Timeline ActionTag="-1905938200" Property="Scale">
          <ScaleFrame FrameIndex="0" Tween="True" X="0.15" Y="0.15">
            <EasingData Type="0" />
          </ScaleFrame>
          <ScaleFrame FrameIndex="19" Tween="True" X="0.8" Y="0.8">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1905938200" Property="RotationSkew">
          <ScaleFrame FrameIndex="19" Tween="True" X="0" Y="0">
            <EasingData Type="0" />
          </ScaleFrame>
        </Timeline>
        <Timeline ActionTag="-1905938200" Property="Alpha">
          <IntFrame FrameIndex="0" Tween="True" Value="255">
            <EasingData Type="0" />
          </IntFrame>
          <IntFrame FrameIndex="19" Tween="True" Value="0">
            <EasingData Type="0" />
          </IntFrame>
        </Timeline>
        <Timeline ActionTag="-1905938200" Property="VisibleForFrame">
          <BoolFrame FrameIndex="0" Tween="False" Value="True" />
          <BoolFrame FrameIndex="19" Tween="False" Value="True" />
        </Timeline>
      </Animation>
      <ObjectData Name="Node" Tag="115" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="explose" ActionTag="-1302007731" Tag="117" IconVisible="True" LeftMargin="-2" RightMargin="2" TopMargin="-3" BottomMargin="3" ctype="ParticleObjectData">
            <Size X="0" Y="0" />
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="-2" Y="3" />
            <Scale ScaleX="5" ScaleY="5" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="Normal" Path="effect/particle/chameleon_show_orange.plist" Plist="" />
            <BlendFunc Src="770" Dst="1" />
          </AbstractNodeData>
          <AbstractNodeData Name="Circle_3" ActionTag="-1905938200" Tag="422" IconVisible="False" LeftMargin="-30.7970009" RightMargin="-33.2029991" TopMargin="-31.9983997" BottomMargin="-32.0015984" ctype="SpriteObjectData">
            <Size X="64" Y="64" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="1.2029999" Y="-0.0016" />
            <Scale ScaleX="0.15" ScaleY="0.15" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_effect/Circle.png" Plist="images/plist/img_effect.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>