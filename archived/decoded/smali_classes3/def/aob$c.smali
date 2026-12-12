.class public Ldef/aob$c;
.super Ljava/lang/Object;
.source "SqliteDatabaseImpl.java"

# interfaces
.implements Ldef/apb$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/aob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 421
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public TF()Ldef/any;
    .locals 1

    .line 425
    new-instance v0, Ldef/aob;

    invoke-direct {v0}, Ldef/aob;-><init>()V

    return-object v0
.end method
