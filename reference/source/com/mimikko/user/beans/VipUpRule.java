package com.mimikko.user.beans;

import com.alipay.sdk.util.i;
import def.zt;

/* loaded from: classes2.dex */
public class VipUpRule {

    @zt("CommodityBuyRuleAnd")
    private boolean commodityBuyRuleAnd;

    @zt("CommodityBuyRuleNot")
    private boolean commodityBuyRuleNot;

    @zt("CreationTime")
    private String creationTime;

    @zt("Index")
    private int index;

    @zt("LastModifyTime")
    private String lastModifyTime;

    @zt("MemberName")
    private String memberName;

    @zt("Operator")
    private String operator;

    @zt("Remark")
    private String remark;

    @zt("RuleId")
    private String ruleId;

    @zt("TargetName")
    private String targetName;

    @zt("TargetValue")
    private String targetValue;

    @zt("VipId")
    private String vipId;

    @zt("VipUpRuleId")
    private String vipUpRuleId;

    public void setOperator(String str) {
        this.operator = str;
    }

    public String getOperator() {
        return this.operator;
    }

    public void setTargetValue(String str) {
        this.targetValue = str;
    }

    public String getTargetValue() {
        return this.targetValue;
    }

    public void setRuleId(String str) {
        this.ruleId = str;
    }

    public String getRuleId() {
        return this.ruleId;
    }

    public void setIndex(int i) {
        this.index = i;
    }

    public int getIndex() {
        return this.index;
    }

    public void setTargetName(String str) {
        this.targetName = str;
    }

    public String getTargetName() {
        return this.targetName;
    }

    public void setLastModifyTime(String str) {
        this.lastModifyTime = str;
    }

    public String getLastModifyTime() {
        return this.lastModifyTime;
    }

    public void setCommodityBuyRuleAnd(boolean z) {
        this.commodityBuyRuleAnd = z;
    }

    public boolean isCommodityBuyRuleAnd() {
        return this.commodityBuyRuleAnd;
    }

    public void setRemark(String str) {
        this.remark = str;
    }

    public String getRemark() {
        return this.remark;
    }

    public void setCommodityBuyRuleNot(boolean z) {
        this.commodityBuyRuleNot = z;
    }

    public boolean isCommodityBuyRuleNot() {
        return this.commodityBuyRuleNot;
    }

    public void setVipId(String str) {
        this.vipId = str;
    }

    public String getVipId() {
        return this.vipId;
    }

    public void setCreationTime(String str) {
        this.creationTime = str;
    }

    public String getCreationTime() {
        return this.creationTime;
    }

    public void setMemberName(String str) {
        this.memberName = str;
    }

    public String getMemberName() {
        return this.memberName;
    }

    public void setVipUpRuleId(String str) {
        this.vipUpRuleId = str;
    }

    public String getVipUpRuleId() {
        return this.vipUpRuleId;
    }

    public String toString() {
        return "VipUpRule{operator = '" + this.operator + "',targetValue = '" + this.targetValue + "',ruleId = '" + this.ruleId + "',index = '" + this.index + "',targetName = '" + this.targetName + "',lastModifyTime = '" + this.lastModifyTime + "',commodityBuyRuleAnd = '" + this.commodityBuyRuleAnd + "',remark = '" + this.remark + "',commodityBuyRuleNot = '" + this.commodityBuyRuleNot + "',vipId = '" + this.vipId + "',creationTime = '" + this.creationTime + "',memberName = '" + this.memberName + "',vipUpRuleId = '" + this.vipUpRuleId + '\'' + i.d;
    }
}
