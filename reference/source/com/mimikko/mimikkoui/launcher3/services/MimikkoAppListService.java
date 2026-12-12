package com.mimikko.mimikkoui.launcher3.services;

import com.mimikko.mimikkoui.launcher3.customization.allapps.e;
import com.mimikko.mimikkoui.launcher_core_service.IMimikkoAppListService;

/* loaded from: classes2.dex */
public class MimikkoAppListService implements IMimikkoAppListService {
    @Override // com.mimikko.mimikkoui.launcher_core_service.IMimikkoAppListService
    public void setAppIconsPerRow(int i) {
        e.ajr().setAppIconsPerRow(i);
    }

    @Override // com.mimikko.mimikkoui.launcher_core_service.IMimikkoAppListService
    public void setRowsPerPage(int i) {
        e.ajr().setRowsPerPage(i);
    }

    @Override // com.mimikko.mimikkoui.launcher_core_service.IMimikkoAppListService
    public void setAppIconsPerPage(int i, int i2) {
        e.ajr().setAppIconsPerPage(i, i2);
    }

    @Override // com.mimikko.mimikkoui.launcher_core_service.IMimikkoAppListService
    public void setAppListBackgroundColor(int i) {
        e.ajr().setAppListBackgroundColor(i);
    }

    @Override // com.mimikko.mimikkoui.launcher_core_service.IMimikkoAppListService
    public void setAppListBlurRadius(int i) {
        e.ajr().setAppListBlurRadius(Math.max(0, Math.min(i, 25)));
    }

    @Override // com.mimikko.mimikkoui.launcher_core_service.IMimikkoAppListService
    public void setAppListIconTextColor(int i) {
        e.ajr().setAppListIconTextColor(i);
    }

    @Override // com.mimikko.mimikkoui.launcher_core_service.IMimikkoAppListService
    public void setAppListTextSize(int i) {
        e.ajr().setTextSize(i);
    }

    @Override // com.mimikko.mimikkoui.launcher_core_service.IMimikkoAppListService
    public int getAppIconPerRow() {
        return e.ajr().ajt();
    }

    @Override // com.mimikko.mimikkoui.launcher_core_service.IMimikkoAppListService
    public int getAppListBackgroundColor() {
        return e.ajr().getAppListBackgroundColor();
    }

    @Override // com.mimikko.mimikkoui.launcher_core_service.IMimikkoAppListService
    public int getAppListIconTextColor() {
        return e.ajr().getAppListIconTextColor();
    }
}
