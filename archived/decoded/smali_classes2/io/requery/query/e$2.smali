.class Lio/requery/query/e$2;
.super Ljava/lang/Object;
.source "BaseScalar.java"

# interfaces
.implements Ldef/btu;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/requery/query/e;->aHL()Ldef/btu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ldef/btu<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic dFS:Lio/requery/query/e;


# direct methods
.method constructor <init>(Lio/requery/query/e;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lio/requery/query/e$2;->dFS:Lio/requery/query/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lio/requery/query/e$2;->dFS:Lio/requery/query/e;

    invoke-virtual {v0}, Lio/requery/query/e;->value()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
