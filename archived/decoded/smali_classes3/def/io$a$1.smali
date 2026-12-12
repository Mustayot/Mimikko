.class final Ldef/io$a$1;
.super Ljava/lang/Object;
.source "DoubleSupplier.java"

# interfaces
.implements Ldef/io;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/io$a;->a(Ldef/jx;D)Ldef/io;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic aru:Ldef/jx;

.field final synthetic arv:D


# direct methods
.method constructor <init>(Ldef/jx;D)V
    .locals 0

    .line 48
    iput-object p1, p0, Ldef/io$a$1;->aru:Ldef/jx;

    iput-wide p2, p0, Ldef/io$a$1;->arv:D

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAsDouble()D
    .locals 2

    .line 53
    :try_start_0
    iget-object v0, p0, Ldef/io$a$1;->aru:Ldef/jx;

    invoke-interface {v0}, Ldef/jx;->getAsDouble()D

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    .line 55
    :catch_0
    iget-wide v0, p0, Ldef/io$a$1;->arv:D

    return-wide v0
.end method
