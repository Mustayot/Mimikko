.class final Ldef/iv$a$2;
.super Ljava/lang/Object;
.source "IndexedConsumer.java"

# interfaces
.implements Ldef/iv;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/iv$a;->a(Ldef/iz;Ldef/ij;)Ldef/iv;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/iv<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic arh:Ldef/ij;

.field final synthetic arz:Ldef/iz;


# direct methods
.method constructor <init>(Ldef/iz;Ldef/ij;)V
    .locals 0

    .line 64
    iput-object p1, p0, Ldef/iv$a$2;->arz:Ldef/iz;

    iput-object p2, p0, Ldef/iv$a$2;->arh:Ldef/ij;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public d(ILjava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    .line 68
    iget-object v0, p0, Ldef/iv$a$2;->arz:Ldef/iz;

    if-eqz v0, :cond_0

    .line 69
    iget-object v0, p0, Ldef/iv$a$2;->arz:Ldef/iz;

    invoke-interface {v0, p1}, Ldef/iz;->accept(I)V

    .line 71
    :cond_0
    iget-object p1, p0, Ldef/iv$a$2;->arh:Ldef/ij;

    if-eqz p1, :cond_1

    .line 72
    iget-object p1, p0, Ldef/iv$a$2;->arh:Ldef/ij;

    invoke-interface {p1, p2}, Ldef/ij;->accept(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method
