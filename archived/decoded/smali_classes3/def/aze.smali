.class public Ldef/aze;
.super Ldef/azc;
.source "FullScreenWidgetBindView.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private ctr:Ldef/azg;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    const-class v0, Ldef/aze;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/aze;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/CellLayout;Lcom/mimikko/mimikkoui/launcher3/customization/a;Ljava/lang/String;Ljava/lang/String;JI)V
    .locals 0

    .line 21
    invoke-direct/range {p0 .. p7}, Ldef/azc;-><init>(Lcom/android/launcher3/CellLayout;Lcom/mimikko/mimikkoui/launcher3/customization/a;Ljava/lang/String;Ljava/lang/String;JI)V

    .line 22
    invoke-direct {p0}, Ldef/aze;->amj()Ldef/azg;

    move-result-object p1

    iput-object p1, p0, Ldef/aze;->ctr:Ldef/azg;

    return-void
.end method

.method private amj()Ldef/azg;
    .locals 2

    const-string v0, "com.mimikko.mimikkoui.servant_service.ServantUIService"

    .line 26
    iget-object v1, p0, Ldef/aze;->ctk:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 27
    new-instance v0, Ldef/azi;

    iget-object v1, p0, Ldef/aze;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-direct {v0, v1}, Ldef/azi;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V

    iput-object v0, p0, Ldef/aze;->ctr:Ldef/azg;

    goto :goto_0

    .line 29
    :cond_0
    new-instance v0, Ldef/azj;

    iget-object v1, p0, Ldef/aze;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    invoke-direct {v0, v1}, Ldef/azj;-><init>(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V

    iput-object v0, p0, Ldef/aze;->ctr:Ldef/azg;

    .line 31
    :goto_0
    iget-object v0, p0, Ldef/aze;->ctr:Ldef/azg;

    return-object v0
.end method


# virtual methods
.method protected D(FF)V
    .locals 1

    .line 41
    iget-object v0, p0, Ldef/aze;->ctr:Ldef/azg;

    invoke-virtual {v0, p1, p2}, Ldef/azg;->D(FF)V

    return-void
.end method

.method protected ame()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onAttachedToWindow()V
    .locals 1

    .line 76
    iget-object v0, p0, Ldef/aze;->ctr:Ldef/azg;

    invoke-virtual {v0}, Ldef/azg;->onAttachedToWindow()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 71
    iget-object v0, p0, Ldef/aze;->ctr:Ldef/azg;

    invoke-virtual {v0}, Ldef/azg;->onDestroy()V

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 1

    .line 81
    iget-object v0, p0, Ldef/aze;->ctr:Ldef/azg;

    invoke-virtual {v0}, Ldef/azg;->onDetachedFromWindow()V

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 61
    iget-object v0, p0, Ldef/aze;->ctr:Ldef/azg;

    invoke-virtual {v0}, Ldef/azg;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 51
    iget-boolean v0, p0, Ldef/aze;->mV:Z

    if-nez v0, :cond_0

    .line 52
    iget-object v0, p0, Ldef/aze;->ctr:Ldef/azg;

    iget-object v1, p0, Ldef/aze;->ctg:Lcom/android/launcher3/CellLayout;

    invoke-virtual {v0, v1}, Ldef/azg;->j(Lcom/android/launcher3/CellLayout;)V

    const/4 v0, 0x1

    .line 53
    iput-boolean v0, p0, Ldef/aze;->mV:Z

    goto :goto_0

    .line 55
    :cond_0
    iget-object v0, p0, Ldef/aze;->ctr:Ldef/azg;

    invoke-virtual {v0}, Ldef/azg;->onResume()V

    :goto_0
    return-void
.end method

.method public onStart()V
    .locals 0

    return-void
.end method

.method public onStop()V
    .locals 0

    return-void
.end method

.method public setDefault()V
    .locals 1

    .line 86
    invoke-super {p0}, Ldef/azc;->setDefault()V

    .line 87
    iget-object v0, p0, Ldef/aze;->ctr:Ldef/azg;

    invoke-virtual {v0}, Ldef/azg;->setDefault()V

    return-void
.end method
