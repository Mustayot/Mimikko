.class public abstract Ldef/alh;
.super Ldef/alc;
.source "SeekBarStopChangeEvent.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ldef/alc;-><init>()V

    return-void
.end method

.method public static f(Landroid/widget/SeekBar;)Ldef/alh;
    .locals 1
    .param p0    # Landroid/widget/SeekBar;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 12
    new-instance v0, Ldef/ajy;

    invoke-direct {v0, p0}, Ldef/ajy;-><init>(Landroid/widget/SeekBar;)V

    return-object v0
.end method
