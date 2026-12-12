.class public Ldef/rj;
.super Ljava/lang/Object;
.source "ViewTransition.java"

# interfaces
.implements Ldef/re;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/rj$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ldef/re<",
        "TR;>;"
    }
.end annotation


# instance fields
.field private final aJv:Ldef/rj$a;


# direct methods
.method constructor <init>(Ldef/rj$a;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Ldef/rj;->aJv:Ldef/rj$a;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ldef/re$a;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;",
            "Ldef/re$a;",
            ")Z"
        }
    .end annotation

    .line 39
    invoke-interface {p2}, Ldef/re$a;->getView()Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 41
    invoke-virtual {p1}, Landroid/view/View;->clearAnimation()V

    .line 42
    iget-object p2, p0, Ldef/rj;->aJv:Ldef/rj$a;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-interface {p2, v0}, Ldef/rj$a;->bk(Landroid/content/Context;)Landroid/view/animation/Animation;

    move-result-object p2

    .line 43
    invoke-virtual {p1, p2}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
