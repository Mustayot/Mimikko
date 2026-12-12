.class public final Ldef/my$a;
.super Ljava/lang/Object;
.source "DiskCacheAdapter.java"

# interfaces
.implements Ldef/mx$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/my;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public yn()Ldef/mx;
    .locals 1

    .line 37
    new-instance v0, Ldef/my;

    invoke-direct {v0}, Ldef/my;-><init>()V

    return-object v0
.end method
