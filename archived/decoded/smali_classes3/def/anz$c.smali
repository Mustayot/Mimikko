.class public Ldef/anz$c;
.super Ljava/lang/Object;
.source "NoDatabaseImpl.java"

# interfaces
.implements Ldef/apb$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/anz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 236
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public TF()Ldef/any;
    .locals 1

    .line 240
    new-instance v0, Ldef/anz;

    invoke-direct {v0}, Ldef/anz;-><init>()V

    return-object v0
.end method
