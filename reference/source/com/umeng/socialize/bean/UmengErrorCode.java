package com.umeng.socialize.bean;

import com.mimikko.mimikkoui.task.f;

/* loaded from: classes2.dex */
public enum UmengErrorCode {
    UnKnowCode(2000),
    AuthorizeFailed(2002),
    ShareFailed(f.cPh),
    RequestForUserProfileFailed(f.cPi),
    ShareDataNil(f.cPi),
    ShareDataTypeIllegal(f.cPi),
    NotInstall(f.cPm);

    private final int a;

    UmengErrorCode(int i) {
        this.a = i;
    }

    public String getMessage() {
        if (this == UnKnowCode) {
            return a() + "未知错误----";
        }
        if (this == AuthorizeFailed) {
            return a() + "授权失败----";
        }
        if (this == ShareFailed) {
            return a() + "分享失败----";
        }
        if (this == RequestForUserProfileFailed) {
            return a() + "获取用户资料失败----";
        }
        if (this == ShareDataNil) {
            return a() + "分享内容为空";
        }
        if (this == ShareDataTypeIllegal) {
            return a() + "分享内容不合法----";
        }
        if (this != NotInstall) {
            return "unkonw";
        }
        return a() + "没有安装应用";
    }

    private String a() {
        return "错误码：" + this.a + " 错误信息：";
    }
}
