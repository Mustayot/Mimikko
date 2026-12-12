.class public Lcom/mimikko/mimikkoui/eyeshield/EyeShieldProviderImpl;
.super Ljava/lang/Object;
.source "EyeShieldProviderImpl.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/providers/IEyeShieldProvider;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public aG(Landroid/content/Context;)Ljava/lang/String;
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 24
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_label:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public abR()Ljava/lang/String;
    .locals 1

    const-string v0, "/eys_shield/settings"

    return-object v0
.end method

.method public dH(Landroid/content/Context;)Ljava/lang/String;
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 29
    sget v0, Lcom/mimikko/mimikkoui/eyeshield/d$m;->eyes_shield_summary:I

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public enable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
