package com.mimikko.user.function.award;

import com.mimikko.user.beans.AwardModel;
import def.zt;
import java.util.List;

/* compiled from: RewardBean.java */
/* loaded from: classes2.dex */
public class d {

    @zt("process")
    public int dmu;

    @zt("max")
    public int dmv;

    @zt("rewards")
    public List<e> dmw;

    @zt("exchanges")
    public List<AwardModel> dmx;

    public String toString() {
        return "RewardBean{currentProgress=" + this.dmu + ", totalProgress=" + this.dmv + ", rewardList=" + this.dmw + ", exchangedList=" + this.dmx + '}';
    }
}
