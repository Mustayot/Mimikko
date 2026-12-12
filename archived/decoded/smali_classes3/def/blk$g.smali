.class public Ldef/blk$g;
.super Ljava/lang/Object;
.source "DailySuggestionModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/blk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "g"
.end annotation


# instance fields
.field private drH:Ljava/lang/String;

.field private drI:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 435
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .locals 1

    .line 445
    iget-object v0, p0, Ldef/blk$g;->drH:Ljava/lang/String;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 453
    iget-object v0, p0, Ldef/blk$g;->drI:Ljava/lang/String;

    return-object v0
.end method

.method public setKey(Ljava/lang/String;)V
    .locals 0

    .line 449
    iput-object p1, p0, Ldef/blk$g;->drH:Ljava/lang/String;

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 0

    .line 457
    iput-object p1, p0, Ldef/blk$g;->drI:Ljava/lang/String;

    return-void
.end method
