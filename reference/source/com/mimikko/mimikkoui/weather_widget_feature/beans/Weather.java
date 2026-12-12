package com.mimikko.mimikkoui.weather_widget_feature.beans;

import java.io.Serializable;

/* loaded from: classes2.dex */
public class Weather implements Serializable {
    private String city;
    private int img;
    private int temp;
    private String weather;

    public Weather() {
    }

    public Weather(String str, String str2, int i, int i2) {
        this.city = str;
        this.weather = str2;
        this.temp = i;
        this.img = i2;
    }

    public String getCity() {
        return this.city;
    }

    public void setCity(String str) {
        this.city = str;
    }

    public String getWeather() {
        return this.weather;
    }

    public void setWeather(String str) {
        this.weather = str;
    }

    public int getTemp() {
        return this.temp;
    }

    public void setTemp(int i) {
        this.temp = i;
    }

    public int getImg() {
        return this.img;
    }

    public void setImg(int i) {
        this.img = i;
    }

    public String toString() {
        return "Weather{city='" + this.city + "', weather='" + this.weather + "', temp=" + this.temp + ", img=" + this.img + '}';
    }
}
