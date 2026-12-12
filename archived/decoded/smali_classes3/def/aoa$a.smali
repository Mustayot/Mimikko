.class public Ldef/aoa$a;
.super Ljava/lang/Object;
.source "RemitDatabase.java"

# interfaces
.implements Ldef/apb$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aoa;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public TF()Ldef/any;
    .locals 1

    .line 259
    new-instance v0, Ldef/aoa;

    invoke-direct {v0}, Ldef/aoa;-><init>()V

    return-object v0
.end method
