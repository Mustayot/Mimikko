.class final Ldef/jk$a$1;
.super Ljava/lang/Object;
.source "LongSupplier.java"

# interfaces
.implements Ldef/jk;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/jk$a;->a(Ldef/kg;J)Ldef/jk;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic arS:Ldef/kg;

.field final synthetic arT:J


# direct methods
.method constructor <init>(Ldef/kg;J)V
    .locals 0

    .line 48
    iput-object p1, p0, Ldef/jk$a$1;->arS:Ldef/kg;

    iput-wide p2, p0, Ldef/jk$a$1;->arT:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAsLong()J
    .locals 2

    .line 53
    :try_start_0
    iget-object v0, p0, Ldef/jk$a$1;->arS:Ldef/kg;

    invoke-interface {v0}, Ldef/kg;->getAsLong()J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    .line 55
    :catch_0
    iget-wide v0, p0, Ldef/jk$a$1;->arT:J

    return-wide v0
.end method
