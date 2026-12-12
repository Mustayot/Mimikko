.class public abstract Ldef/azc;
.super Ljava/lang/Object;
.source "BaseFullScreenWidget.java"

# interfaces
.implements Lcom/mimikko/mimikkoui/launcher3/customization/workspace/b;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field protected ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

.field protected clB:I

.field protected context:Landroid/content/Context;

.field protected ctg:Lcom/android/launcher3/CellLayout;

.field protected final cth:F

.field protected final cti:F

.field protected ctj:Z

.field protected ctk:Ljava/lang/String;

.field protected mV:Z

.field protected packageName:Ljava/lang/String;

.field protected screenIndex:I

.field protected tG:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    const-class v0, Ldef/azc;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldef/azc;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/android/launcher3/CellLayout;Lcom/mimikko/mimikkoui/launcher3/customization/a;Ljava/lang/String;Ljava/lang/String;JI)V
    .locals 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Ldef/azc;->mV:Z

    const/high16 v1, 0x3fc00000    # 1.5f

    .line 33
    iput v1, p0, Ldef/azc;->cth:F

    const v1, 0x3e4ccccd    # 0.2f

    .line 37
    iput v1, p0, Ldef/azc;->cti:F

    .line 41
    iput-boolean v0, p0, Ldef/azc;->ctj:Z

    .line 51
    invoke-virtual {p1}, Lcom/android/launcher3/CellLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ldef/azc;->context:Landroid/content/Context;

    .line 52
    iput-object p1, p0, Ldef/azc;->ctg:Lcom/android/launcher3/CellLayout;

    .line 53
    iput-object p2, p0, Ldef/azc;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 54
    iput-object p3, p0, Ldef/azc;->packageName:Ljava/lang/String;

    .line 55
    iput-object p4, p0, Ldef/azc;->ctk:Ljava/lang/String;

    .line 56
    iget-object p1, p0, Ldef/azc;->context:Landroid/content/Context;

    invoke-static {p1}, Ldef/bhk;->gl(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Ldef/azc;->clB:I

    .line 57
    iput p7, p0, Ldef/azc;->screenIndex:I

    .line 58
    iput-wide p5, p0, Ldef/azc;->tG:J

    .line 60
    iget-object p1, p0, Ldef/azc;->ctg:Lcom/android/launcher3/CellLayout;

    invoke-virtual {p1, p4}, Lcom/android/launcher3/CellLayout;->setBindFullScreenWidgetAction(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public B(Landroid/view/MotionEvent;)V
    .locals 0

    return-void
.end method

.method protected abstract D(FF)V
.end method

.method protected abstract ame()Z
.end method

.method public amf()Ljava/lang/String;
    .locals 1

    .line 139
    iget-object v0, p0, Ldef/azc;->ctk:Ljava/lang/String;

    return-object v0
.end method

.method public amg()Lcom/mimikko/mimikkoui/launcher3/customization/a;
    .locals 1

    .line 147
    iget-object v0, p0, Ldef/azc;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    return-object v0
.end method

.method public amh()J
    .locals 2

    .line 155
    iget-wide v0, p0, Ldef/azc;->tG:J

    return-wide v0
.end method

.method public ami()Lcom/android/launcher3/CellLayout;
    .locals 1

    .line 159
    iget-object v0, p0, Ldef/azc;->ctg:Lcom/android/launcher3/CellLayout;

    return-object v0
.end method

.method protected bd(F)V
    .locals 2

    .line 107
    iget v0, p0, Ldef/azc;->clB:I

    neg-int v0, v0

    int-to-float v0, v0

    const v1, 0x3e4ccccd    # 0.2f

    mul-float v0, v0, v1

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    iget v0, p0, Ldef/azc;->clB:I

    int-to-float v0, v0

    mul-float v0, v0, v1

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    iget-boolean v0, p0, Ldef/azc;->ctj:Z

    if-nez v0, :cond_0

    .line 110
    sget-object p1, Ldef/azc;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "in serviceAction:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ldef/azc;->ctk:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    .line 111
    iput-boolean p1, p0, Ldef/azc;->ctj:Z

    .line 112
    invoke-static {}, Lcom/mimikko/common/utils/eventbus/a;->XT()Lcom/mimikko/common/utils/eventbus/a;

    move-result-object p1

    const v0, 0x30012

    iget-object v1, p0, Ldef/azc;->ctk:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lcom/mimikko/common/utils/eventbus/a;->h(ILjava/lang/Object;)V

    goto :goto_0

    .line 113
    :cond_0
    iget v0, p0, Ldef/azc;->clB:I

    neg-int v0, v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    cmpg-float v0, p1, v0

    if-lez v0, :cond_1

    iget v0, p0, Ldef/azc;->clB:I

    int-to-float v0, v0

    mul-float v0, v0, v1

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_2

    :cond_1
    const/4 p1, 0x0

    .line 115
    iput-boolean p1, p0, Ldef/azc;->ctj:Z

    :cond_2
    :goto_0
    return-void
.end method

.method public bv(II)V
    .locals 1

    .line 65
    invoke-virtual {p0}, Ldef/azc;->ame()Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    :cond_0
    int-to-float p1, p1

    .line 70
    iget-object p2, p0, Ldef/azc;->ctg:Lcom/android/launcher3/CellLayout;

    iget v0, p0, Ldef/azc;->clB:I

    invoke-virtual {p2, v0}, Lcom/android/launcher3/CellLayout;->P(I)F

    move-result p2

    sub-float/2addr p1, p2

    .line 72
    iget p2, p0, Ldef/azc;->clB:I

    neg-int p2, p2

    int-to-float p2, p2

    const/high16 v0, 0x3fc00000    # 1.5f

    mul-float p2, p2, v0

    cmpg-float p2, p1, p2

    if-ltz p2, :cond_2

    iget p2, p0, Ldef/azc;->clB:I

    int-to-float p2, p2

    mul-float p2, p2, v0

    cmpl-float p2, p1, p2

    if-lez p2, :cond_1

    goto :goto_0

    .line 77
    :cond_1
    invoke-virtual {p0, p1}, Ldef/azc;->bd(F)V

    const/4 p2, 0x0

    .line 79
    invoke-virtual {p0, p1, p2}, Ldef/azc;->D(FF)V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 120
    iput-object v0, p0, Ldef/azc;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    .line 121
    iput-object v0, p0, Ldef/azc;->ctg:Lcom/android/launcher3/CellLayout;

    .line 122
    iput-object v0, p0, Ldef/azc;->context:Landroid/content/Context;

    return-void
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    .line 151
    iget-object v0, p0, Ldef/azc;->packageName:Ljava/lang/String;

    return-object v0
.end method

.method public getScreenIndex()I
    .locals 1

    .line 143
    iget v0, p0, Ldef/azc;->screenIndex:I

    return v0
.end method

.method public kq()V
    .locals 0

    return-void
.end method

.method public kr()V
    .locals 0

    return-void
.end method

.method public abstract onAttachedToWindow()V
.end method

.method public abstract onDestroy()V
.end method

.method public abstract onDetachedFromWindow()V
.end method

.method public abstract onPause()V
.end method

.method public abstract onResume()V
.end method

.method public abstract onStart()V
.end method

.method public abstract onStop()V
.end method

.method public setDefault()V
    .locals 0

    return-void
.end method
