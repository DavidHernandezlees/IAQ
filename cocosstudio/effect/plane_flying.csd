<GameFile>
  <PropertyGroup Name="plane_flying" Type="Node" ID="813a3819-4545-5b98-884e-78ea43abc17e" Version="3.10.0.0" />
  <Content ctype="GameProjectContent">
    <Content>
      <Animation Duration="0" Speed="1" />
      <ObjectData Name="Node" Tag="32" ctype="GameNodeObjectData">
        <Size X="0" Y="0" />
        <Children>
          <AbstractNodeData Name="flame" ActionTag="1614848525" Tag="36" IconVisible="True" VisibleForFrame="False" ctype="ParticleObjectData">
            <Size X="0" Y="0" />
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="0" Y="0" />
            <Scale ScaleX="0.48" ScaleY="0.76" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="Normal" Path="effect/particle/plane_tail.plist" Plist="" />
            <BlendFunc Src="1" Dst="1" />
          </AbstractNodeData>
          <AbstractNodeData Name="smoke" ActionTag="1665907904" Tag="63" IconVisible="True" LeftMargin="-15.2404003" RightMargin="15.2404003" TopMargin="27.0648003" BottomMargin="-27.0648003" ctype="ParticleObjectData">
            <Size X="0" Y="0" />
            <AnchorPoint ScaleX="0" ScaleY="0" />
            <Position X="-15.2404003" Y="-27.0648003" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="Normal" Path="effect/particle/plane_smoke.plist" Plist="" />
            <BlendFunc Src="1" Dst="769" />
          </AbstractNodeData>
          <AbstractNodeData Name="body" ActionTag="102894342" Tag="33" IconVisible="False" LeftMargin="-59.7270012" RightMargin="-66.2730026" TopMargin="-62.1820984" BottomMargin="-63.8179016" ctype="SpriteObjectData">
            <Size X="126" Y="126" />
            <AnchorPoint ScaleX="0.5" ScaleY="0.5" />
            <Position X="3.273" Y="-0.8179" />
            <Scale ScaleX="1" ScaleY="1" />
            <CColor A="255" R="255" G="255" B="255" />
            <PrePosition X="0" Y="0" />
            <PreSize X="0" Y="0" />
            <FileData Type="PlistSubImage" Path="images/plist/img_candy/plane1.png" Plist="images/plist/img_candy.plist" />
            <BlendFunc Src="1" Dst="771" />
          </AbstractNodeData>
        </Children>
      </ObjectData>
    </Content>
  </Content>
</GameFile>