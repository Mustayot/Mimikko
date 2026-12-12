.class final Ldef/ij$a$1;
.super Ljava/lang/Object;
.source "Consumer.java"

# interfaces
.implements Ldef/ij;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/ij$a;->a(Ldef/ij;Ldef/ij;)Ldef/ij;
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
.field final synthetic arg:Ldef/ij;

.field final synthetic arh:Ldef/ij;


# direct methods
.method constructor <init>(Ldef/ij;Ldef/ij;)V
    .locals 0

    .line 37
    iput-object p1, p0, Ldef/ij$a$1;->arg:Ldef/ij;

    iput-object p2, p0, Ldef/ij$a$1;->arh:Ldef/ij;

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

    .line 40
    iget-object v0, p0, Ldef/ij$a$1;->arg:Ldef/ij;

    invoke-interface {v0, p1}, Ldef/ij;->accept(Ljava/lang/Object;)V

    .line 41
    iget-object v0, p0, Ldef/ij$a$1;->arh:Ldef/ij;

    invoke-interface {v0, p1}, Ldef/ij;->accept(Ljava/lang/Object;)V

    return-void
.end method
