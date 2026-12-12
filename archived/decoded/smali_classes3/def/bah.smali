.class public Ldef/bah;
.super Ldef/zk;
.source "CustomPinyinDict.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Ldef/zk;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected Ha()Ljava/lang/String;
    .locals 1

    const-string v0, "pinyin_dict.txt"

    return-object v0
.end method
