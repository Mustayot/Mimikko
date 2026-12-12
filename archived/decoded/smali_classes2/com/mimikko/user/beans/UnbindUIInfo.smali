.class public Lcom/mimikko/user/beans/UnbindUIInfo;
.super Ljava/lang/Object;
.source "UnbindUIInfo.java"


# static fields
.field public static final UNBIND_TYPE_EMAIL:I = 0x1

.field public static final UNBIND_TYPE_PHONE:I = 0x0

.field public static final UNBIND_TYPE_QQ:I = 0x2

.field public static final UNBIND_TYPE_WX:I = 0x3


# instance fields
.field private successToastRes:I
    .annotation build Landroid/support/annotation/StringRes;
    .end annotation
.end field

.field private titleRes:I
    .annotation build Landroid/support/annotation/StringRes;
    .end annotation
.end field

.field private type:I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 23
    iput v0, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->type:I

    .line 26
    sget-object v0, Lcom/mimikko/user/enums/VerifyType;->PHONE:Lcom/mimikko/user/enums/VerifyType;

    invoke-virtual {v0}, Lcom/mimikko/user/enums/VerifyType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 27
    iput p1, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->type:I

    .line 28
    sget p1, Lcom/mimikko/user/b$q;->app_unbind_phone:I

    iput p1, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->titleRes:I

    .line 29
    sget p1, Lcom/mimikko/user/b$q;->unbind_phone_success:I

    iput p1, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->successToastRes:I

    goto :goto_0

    .line 30
    :cond_0
    sget-object v0, Lcom/mimikko/user/enums/VerifyType;->EMAIL:Lcom/mimikko/user/enums/VerifyType;

    invoke-virtual {v0}, Lcom/mimikko/user/enums/VerifyType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    .line 31
    iput p1, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->type:I

    .line 32
    sget p1, Lcom/mimikko/user/b$q;->app_unbind_email:I

    iput p1, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->titleRes:I

    .line 33
    sget p1, Lcom/mimikko/user/b$q;->unbind_email_success:I

    iput p1, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->successToastRes:I

    goto :goto_0

    .line 34
    :cond_1
    sget-object v0, Lcom/mimikko/user/enums/AuthType;->QQ:Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v0}, Lcom/mimikko/user/enums/AuthType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p1, 0x2

    .line 35
    iput p1, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->type:I

    .line 36
    sget p1, Lcom/mimikko/user/b$q;->app_unbind_qq:I

    iput p1, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->titleRes:I

    .line 37
    sget p1, Lcom/mimikko/user/b$q;->unbind_qq_success:I

    iput p1, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->successToastRes:I

    goto :goto_0

    .line 38
    :cond_2
    sget-object v0, Lcom/mimikko/user/enums/AuthType;->WEIXIN:Lcom/mimikko/user/enums/AuthType;

    invoke-virtual {v0}, Lcom/mimikko/user/enums/AuthType;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x3

    .line 39
    iput p1, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->type:I

    .line 40
    sget p1, Lcom/mimikko/user/b$q;->app_unbind_wx:I

    iput p1, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->titleRes:I

    .line 41
    sget p1, Lcom/mimikko/user/b$q;->unbind_wx_success:I

    iput p1, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->successToastRes:I

    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method public getSuccessToastRes()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->successToastRes:I

    return v0
.end method

.method public getTitleRes()I
    .locals 1

    .line 46
    iget v0, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->titleRes:I

    return v0
.end method

.method public getType()I
    .locals 1

    .line 54
    iget v0, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->type:I

    return v0
.end method

.method public isValid()Z
    .locals 1

    .line 58
    iget v0, p0, Lcom/mimikko/user/beans/UnbindUIInfo;->type:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
