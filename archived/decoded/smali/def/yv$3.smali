.class Ldef/yv$3;
.super Ljava/lang/Object;
.source "RealPreference.java"

# interfaces
.implements Lio/reactivex/functions/Consumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/yv;->GK()Lio/reactivex/functions/Consumer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lio/reactivex/functions/Consumer<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic aRN:Ldef/yv;


# direct methods
.method constructor <init>(Ldef/yv;)V
    .locals 0

    .line 77
    iput-object p1, p0, Ldef/yv$3;->aRN:Ldef/yv;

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

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 79
    iget-object v0, p0, Ldef/yv$3;->aRN:Ldef/yv;

    invoke-virtual {v0, p1}, Ldef/yv;->set(Ljava/lang/Object;)V

    return-void
.end method
