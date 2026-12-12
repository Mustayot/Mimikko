.class public Lcom/mimikko/user/beans/VipReward;
.super Ljava/lang/Object;
.source "VipReward.java"


# instance fields
.field private desc:Ljava/lang/String;

.field private icon:I
    .annotation build Landroid/support/annotation/DrawableRes;
    .end annotation
.end field

.field private resignTime:Ljava/lang/String;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput-object p1, p0, Lcom/mimikko/user/beans/VipReward;->title:Ljava/lang/String;

    .line 18
    iput-object p2, p0, Lcom/mimikko/user/beans/VipReward;->desc:Ljava/lang/String;

    .line 19
    iput p3, p0, Lcom/mimikko/user/beans/VipReward;->icon:I

    return-void
.end method


# virtual methods
.method public getDesc()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/mimikko/user/beans/VipReward;->desc:Ljava/lang/String;

    return-object v0
.end method

.method public getIcon()I
    .locals 1

    .line 39
    iget v0, p0, Lcom/mimikko/user/beans/VipReward;->icon:I

    return v0
.end method

.method public getResignTime()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/mimikko/user/beans/VipReward;->resignTime:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mimikko/user/beans/VipReward;->resignTime:Ljava/lang/String;

    :goto_0
    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/mimikko/user/beans/VipReward;->title:Ljava/lang/String;

    return-object v0
.end method

.method public setDesc(Ljava/lang/String;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/mimikko/user/beans/VipReward;->desc:Ljava/lang/String;

    return-void
.end method

.method public setIcon(I)V
    .locals 0

    .line 43
    iput p1, p0, Lcom/mimikko/user/beans/VipReward;->icon:I

    return-void
.end method

.method public setResignTime(Ljava/lang/String;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/mimikko/user/beans/VipReward;->resignTime:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/mimikko/user/beans/VipReward;->title:Ljava/lang/String;

    return-void
.end method
