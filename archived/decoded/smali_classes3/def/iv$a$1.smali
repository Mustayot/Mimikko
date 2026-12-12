.class final Ldef/iv$a$1;
.super Ljava/lang/Object;
.source "IndexedConsumer.java"

# interfaces
.implements Ldef/iv;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/iv$a;->g(Ldef/ij;)Ldef/iv;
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
.field final synthetic ary:Ldef/ij;


# direct methods
.method constructor <init>(Ldef/ij;)V
    .locals 0

    .line 37
    iput-object p1, p0, Ldef/iv$a$1;->ary:Ldef/ij;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public d(ILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    .line 41
    iget-object p1, p0, Ldef/iv$a$1;->ary:Ldef/ij;

    invoke-interface {p1, p2}, Ldef/ij;->accept(Ljava/lang/Object;)V

    return-void
.end method
