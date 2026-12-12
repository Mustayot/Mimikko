.class public abstract Ldef/alf;
.super Ldef/alc;
.source "SeekBarProgressChangeEvent.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ldef/alc;-><init>()V

    return-void
.end method

.method public static a(Landroid/widget/SeekBar;IZ)Ldef/alf;
    .locals 1
    .param p0    # Landroid/widget/SeekBar;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/CheckResult;
    .end annotation

    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 13
    new-instance v0, Ldef/ajw;

    invoke-direct {v0, p0, p1, p2}, Ldef/ajw;-><init>(Landroid/widget/SeekBar;IZ)V

    return-object v0
.end method


# virtual methods
.method public abstract Ph()Z
.end method

.method public abstract Pm()I
.end method
