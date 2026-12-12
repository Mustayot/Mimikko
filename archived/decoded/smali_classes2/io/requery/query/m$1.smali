.class Lio/requery/query/m$1;
.super Ldef/bqo;
.source "FieldExpression.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/query/m;->mu(Ljava/lang/String;)Ldef/bqo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bqo<",
        "TV;>;"
    }
.end annotation


# instance fields
.field final synthetic dFU:Lio/requery/query/m;


# direct methods
.method constructor <init>(Lio/requery/query/m;Ljava/lang/String;Ljava/lang/Class;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lio/requery/query/m$1;->dFU:Lio/requery/query/m;

    invoke-direct {p0, p2, p3}, Ldef/bqo;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public aIf()[Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x1

    .line 147
    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lio/requery/query/m$1;->dFU:Lio/requery/query/m;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    return-object v0
.end method
