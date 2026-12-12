.class Ldef/wx$a;
.super Ljava/lang/Object;
.source "SwipeItemMangerImpl.java"

# interfaces
.implements Lcom/daimajia/swipe/SwipeLayout$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/wx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "a"
.end annotation


# instance fields
.field final synthetic aPJ:Ldef/wx;

.field private position:I


# direct methods
.method constructor <init>(Ldef/wx;I)V
    .locals 0

    .line 178
    iput-object p1, p0, Ldef/wx$a;->aPJ:Ldef/wx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 179
    iput p2, p0, Ldef/wx$a;->position:I

    return-void
.end method


# virtual methods
.method public m(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 2

    .line 188
    iget-object v0, p0, Ldef/wx$a;->aPJ:Ldef/wx;

    iget v1, p0, Ldef/wx$a;->position:I

    invoke-virtual {v0, v1}, Ldef/wx;->ev(I)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 189
    invoke-virtual {p1, v1, v1}, Lcom/daimajia/swipe/SwipeLayout;->j(ZZ)V

    goto :goto_0

    .line 191
    :cond_0
    invoke-virtual {p1, v1, v1}, Lcom/daimajia/swipe/SwipeLayout;->k(ZZ)V

    :goto_0
    return-void
.end method

.method public setPosition(I)V
    .locals 0

    .line 183
    iput p1, p0, Ldef/wx$a;->position:I

    return-void
.end method
