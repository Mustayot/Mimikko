.class public final Ldef/bnz;
.super Ljava/lang/Object;
.source "RippleClickAnimHelper.kt"

# interfaces
.implements Ldef/bny;


# annotations
.annotation build Landroid/annotation/TargetApi;
    value = 0x15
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
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0002\u0008\u0001\u0018\u00002\u00020\u0001B\u000f\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J(\u0010\u0015\u001a\u00020\u00122\u0006\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0018\u001a\u00020\u00172\u0006\u0010\u0019\u001a\u00020\u00172\u0006\u0010\u001a\u001a\u00020\u0017H\u0016J\u0010\u0010\u001b\u001a\u00020\u00122\u0006\u0010\u001c\u001a\u00020\u001dH\u0016J\u0018\u0010\u001e\u001a\u00020\u00122\u0006\u0010\u001f\u001a\u00020 2\u0006\u0010!\u001a\u00020 H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R(\u0010\t\u001a\u0004\u0018\u00010\u00082\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008@FX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\n\u0010\u000b\"\u0004\u0008\u000c\u0010\rR\u000e\u0010\u000e\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u000f\u001a\n \u0010*\u0004\u0018\u00010\u00060\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\""
    }
    aMD = {
        "Lcom/uchia/patternview/anims/RippleClickAnimHelper;",
        "Lcom/uchia/patternview/anims/IClickAnim;",
        "view",
        "Landroid/view/View;",
        "(Landroid/view/View;)V",
        "clickState",
        "",
        "value",
        "Landroid/graphics/drawable/RippleDrawable;",
        "drawable",
        "getDrawable",
        "()Landroid/graphics/drawable/RippleDrawable;",
        "setDrawable",
        "(Landroid/graphics/drawable/RippleDrawable;)V",
        "hostView",
        "normalState",
        "kotlin.jvm.PlatformType",
        "draw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
        "setClickBounds",
        "left",
        "",
        "top",
        "right",
        "bottom",
        "setClickState",
        "result",
        "",
        "setHotspot",
        "x",
        "",
        "y",
        "patternview_release"
    }
    k = 0x1
.end annotation


# instance fields
.field private final dBi:[I

.field private final dBj:[I

.field private dBk:Landroid/view/View;

.field private dBl:Landroid/graphics/drawable/RippleDrawable;
    .annotation build Ldef/ckb;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1
    .param p1    # Landroid/view/View;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "view"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    sget-object v0, Landroid/util/StateSet;->WILD_CARD:[I

    iput-object v0, p0, Ldef/bnz;->dBi:[I

    const/4 v0, 0x2

    .line 17
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    iput-object v0, p0, Ldef/bnz;->dBj:[I

    .line 25
    iput-object p1, p0, Ldef/bnz;->dBk:Landroid/view/View;

    return-void

    nop

    :array_0
    .array-data 4
        0x101009e
        0x10100a7
    .end array-data
.end method


# virtual methods
.method public final a(Landroid/graphics/drawable/RippleDrawable;)V
    .locals 1
    .param p1    # Landroid/graphics/drawable/RippleDrawable;
        .annotation build Ldef/ckb;
        .end annotation
    .end param

    .line 30
    iput-object p1, p0, Ldef/bnz;->dBl:Landroid/graphics/drawable/RippleDrawable;

    .line 31
    iget-object p1, p0, Ldef/bnz;->dBl:Landroid/graphics/drawable/RippleDrawable;

    if-eqz p1, :cond_0

    iget-object v0, p0, Ldef/bnz;->dBi:[I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/RippleDrawable;->setState([I)Z

    .line 32
    :cond_0
    iget-object p1, p0, Ldef/bnz;->dBl:Landroid/graphics/drawable/RippleDrawable;

    if-eqz p1, :cond_1

    iget-object v0, p0, Ldef/bnz;->dBk:Landroid/view/View;

    check-cast v0, Landroid/graphics/drawable/Drawable$Callback;

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/RippleDrawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    :cond_1
    return-void
.end method

.method public final aFh()Landroid/graphics/drawable/RippleDrawable;
    .locals 1
    .annotation build Ldef/ckb;
    .end annotation

    .line 28
    iget-object v0, p0, Ldef/bnz;->dBl:Landroid/graphics/drawable/RippleDrawable;

    return-object v0
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 1
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Ldef/cka;
        .end annotation
    .end param

    const-string v0, "canvas"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    iget-object v0, p0, Ldef/bnz;->dBl:Landroid/graphics/drawable/RippleDrawable;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/RippleDrawable;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method public fT(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 50
    iget-object p1, p0, Ldef/bnz;->dBl:Landroid/graphics/drawable/RippleDrawable;

    if-eqz p1, :cond_1

    iget-object v0, p0, Ldef/bnz;->dBj:[I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/RippleDrawable;->setState([I)Z

    goto :goto_0

    .line 52
    :cond_0
    iget-object p1, p0, Ldef/bnz;->dBl:Landroid/graphics/drawable/RippleDrawable;

    if-eqz p1, :cond_1

    iget-object v0, p0, Ldef/bnz;->dBi:[I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/RippleDrawable;->setState([I)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public setHotspot(FF)V
    .locals 1

    .line 41
    iget-object v0, p0, Ldef/bnz;->dBl:Landroid/graphics/drawable/RippleDrawable;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/RippleDrawable;->setHotspot(FF)V

    :cond_0
    return-void
.end method

.method public u(IIII)V
    .locals 1

    .line 37
    iget-object v0, p0, Ldef/bnz;->dBl:Landroid/graphics/drawable/RippleDrawable;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/drawable/RippleDrawable;->setBounds(IIII)V

    :cond_0
    return-void
.end method
