.class public abstract Ldef/alw;
.super Ljava/lang/Object;
.source "MediaRender.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/alw$a;
    }
.end annotation


# instance fields
.field protected brn:Z

.field protected bro:Ldef/alw$a;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract Qk()V
.end method

.method public abstract Ql()Landroid/view/View;
.end method

.method public abstract Qm()Z
.end method

.method public Qn()Z
    .locals 1

    .line 48
    iget-boolean v0, p0, Ldef/alw;->brn:Z

    return v0
.end method

.method public abstract a(Landroid/media/MediaPlayer;)V
.end method

.method public a(Ldef/alw$a;)V
    .locals 0

    .line 52
    iput-object p1, p0, Ldef/alw;->bro:Ldef/alw$a;

    return-void
.end method

.method public abstract b(Landroid/media/MediaPlayer;)V
.end method
