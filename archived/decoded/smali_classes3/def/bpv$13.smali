.class Ldef/bpv$13;
.super Ljava/lang/Object;
.source "CompletableEntityStore.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bpv;->c(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/util/concurrent/CompletionStage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final synthetic dEb:Ljava/lang/Object;

.field final synthetic dEc:Ldef/bpv;

.field final synthetic dEd:[Lio/requery/meta/a;


# direct methods
.method constructor <init>(Ldef/bpv;Ljava/lang/Object;[Lio/requery/meta/a;)V
    .locals 0

    .line 124
    iput-object p1, p0, Ldef/bpv$13;->dEc:Ldef/bpv;

    iput-object p2, p0, Ldef/bpv$13;->dEb:Ljava/lang/Object;

    iput-object p3, p0, Ldef/bpv$13;->dEd:[Lio/requery/meta/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 127
    iget-object v0, p0, Ldef/bpv$13;->dEc:Ldef/bpv;

    invoke-static {v0}, Ldef/bpv;->a(Ldef/bpv;)Lio/requery/a;

    move-result-object v0

    iget-object v1, p0, Ldef/bpv$13;->dEb:Ljava/lang/Object;

    iget-object v2, p0, Ldef/bpv$13;->dEd:[Lio/requery/meta/a;

    invoke-interface {v0, v1, v2}, Lio/requery/a;->a(Ljava/lang/Object;[Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
