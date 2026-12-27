if (world instanceof ServerLevel _level) {
	_level.setWeatherParameters(0, ServerLevel.RAIN_DURATION.sample(_level.getRandom()), true, false);
}
