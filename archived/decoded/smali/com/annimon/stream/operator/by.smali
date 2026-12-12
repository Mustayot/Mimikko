.class public Lcom/annimon/stream/operator/by;
.super Ldef/kv;
.source "ObjGenerate.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ldef/kv<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final apW:Ldef/js;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/js<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/js;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/js<",
            "TT;>;)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0}, Ldef/kv;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/annimon/stream/operator/by;->apW:Ldef/js;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public vx()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 21
    iget-object v0, p0, Lcom/annimon/stream/operator/by;->apW:Ldef/js;

    invoke-interface {v0}, Ldef/js;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
