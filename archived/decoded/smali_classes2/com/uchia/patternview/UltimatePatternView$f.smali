.class final Lcom/uchia/patternview/UltimatePatternView$f;
.super Ljava/lang/Object;
.source "UltimatePatternView.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/uchia/patternview/UltimatePatternView;->aEU()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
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
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    aMD = {
        "<anonymous>",
        "",
        "run"
    }
    k = 0x3
.end annotation


# instance fields
.field final synthetic dBg:Lcom/uchia/patternview/UltimatePatternView;

.field final synthetic dBh:Lcom/uchia/patternview/Cell;


# direct methods
.method constructor <init>(Lcom/uchia/patternview/UltimatePatternView;Lcom/uchia/patternview/Cell;)V
    .locals 0

    iput-object p1, p0, Lcom/uchia/patternview/UltimatePatternView$f;->dBg:Lcom/uchia/patternview/UltimatePatternView;

    iput-object p2, p0, Lcom/uchia/patternview/UltimatePatternView$f;->dBh:Lcom/uchia/patternview/Cell;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 713
    iget-object v0, p0, Lcom/uchia/patternview/UltimatePatternView$f;->dBg:Lcom/uchia/patternview/UltimatePatternView;

    iget-object v1, p0, Lcom/uchia/patternview/UltimatePatternView$f;->dBh:Lcom/uchia/patternview/Cell;

    const-string v2, "hitCell"

    invoke-static {v1, v2}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/uchia/patternview/UltimatePatternView;->a(Lcom/uchia/patternview/UltimatePatternView;Lcom/uchia/patternview/Cell;)V

    return-void
.end method
