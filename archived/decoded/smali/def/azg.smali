.class public abstract Ldef/azg;
.super Ljava/lang/Object;
.source "BaseBindViewProxy.java"


# instance fields
.field protected ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

.field protected mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/mimikko/mimikkoui/launcher3/customization/a;)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    invoke-interface {p1}, Lcom/mimikko/mimikkoui/launcher3/customization/a;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iput-object v0, p0, Ldef/azg;->mContext:Landroid/content/Context;

    .line 21
    iput-object p1, p0, Ldef/azg;->ckN:Lcom/mimikko/mimikkoui/launcher3/customization/a;

    return-void
.end method


# virtual methods
.method public abstract D(FF)V
.end method

.method public abstract j(Lcom/android/launcher3/CellLayout;)V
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
