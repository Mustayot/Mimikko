package com.mimikko.mimikkoui.feature_launcher_settings.beans;

import com.alipay.sdk.util.i;
import def.zt;
import java.util.List;

/* loaded from: classes.dex */
public class HelpTypeModel {

    @zt("HelpEntries")
    private List<HelpModel> helpEntries;

    @zt("HelpEntryTypeId")
    private String helpEntryTypeId;

    @zt("HelpEntryTypeName")
    private String helpEntryTypeName;

    @zt("IsIntroduction")
    private boolean isIntroduction;

    public void setHelpEntryTypeId(String str) {
        this.helpEntryTypeId = str;
    }

    public String getHelpEntryTypeId() {
        return this.helpEntryTypeId;
    }

    public void setHelpEntryTypeName(String str) {
        this.helpEntryTypeName = str;
    }

    public String getHelpEntryTypeName() {
        return this.helpEntryTypeName;
    }

    public void setHelpEntries(List<HelpModel> list) {
        this.helpEntries = list;
    }

    public List<HelpModel> getHelpEntries() {
        return this.helpEntries;
    }

    public void setIsIntroduction(boolean z) {
        this.isIntroduction = z;
    }

    public boolean isIsIntroduction() {
        return this.isIntroduction;
    }

    public String toString() {
        return "HelpType{helpEntryTypeId = '" + this.helpEntryTypeId + "',helpEntryTypeName = '" + this.helpEntryTypeName + "',helpEntries = '" + this.helpEntries + "',isIntroduction = '" + this.isIntroduction + '\'' + i.d;
    }
}
