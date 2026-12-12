.class Lio/requery/query/d$1;
.super Ljava/lang/Object;
.source "BaseResult.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/query/d;->stream()Ljava/util/stream/Stream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic dFP:Lio/requery/util/d;

.field final synthetic dFQ:Lio/requery/query/d;


# direct methods
.method constructor <init>(Lio/requery/query/d;Lio/requery/util/d;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lio/requery/query/d$1;->dFQ:Lio/requery/query/d;

    iput-object p2, p0, Lio/requery/query/d$1;->dFP:Lio/requery/util/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 135
    iget-object v0, p0, Lio/requery/query/d$1;->dFP:Lio/requery/util/d;

    invoke-interface {v0}, Lio/requery/util/d;->close()V

    return-void
.end method
