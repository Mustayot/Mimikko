.class final Ldef/ji$a$1;
.super Ljava/lang/Object;
.source "LongFunction.java"

# interfaces
.implements Ldef/ji;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ji$a;->a(Ldef/ke;Ljava/lang/Object;)Ldef/ji;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ji<",
        "TR;>;"
    }
.end annotation


# instance fields
.field final synthetic arO:Ldef/ke;

.field final synthetic arp:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ldef/ke;Ljava/lang/Object;)V
    .locals 0

    .line 54
    iput-object p1, p0, Ldef/ji$a$1;->arO:Ldef/ke;

    iput-object p2, p0, Ldef/ji$a$1;->arp:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(J)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TR;"
        }
    .end annotation

    .line 59
    :try_start_0
    iget-object v0, p0, Ldef/ji$a$1;->arO:Ldef/ke;

    invoke-interface {v0, p1, p2}, Ldef/ke;->apply(J)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 61
    :catch_0
    iget-object p1, p0, Ldef/ji$a$1;->arp:Ljava/lang/Object;

    return-object p1
.end method
