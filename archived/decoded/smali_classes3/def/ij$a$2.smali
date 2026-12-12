.class final Ldef/ij$a$2;
.super Ljava/lang/Object;
.source "Consumer.java"

# interfaces
.implements Ldef/ij;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ij$a;->a(Ldef/jt;Ldef/ij;)Ldef/ij;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/ij<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic ari:Ldef/jt;

.field final synthetic arj:Ldef/ij;


# direct methods
.method constructor <init>(Ldef/jt;Ldef/ij;)V
    .locals 0

    .line 72
    iput-object p1, p0, Ldef/ij$a$2;->ari:Ldef/jt;

    iput-object p2, p0, Ldef/ij$a$2;->arj:Ldef/ij;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 76
    iget-object v0, p0, Ldef/ij$a$2;->ari:Ldef/jt;

    invoke-static {v0}, Ldef/hu;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    :try_start_0
    iget-object v0, p0, Ldef/ij$a$2;->ari:Ldef/jt;

    invoke-interface {v0, p1}, Ldef/jt;->accept(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 80
    :catch_0
    iget-object v0, p0, Ldef/ij$a$2;->arj:Ldef/ij;

    if-eqz v0, :cond_0

    .line 81
    iget-object v0, p0, Ldef/ij$a$2;->arj:Ldef/ij;

    invoke-interface {v0, p1}, Ldef/ij;->accept(Ljava/lang/Object;)V

    :cond_0
    :goto_0
    return-void
.end method
