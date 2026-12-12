package com.mimikko.user.beans;

import com.alipay.sdk.util.i;
import com.google.gson.e;
import com.mimikko.common.network.d;
import def.zt;
import java.util.List;

/* loaded from: classes2.dex */
public class UpdateUserInfo implements d {

    @zt("ProfessionId")
    private String professionId;

    @zt("RaceId")
    private String raceId;

    @zt("SelectedTitleId")
    private List<String> selectedTitleId;

    public UpdateUserInfo(List<String> list) {
        this.selectedTitleId = list;
    }

    public void setProfessionId(String str) {
        this.professionId = str;
    }

    public String getProfessionId() {
        return this.professionId;
    }

    public void setSelectedTitleId(List<String> list) {
        this.selectedTitleId = list;
    }

    public List<String> getSelectedTitleId() {
        return this.selectedTitleId;
    }

    public void setRaceId(String str) {
        this.raceId = str;
    }

    public String getRaceId() {
        return this.raceId;
    }

    public String toString() {
        return "UpdateUserInfo{professionId = '" + this.professionId + "',selectedTitleId = '" + this.selectedTitleId + "',raceId = '" + this.raceId + '\'' + i.d;
    }

    @Override // com.mimikko.common.network.d
    public String toJson() {
        return new e().W(this);
    }
}
