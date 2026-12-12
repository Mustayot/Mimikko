.class Ldef/wx$b;
.super Lcom/daimajia/swipe/c;
.source "SwipeItemMangerImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/wx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic aPJ:Ldef/wx;

.field private position:I


# direct methods
.method constructor <init>(Ldef/wx;I)V
    .locals 0

    .line 201
    iput-object p1, p0, Ldef/wx$b;->aPJ:Ldef/wx;

    invoke-direct {p0}, Lcom/daimajia/swipe/c;-><init>()V

    .line 202
    iput p2, p0, Ldef/wx$b;->position:I

    return-void
.end method


# virtual methods
.method public a(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 2

    .line 216
    iget-object v0, p0, Ldef/wx$b;->aPJ:Ldef/wx;

    invoke-static {v0}, Ldef/wx;->a(Ldef/wx;)Lcom/daimajia/swipe/util/Attributes$Mode;

    move-result-object v0

    sget-object v1, Lcom/daimajia/swipe/util/Attributes$Mode;->Single:Lcom/daimajia/swipe/util/Attributes$Mode;

    if-ne v0, v1, :cond_0

    .line 217
    iget-object v0, p0, Ldef/wx$b;->aPJ:Ldef/wx;

    invoke-virtual {v0, p1}, Ldef/wx;->n(Lcom/daimajia/swipe/SwipeLayout;)V

    :cond_0
    return-void
.end method

.method public b(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 2

    .line 223
    iget-object v0, p0, Ldef/wx$b;->aPJ:Ldef/wx;

    invoke-static {v0}, Ldef/wx;->a(Ldef/wx;)Lcom/daimajia/swipe/util/Attributes$Mode;

    move-result-object v0

    sget-object v1, Lcom/daimajia/swipe/util/Attributes$Mode;->Multiple:Lcom/daimajia/swipe/util/Attributes$Mode;

    if-ne v0, v1, :cond_0

    .line 224
    iget-object p1, p0, Ldef/wx$b;->aPJ:Ldef/wx;

    iget-object p1, p1, Ldef/wx;->aPF:Ljava/util/Set;

    iget v0, p0, Ldef/wx$b;->position:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 226
    :cond_0
    iget-object v0, p0, Ldef/wx$b;->aPJ:Ldef/wx;

    invoke-virtual {v0, p1}, Ldef/wx;->n(Lcom/daimajia/swipe/SwipeLayout;)V

    .line 227
    iget-object p1, p0, Ldef/wx$b;->aPJ:Ldef/wx;

    iget v0, p0, Ldef/wx$b;->position:I

    iput v0, p1, Ldef/wx;->aPE:I

    :goto_0
    return-void
.end method

.method public d(Lcom/daimajia/swipe/SwipeLayout;)V
    .locals 1

    .line 207
    iget-object p1, p0, Ldef/wx$b;->aPJ:Ldef/wx;

    invoke-static {p1}, Ldef/wx;->a(Ldef/wx;)Lcom/daimajia/swipe/util/Attributes$Mode;

    move-result-object p1

    sget-object v0, Lcom/daimajia/swipe/util/Attributes$Mode;->Multiple:Lcom/daimajia/swipe/util/Attributes$Mode;

    if-ne p1, v0, :cond_0

    .line 208
    iget-object p1, p0, Ldef/wx$b;->aPJ:Ldef/wx;

    iget-object p1, p1, Ldef/wx;->aPF:Ljava/util/Set;

    iget v0, p0, Ldef/wx$b;->position:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 210
    :cond_0
    iget-object p1, p0, Ldef/wx$b;->aPJ:Ldef/wx;

    const/4 v0, -0x1

    iput v0, p1, Ldef/wx;->aPE:I

    :goto_0
    return-void
.end method

.method public setPosition(I)V
    .locals 0

    .line 232
    iput p1, p0, Ldef/wx$b;->position:I

    return-void
.end method
