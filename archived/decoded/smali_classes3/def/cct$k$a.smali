.class final Ldef/cct$k$a;
.super Ldef/bzt;
.source "_Sequences.kt"

# interfaces
.implements Ldef/bxp;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/cct$k;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldef/bzt;",
        "Ldef/bxp<",
        "TT;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/s;
    aMA = {
        0x1,
        0x1,
        0xa
    }
    aMB = {
        0x1,
        0x0,
        0x2
    }
    aMC = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u0006\u0010\u0003\u001a\u0002H\u0002H\n\u00a2\u0006\u0004\u0008\u0004\u0010\u0005"
    }
    aMD = {
        "<anonymous>",
        "",
        "T",
        "it",
        "invoke",
        "(Ljava/lang/Object;)Z"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic $removed:Ldef/caq$a;

.field final synthetic this$0:Ldef/cct$k;


# direct methods
.method constructor <init>(Ldef/cct$k;Ldef/caq$a;)V
    .locals 0

    iput-object p1, p0, Ldef/cct$k$a;->this$0:Ldef/cct$k;

    iput-object p2, p0, Ldef/cct$k$a;->$removed:Ldef/caq$a;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Ldef/bzt;-><init>(I)V

    return-void
.end method


# virtual methods
.method public synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1406
    invoke-virtual {p0, p1}, Ldef/cct$k$a;->invoke(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation

    .line 1409
    iget-object v0, p0, Ldef/cct$k$a;->$removed:Ldef/caq$a;

    iget-boolean v0, v0, Ldef/caq$a;->element:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Ldef/cct$k$a;->this$0:Ldef/cct$k;

    iget-object v0, v0, Ldef/cct$k;->dQZ:Ljava/lang/Object;

    invoke-static {p1, v0}, Ldef/bzs;->n(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Ldef/cct$k$a;->$removed:Ldef/caq$a;

    iput-boolean v1, p1, Ldef/caq$a;->element:Z

    const/4 v1, 0x0

    :cond_0
    return v1
.end method
