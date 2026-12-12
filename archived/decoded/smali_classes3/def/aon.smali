.class public Ldef/aon;
.super Ldef/aol;
.source "FileDownloadNetworkPolicyException.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "Only allows downloading this task on the wifi network type"

    .line 29
    invoke-direct {p0, v0}, Ldef/aol;-><init>(Ljava/lang/String;)V

    return-void
.end method
