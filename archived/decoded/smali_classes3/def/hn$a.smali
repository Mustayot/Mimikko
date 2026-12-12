.class final Ldef/hn$a;
.super Ljava/lang/Object;
.source "Collectors.java"

# interfaces
.implements Ldef/hm;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/hn;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "A:",
        "Ljava/lang/Object;",
        "R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/hm<",
        "TT;TA;TR;>;"
    }
.end annotation


# instance fields
.field private final apW:Ldef/js;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/js<",
            "TA;>;"
        }
    .end annotation
.end field

.field private final apX:Ldef/ic;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/ic<",
            "TA;TT;>;"
        }
    .end annotation
.end field

.field private final apY:Ldef/is;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/is<",
            "TA;TR;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldef/js;Ldef/ic;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/js<",
            "TA;>;",
            "Ldef/ic<",
            "TA;TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 874
    invoke-direct {p0, p1, p2, v0}, Ldef/hn$a;-><init>(Ldef/js;Ldef/ic;Ldef/is;)V

    return-void
.end method

.method public constructor <init>(Ldef/js;Ldef/ic;Ldef/is;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldef/js<",
            "TA;>;",
            "Ldef/ic<",
            "TA;TT;>;",
            "Ldef/is<",
            "TA;TR;>;)V"
        }
    .end annotation

    .line 877
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 878
    iput-object p1, p0, Ldef/hn$a;->apW:Ldef/js;

    .line 879
    iput-object p2, p0, Ldef/hn$a;->apX:Ldef/ic;

    .line 880
    iput-object p3, p0, Ldef/hn$a;->apY:Ldef/is;

    return-void
.end method


# virtual methods
.method public tE()Ldef/js;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/js<",
            "TA;>;"
        }
    .end annotation

    .line 885
    iget-object v0, p0, Ldef/hn$a;->apW:Ldef/js;

    return-object v0
.end method

.method public tF()Ldef/ic;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/ic<",
            "TA;TT;>;"
        }
    .end annotation

    .line 890
    iget-object v0, p0, Ldef/hn$a;->apX:Ldef/ic;

    return-object v0
.end method

.method public tG()Ldef/is;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ldef/is<",
            "TA;TR;>;"
        }
    .end annotation

    .line 895
    iget-object v0, p0, Ldef/hn$a;->apY:Ldef/is;

    return-object v0
.end method
