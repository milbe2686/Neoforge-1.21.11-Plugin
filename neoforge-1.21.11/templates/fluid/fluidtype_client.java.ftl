<#include "../procedures.java.ftl">
package ${package}.client.fluid;


<@javacompress>
@EventBusSubscriber(Dist.CLIENT) public class ${name}FluidExtension {

	@SubscribeEvent public static void registerFluidTypeExtensions(RegisterClientExtensionsEvent event) {
		event.registerFluidType(new IClientFluidTypeExtensions() {

			private static final Identifier STILL_TEXTURE = Identifier.parse("${data.textureStill.format("%s:block/%s")}");
			private static final Identifier FLOWING_TEXTURE = Identifier.parse("${data.textureFlowing.format("%s:block/%s")}");
			<#if data.textureRenderOverlay?has_content>
			private static final Identifier RENDER_OVERLAY_TEXTURE = Identifier.parse("${data.textureRenderOverlay.format("%s:textures/%s")}.png");
			</#if>

			@Override public Identifier getStillTexture() {
				return STILL_TEXTURE;
			}

			@Override public Identifier getFlowingTexture() {
				return FLOWING_TEXTURE;
			}

			<#if data.textureRenderOverlay?has_content>
			@Override public Identifier getRenderOverlayTexture(Minecraft minecraft) {
				return RENDER_OVERLAY_TEXTURE;
			}
			</#if>

			<#if data.isFluidTinted()>
			@Override public int getTintColor() {
				return <#if data.tintType == "Grass">
					-6506636
				<#elseif data.tintType == "Foliage" || data.tintType == "Default foliage">
					-12012264
				<#elseif data.tintType == "Dry foliage">
					-10732494
				<#elseif data.tintType == "Birch foliage">
					-8345771
				<#elseif data.tintType == "Spruce foliage">
					-10380959
				<#elseif data.tintType == "Water">
					-13083194
				<#elseif data.tintType == "Sky">
					-8214273
				<#elseif data.tintType == "Fog">
					-4138753
				<#else>
					-16448205
				</#if>;
			}

			@Override public int getTintColor(FluidState state, BlockAndTintGetter world, BlockPos pos) {
				return <#if data.tintType == "Grass">
					BiomeColors.getAverageGrassColor(world, pos)
				<#elseif data.tintType == "Foliage">
					BiomeColors.getAverageFoliageColor(world, pos)
				<#elseif data.tintType == "Dry foliage">
					BiomeColors.getAverageDryFoliageColor(world, pos)
				<#elseif data.tintType == "Default foliage">
					FoliageColor.FOLIAGE_DEFAULT
				<#elseif data.tintType == "Birch foliage">
					FoliageColor.FOLIAGE_BIRCH
				<#elseif data.tintType == "Spruce foliage">
					FoliageColor.FOLIAGE_EVERGREEN
				<#elseif data.tintType == "Water">
					BiomeColors.getAverageWaterColor(world, pos)
				<#elseif data.tintType == "Sky">
					Minecraft.getInstance().level != null ? Minecraft.getInstance().level.getBiome(pos).value().getSkyColor() : 8562943
				<#elseif data.tintType == "Fog">
					Minecraft.getInstance().level != null ? Minecraft.getInstance().level.getBiome(pos).value().getFogColor() : 12638463
				<#else>
					Minecraft.getInstance().level != null ? Minecraft.getInstance().level.getBiome(pos).value().getWaterFogColor() : 329011
				</#if> | 0xFF000000;
			}
			</#if>

			<#if data.hasFog>
			<#if data.fogColor?has_content>
			@Override public void modifyFogColor(Camera camera, float partialTick, ClientLevel level, int renderDistance, float darkenWorldAmount, Vector4f fluidFogColor) {
				fluidFogColor.set(${data.fogColor.getRed()/255}f, ${data.fogColor.getGreen()/255}f, ${data.fogColor.getBlue()/255}f, fluidFogColor.w);
			}
			</#if>

			@Override public void modifyFogRender(Camera camera, @Nullable FogEnvironment environment, float renderDistance, float partialTick, FogData fogData) {
				float nearDistance = fogData.environmentalStart;
				float farDistance = fogData.environmentalEnd;
				Entity entity = camera.entity();
				Level world = entity.level();

				fogData.environmentalStart =
					<#if hasProcedure(data.fogStartDistance)>
					(float) <@procedureOBJToNumberCode data.fogStartDistance/>
					<#else>
					${data.fogStartDistance.getFixedValue()}f
					</#if>;

				fogData.environmentalEnd =
					<#if hasProcedure(data.fogEndDistance)>
					(float) <@procedureOBJToNumberCode data.fogEndDistance/>
					<#elseif data.fogEndDistance.getFixedValue() gt 16>
					Math.min(${data.fogEndDistance.getFixedValue()}f, renderDistance)
					<#else>
					${data.fogEndDistance.getFixedValue()}f
					</#if>;
			}
			</#if>
		}, ${JavaModName}FluidTypes.${REGISTRYNAME}_TYPE);
	}

}</@javacompress>
