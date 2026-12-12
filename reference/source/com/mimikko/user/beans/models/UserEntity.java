package com.mimikko.user.beans.models;

import android.support.v4.app.NotificationCompat;
import com.mimikko.user.beans.UserInformation;
import com.mimikko.user.beans.UserVipInfo;
import com.mimikko.user.function.main.UserCenterActivity;
import com.tencent.sonic.sdk.SonicSession;
import def.bme;
import def.bmf;
import def.bts;
import def.btu;
import io.requery.meta.b;
import io.requery.meta.n;
import io.requery.meta.r;
import io.requery.meta.s;
import io.requery.proxy.PropertyState;
import io.requery.proxy.a;
import io.requery.proxy.i;
import io.requery.proxy.p;
import io.requery.proxy.y;
import io.requery.v;
import java.util.Date;

/* loaded from: classes2.dex */
public class UserEntity extends User implements v {
    private PropertyState $avatar_state;
    private PropertyState $continuousSignDays_state;
    private PropertyState $email_state;
    private PropertyState $enable_state;
    private PropertyState $extraInfo_state;
    private PropertyState $id_state;
    private PropertyState $modifyUserName_state;
    private PropertyState $phonenum_state;
    private final transient i<UserEntity> $proxy = new i<>(this, $TYPE);
    private PropertyState $qqOpenid_state;
    private PropertyState $signed_state;
    private PropertyState $signintime_state;
    private PropertyState $token_state;
    private PropertyState $userid_state;
    private PropertyState $vipInfo_state;
    private PropertyState $vip_state;
    private PropertyState $wbOpenid_state;
    private PropertyState $wxOpenid_state;
    public static final n<UserEntity, String> USERID = new b("userid", String.class).b(new y<UserEntity, String>() { // from class: com.mimikko.user.beans.models.UserEntity.2
        @Override // io.requery.proxy.y
        public String get(UserEntity userEntity) {
            return userEntity.userid;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, String str) {
            userEntity.userid = str;
        }
    }).mo("userid").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.1
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$userid_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$userid_state = propertyState;
        }
    }).ge(true).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<UserEntity, UserInformation> EXTRA_INFO = new b("extraInfo", UserInformation.class).b(new y<UserEntity, UserInformation>() { // from class: com.mimikko.user.beans.models.UserEntity.4
        @Override // io.requery.proxy.y
        public UserInformation get(UserEntity userEntity) {
            return userEntity.extraInfo;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, UserInformation userInformation) {
            userEntity.extraInfo = userInformation;
        }
    }).mo("extraInfo").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.3
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$extraInfo_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$extraInfo_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).a(new bme()).aGX();
    public static final n<UserEntity, UserVipInfo> VIP_INFO = new b("vipInfo", UserVipInfo.class).b(new y<UserEntity, UserVipInfo>() { // from class: com.mimikko.user.beans.models.UserEntity.6
        @Override // io.requery.proxy.y
        public UserVipInfo get(UserEntity userEntity) {
            return userEntity.vipInfo;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, UserVipInfo userVipInfo) {
            userEntity.vipInfo = userVipInfo;
        }
    }).mo("vipInfo").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.5
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$vipInfo_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$vipInfo_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).a(new bmf()).aGX();
    public static final n<UserEntity, Boolean> ENABLE = new b("enable", Boolean.TYPE).b(new a<UserEntity>() { // from class: com.mimikko.user.beans.models.UserEntity.8
        @Override // io.requery.proxy.y
        public Boolean get(UserEntity userEntity) {
            return Boolean.valueOf(userEntity.enable);
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, Boolean bool) {
            if (bool != null) {
                userEntity.enable = bool.booleanValue();
            }
        }

        @Override // io.requery.proxy.a
        public boolean getBoolean(UserEntity userEntity) {
            return userEntity.enable;
        }

        @Override // io.requery.proxy.a
        public void setBoolean(UserEntity userEntity, boolean z) {
            userEntity.enable = z;
        }
    }).mo("enable").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.7
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$enable_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$enable_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).mm(SonicSession.OFFLINE_MODE_TRUE).aGX();
    public static final n<UserEntity, String> WB_OPENID = new b("wbOpenid", String.class).b(new y<UserEntity, String>() { // from class: com.mimikko.user.beans.models.UserEntity.10
        @Override // io.requery.proxy.y
        public String get(UserEntity userEntity) {
            return userEntity.wbOpenid;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, String str) {
            userEntity.wbOpenid = str;
        }
    }).mo("wbOpenid").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.9
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$wbOpenid_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$wbOpenid_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<UserEntity, String> EMAIL = new b(NotificationCompat.CATEGORY_EMAIL, String.class).b(new y<UserEntity, String>() { // from class: com.mimikko.user.beans.models.UserEntity.12
        @Override // io.requery.proxy.y
        public String get(UserEntity userEntity) {
            return userEntity.email;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, String str) {
            userEntity.email = str;
        }
    }).mo(NotificationCompat.CATEGORY_EMAIL).c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.11
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$email_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$email_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<UserEntity, String> AVATAR = new b("avatar", String.class).b(new y<UserEntity, String>() { // from class: com.mimikko.user.beans.models.UserEntity.14
        @Override // io.requery.proxy.y
        public String get(UserEntity userEntity) {
            return userEntity.avatar;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, String str) {
            userEntity.avatar = str;
        }
    }).mo("avatar").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.13
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$avatar_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$avatar_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<UserEntity, String> ID = new b("id", String.class).b(new y<UserEntity, String>() { // from class: com.mimikko.user.beans.models.UserEntity.16
        @Override // io.requery.proxy.y
        public String get(UserEntity userEntity) {
            return userEntity.id;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, String str) {
            userEntity.id = str;
        }
    }).mo("id").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.15
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$id_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$id_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<UserEntity, Integer> CONTINUOUS_SIGN_DAYS = new b("continuousSignDays", Integer.TYPE).b(new p<UserEntity>() { // from class: com.mimikko.user.beans.models.UserEntity.18
        @Override // io.requery.proxy.y
        public Integer get(UserEntity userEntity) {
            return Integer.valueOf(userEntity.continuousSignDays);
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, Integer num) {
            userEntity.continuousSignDays = num.intValue();
        }

        @Override // io.requery.proxy.p
        public int getInt(UserEntity userEntity) {
            return userEntity.continuousSignDays;
        }

        @Override // io.requery.proxy.p
        public void setInt(UserEntity userEntity, int i) {
            userEntity.continuousSignDays = i;
        }
    }).mo("continuousSignDays").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.17
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$continuousSignDays_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$continuousSignDays_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(false).gh(false).aGX();
    public static final n<UserEntity, String> QQ_OPENID = new b("qqOpenid", String.class).b(new y<UserEntity, String>() { // from class: com.mimikko.user.beans.models.UserEntity.20
        @Override // io.requery.proxy.y
        public String get(UserEntity userEntity) {
            return userEntity.qqOpenid;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, String str) {
            userEntity.qqOpenid = str;
        }
    }).mo("qqOpenid").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.19
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$qqOpenid_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$qqOpenid_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<UserEntity, Date> SIGNINTIME = new b("signintime", Date.class).b(new y<UserEntity, Date>() { // from class: com.mimikko.user.beans.models.UserEntity.22
        @Override // io.requery.proxy.y
        public Date get(UserEntity userEntity) {
            return userEntity.signintime;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, Date date) {
            userEntity.signintime = date;
        }
    }).mo("signintime").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.21
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$signintime_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$signintime_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<UserEntity, Boolean> VIP = new b(UserCenterActivity.dqT, Boolean.TYPE).b(new a<UserEntity>() { // from class: com.mimikko.user.beans.models.UserEntity.24
        @Override // io.requery.proxy.y
        public Boolean get(UserEntity userEntity) {
            return Boolean.valueOf(userEntity.vip);
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, Boolean bool) {
            userEntity.vip = bool.booleanValue();
        }

        @Override // io.requery.proxy.a
        public boolean getBoolean(UserEntity userEntity) {
            return userEntity.vip;
        }

        @Override // io.requery.proxy.a
        public void setBoolean(UserEntity userEntity, boolean z) {
            userEntity.vip = z;
        }
    }).mo(UserCenterActivity.dqT).c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.23
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$vip_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$vip_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(false).gh(false).aGX();
    public static final n<UserEntity, String> PHONENUM = new b("phonenum", String.class).b(new y<UserEntity, String>() { // from class: com.mimikko.user.beans.models.UserEntity.26
        @Override // io.requery.proxy.y
        public String get(UserEntity userEntity) {
            return userEntity.phonenum;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, String str) {
            userEntity.phonenum = str;
        }
    }).mo("phonenum").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.25
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$phonenum_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$phonenum_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<UserEntity, Boolean> SIGNED = new b("signed", Boolean.TYPE).b(new a<UserEntity>() { // from class: com.mimikko.user.beans.models.UserEntity.28
        @Override // io.requery.proxy.y
        public Boolean get(UserEntity userEntity) {
            return Boolean.valueOf(userEntity.signed);
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, Boolean bool) {
            userEntity.signed = bool.booleanValue();
        }

        @Override // io.requery.proxy.a
        public boolean getBoolean(UserEntity userEntity) {
            return userEntity.signed;
        }

        @Override // io.requery.proxy.a
        public void setBoolean(UserEntity userEntity, boolean z) {
            userEntity.signed = z;
        }
    }).mo("signed").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.27
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$signed_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$signed_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(false).gh(false).aGX();
    public static final n<UserEntity, String> WX_OPENID = new b("wxOpenid", String.class).b(new y<UserEntity, String>() { // from class: com.mimikko.user.beans.models.UserEntity.30
        @Override // io.requery.proxy.y
        public String get(UserEntity userEntity) {
            return userEntity.wxOpenid;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, String str) {
            userEntity.wxOpenid = str;
        }
    }).mo("wxOpenid").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.29
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$wxOpenid_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$wxOpenid_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<UserEntity, String> TOKEN = new b("token", String.class).b(new y<UserEntity, String>() { // from class: com.mimikko.user.beans.models.UserEntity.32
        @Override // io.requery.proxy.y
        public String get(UserEntity userEntity) {
            return userEntity.token;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, String str) {
            userEntity.token = str;
        }
    }).mo("token").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.31
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$token_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$token_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(true).gh(false).aGX();
    public static final n<UserEntity, Boolean> MODIFY_USER_NAME = new b("modifyUserName", Boolean.TYPE).b(new a<UserEntity>() { // from class: com.mimikko.user.beans.models.UserEntity.34
        @Override // io.requery.proxy.y
        public Boolean get(UserEntity userEntity) {
            return Boolean.valueOf(userEntity.modifyUserName);
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, Boolean bool) {
            userEntity.modifyUserName = bool.booleanValue();
        }

        @Override // io.requery.proxy.a
        public boolean getBoolean(UserEntity userEntity) {
            return userEntity.modifyUserName;
        }

        @Override // io.requery.proxy.a
        public void setBoolean(UserEntity userEntity, boolean z) {
            userEntity.modifyUserName = z;
        }
    }).mo("modifyUserName").c(new y<UserEntity, PropertyState>() { // from class: com.mimikko.user.beans.models.UserEntity.33
        @Override // io.requery.proxy.y
        public PropertyState get(UserEntity userEntity) {
            return userEntity.$modifyUserName_state;
        }

        @Override // io.requery.proxy.y
        public void set(UserEntity userEntity, PropertyState propertyState) {
            userEntity.$modifyUserName_state = propertyState;
        }
    }).gb(false).gd(false).gf(false).gg(false).gh(false).aGX();
    public static final r<UserEntity> $TYPE = new s(UserEntity.class, "UserInfo").ar(User.class).gj(true).gk(false).gl(false).gm(false).gn(false).e(new btu<UserEntity>() { // from class: com.mimikko.user.beans.models.UserEntity.36
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // def.btu
        public UserEntity get() {
            return new UserEntity();
        }
    }).a(new bts<UserEntity, i<UserEntity>>() { // from class: com.mimikko.user.beans.models.UserEntity.35
        @Override // def.bts
        public i<UserEntity> apply(UserEntity userEntity) {
            return userEntity.$proxy;
        }
    }).a((io.requery.meta.a) PHONENUM).a((io.requery.meta.a) EXTRA_INFO).a((io.requery.meta.a) QQ_OPENID).a((io.requery.meta.a) ENABLE).a((io.requery.meta.a) EMAIL).a((io.requery.meta.a) WX_OPENID).a((io.requery.meta.a) WB_OPENID).a((io.requery.meta.a) SIGNED).a((io.requery.meta.a) CONTINUOUS_SIGN_DAYS).a((io.requery.meta.a) USERID).a((io.requery.meta.a) ID).a((io.requery.meta.a) VIP_INFO).a((io.requery.meta.a) AVATAR).a((io.requery.meta.a) VIP).a((io.requery.meta.a) TOKEN).a((io.requery.meta.a) MODIFY_USER_NAME).a((io.requery.meta.a) SIGNINTIME).aHo();

    @Override // com.mimikko.user.beans.models.User
    public String getUserid() {
        return (String) this.$proxy.c(USERID);
    }

    public void setUserid(String str) {
        this.$proxy.set(USERID, str);
    }

    @Override // com.mimikko.user.beans.models.User
    public UserInformation getExtraInfo() {
        return (UserInformation) this.$proxy.c(EXTRA_INFO);
    }

    public void setExtraInfo(UserInformation userInformation) {
        this.$proxy.set(EXTRA_INFO, userInformation);
    }

    @Override // com.mimikko.user.beans.models.User
    public UserVipInfo getVipInfo() {
        return (UserVipInfo) this.$proxy.c(VIP_INFO);
    }

    public void setVipInfo(UserVipInfo userVipInfo) {
        this.$proxy.set(VIP_INFO, userVipInfo);
    }

    @Override // com.mimikko.user.beans.models.User
    public boolean isEnable() {
        return ((Boolean) this.$proxy.c(ENABLE)).booleanValue();
    }

    public void setEnable(boolean z) {
        this.$proxy.set(ENABLE, Boolean.valueOf(z));
    }

    @Override // com.mimikko.user.beans.models.User
    public String getWbOpenid() {
        return (String) this.$proxy.c(WB_OPENID);
    }

    public void setWbOpenid(String str) {
        this.$proxy.set(WB_OPENID, str);
    }

    @Override // com.mimikko.user.beans.models.User
    public String getEmail() {
        return (String) this.$proxy.c(EMAIL);
    }

    public void setEmail(String str) {
        this.$proxy.set(EMAIL, str);
    }

    @Override // com.mimikko.user.beans.models.User
    public String getAvatar() {
        return (String) this.$proxy.c(AVATAR);
    }

    public void setAvatar(String str) {
        this.$proxy.set(AVATAR, str);
    }

    @Override // com.mimikko.user.beans.models.User
    public String getId() {
        return (String) this.$proxy.c(ID);
    }

    public void setId(String str) {
        this.$proxy.set(ID, str);
    }

    @Override // com.mimikko.user.beans.models.User
    public int getContinuousSignDays() {
        return ((Integer) this.$proxy.c(CONTINUOUS_SIGN_DAYS)).intValue();
    }

    public void setContinuousSignDays(int i) {
        this.$proxy.set(CONTINUOUS_SIGN_DAYS, Integer.valueOf(i));
    }

    @Override // com.mimikko.user.beans.models.User
    public String getQqOpenid() {
        return (String) this.$proxy.c(QQ_OPENID);
    }

    public void setQqOpenid(String str) {
        this.$proxy.set(QQ_OPENID, str);
    }

    @Override // com.mimikko.user.beans.models.User
    public Date getSignintime() {
        return (Date) this.$proxy.c(SIGNINTIME);
    }

    public void setSignintime(Date date) {
        this.$proxy.set(SIGNINTIME, date);
    }

    @Override // com.mimikko.user.beans.models.User
    public boolean isVip() {
        return ((Boolean) this.$proxy.c(VIP)).booleanValue();
    }

    public void setVip(boolean z) {
        this.$proxy.set(VIP, Boolean.valueOf(z));
    }

    @Override // com.mimikko.user.beans.models.User
    public String getPhonenum() {
        return (String) this.$proxy.c(PHONENUM);
    }

    public void setPhonenum(String str) {
        this.$proxy.set(PHONENUM, str);
    }

    @Override // com.mimikko.user.beans.models.User
    public boolean isSigned() {
        return ((Boolean) this.$proxy.c(SIGNED)).booleanValue();
    }

    public void setSigned(boolean z) {
        this.$proxy.set(SIGNED, Boolean.valueOf(z));
    }

    @Override // com.mimikko.user.beans.models.User
    public String getWxOpenid() {
        return (String) this.$proxy.c(WX_OPENID);
    }

    public void setWxOpenid(String str) {
        this.$proxy.set(WX_OPENID, str);
    }

    @Override // com.mimikko.user.beans.models.User
    public String getToken() {
        return (String) this.$proxy.c(TOKEN);
    }

    public void setToken(String str) {
        this.$proxy.set(TOKEN, str);
    }

    @Override // com.mimikko.user.beans.models.User
    public boolean isModifyUserName() {
        return ((Boolean) this.$proxy.c(MODIFY_USER_NAME)).booleanValue();
    }

    public void setModifyUserName(boolean z) {
        this.$proxy.set(MODIFY_USER_NAME, Boolean.valueOf(z));
    }

    public boolean equals(Object obj) {
        return (obj instanceof UserEntity) && ((UserEntity) obj).$proxy.equals(this.$proxy);
    }

    public int hashCode() {
        return this.$proxy.hashCode();
    }

    public String toString() {
        return this.$proxy.toString();
    }
}
