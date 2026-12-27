private static boolean isInWaterOrBubble(Entity entity) {
	return entity != null && (entity.isInWater() || entity.getInBlockState().is(Blocks.BUBBLE_COLUMN));
}
