static Filter_t gDist, gRain, gSoil;
void App_SampleTask(void)
{
    uint16_t d = Echo_ToMm(HC_SR04_ReadEchoUs());
    if (d == 0) { Alarm_OnEchoTimeout(); return; }
    uint16_t df = Filter_MovingAvg(&gDist, d);
    uint16_t rf = Filter_MovingAvg(&gRain, ADC_Read(RAIN_CH));
    uint16_t sf = Filter_MovingAvg(&gSoil, ADC_Read(SOIL_CH));
    int16_t rain = Scale_ToPercent(rf, RAIN_DRY, RAIN_WET);
    int16_t soil = Scale_ToPercent(sf, SOIL_DRY, SOIL_WET);
    int32_t disp = (int32_t)df - gDistBase;
    Alarm_Decide(disp, rain, soil);
    Frame_Pack(disp, rain, soil);
}
