.class public Ldef/ana;
.super Ljava/lang/Object;
.source "FileDownloadMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ana$a;
    }
.end annotation


# static fields
.field private static bwa:Ldef/ana$a;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static SL()V
    .locals 1

    const/4 v0, 0x0

    .line 35
    sput-object v0, Ldef/ana;->bwa:Ldef/ana$a;

    return-void
.end method

.method public static SM()Ldef/ana$a;
    .locals 1

    .line 39
    sget-object v0, Ldef/ana;->bwa:Ldef/ana$a;

    return-object v0
.end method

.method public static a(Ldef/ana$a;)V
    .locals 0

    .line 31
    sput-object p0, Ldef/ana;->bwa:Ldef/ana$a;

    return-void
.end method

.method public static isValid()Z
    .locals 1

    .line 43
    invoke-static {}, Ldef/ana;->SM()Ldef/ana$a;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
