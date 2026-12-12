.class final Ldef/im$a$1;
.super Ljava/lang/Object;
.source "DoubleFunction.java"

# interfaces
.implements Ldef/im;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/im$a;->a(Ldef/jv;Ljava/lang/Object;)Ldef/im;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/im<",
        "TR;>;"
    }
.end annotation


# instance fields
.field final synthetic aro:Ldef/jv;

.field final synthetic arp:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ldef/jv;Ljava/lang/Object;)V
    .locals 0

    .line 54
    iput-object p1, p0, Ldef/im$a$1;->aro:Ldef/jv;

    iput-object p2, p0, Ldef/im$a$1;->arp:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(D)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(D)TR;"
        }
    .end annotation

    .line 59
    :try_start_0
    iget-object v0, p0, Ldef/im$a$1;->aro:Ldef/jv;

    invoke-interface {v0, p1, p2}, Ldef/jv;->apply(D)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 61
    :catch_0
    iget-object p1, p0, Ldef/im$a$1;->arp:Ljava/lang/Object;

    return-object p1
.end method
