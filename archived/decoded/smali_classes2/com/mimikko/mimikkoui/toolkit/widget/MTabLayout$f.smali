.class public final Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
.super Ljava/lang/Object;
.source "MTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation


# static fields
.field public static final INVALID_POSITION:I = -0x1


# instance fields
.field cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

.field cUK:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;

.field private mContentDesc:Ljava/lang/CharSequence;

.field private mCustomView:Landroid/view/View;

.field private mIcon:Landroid/graphics/drawable/Drawable;

.field private mPosition:I

.field private mTag:Ljava/lang/Object;

.field private mText:Ljava/lang/CharSequence;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 1266
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 1260
    iput v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mPosition:I

    return-void
.end method


# virtual methods
.method public F(Landroid/graphics/drawable/Drawable;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
    .locals 0
    .param p1    # Landroid/graphics/drawable/Drawable;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1383
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mIcon:Landroid/graphics/drawable/Drawable;

    .line 1384
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->updateView()V

    return-object p0
.end method

.method public aP(Ljava/lang/Object;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
    .locals 0
    .param p1    # Ljava/lang/Object;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1286
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mTag:Ljava/lang/Object;

    return-object p0
.end method

.method public cc(Landroid/view/View;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1317
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mCustomView:Landroid/view/View;

    .line 1318
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->updateView()V

    return-object p0
.end method

.method public getContentDescription()Ljava/lang/CharSequence;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 1493
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mContentDesc:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getCustomView()Landroid/view/View;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 1299
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mCustomView:Landroid/view/View;

    return-object v0
.end method

.method public getIcon()Landroid/graphics/drawable/Drawable;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 1348
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mIcon:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public getPosition()I
    .locals 1

    .line 1358
    iget v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mPosition:I

    return v0
.end method

.method public getTag()Ljava/lang/Object;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 1275
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mTag:Ljava/lang/Object;

    return-object v0
.end method

.method public getText()Ljava/lang/CharSequence;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 1372
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mText:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public isSelected()Z
    .locals 2

    .line 1445
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    if-eqz v0, :cond_1

    .line 1448
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getSelectedTabPosition()I

    move-result v0

    iget v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mPosition:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 1446
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Tab not attached to a MTabLayout"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public nZ(I)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
    .locals 3
    .param p1    # I
        .annotation build Landroid/support/annotation/LayoutRes;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1337
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUK:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 1338
    iget-object v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUK:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cc(Landroid/view/View;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    move-result-object p1

    return-object p1
.end method

.method public oa(I)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1396
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    if-eqz v0, :cond_0

    .line 1399
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->F(Landroid/graphics/drawable/Drawable;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    move-result-object p1

    return-object p1

    .line 1397
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Tab not attached to a MTabLayout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public ob(I)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1425
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    if-eqz v0, :cond_0

    .line 1428
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->q(Ljava/lang/CharSequence;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    move-result-object p1

    return-object p1

    .line 1426
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Tab not attached to a MTabLayout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public oc(I)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/StringRes;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1462
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    if-eqz v0, :cond_0

    .line 1465
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->r(Ljava/lang/CharSequence;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;

    move-result-object p1

    return-object p1

    .line 1463
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Tab not attached to a MTabLayout"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public q(Ljava/lang/CharSequence;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
    .locals 0
    .param p1    # Ljava/lang/CharSequence;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1411
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mText:Ljava/lang/CharSequence;

    .line 1412
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->updateView()V

    return-object p0
.end method

.method public r(Ljava/lang/CharSequence;)Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;
    .locals 0
    .param p1    # Ljava/lang/CharSequence;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 1479
    iput-object p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mContentDesc:Ljava/lang/CharSequence;

    .line 1480
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->updateView()V

    return-object p0
.end method

.method reset()V
    .locals 2

    const/4 v0, 0x0

    .line 1503
    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    .line 1504
    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUK:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;

    .line 1505
    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mTag:Ljava/lang/Object;

    .line 1506
    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mIcon:Landroid/graphics/drawable/Drawable;

    .line 1507
    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mText:Ljava/lang/CharSequence;

    .line 1508
    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mContentDesc:Ljava/lang/CharSequence;

    const/4 v1, -0x1

    .line 1509
    iput v1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mPosition:I

    .line 1510
    iput-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mCustomView:Landroid/view/View;

    return-void
.end method

.method public select()V
    .locals 2

    .line 1435
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    if-eqz v0, :cond_0

    .line 1438
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUJ:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;

    invoke-virtual {v0, p0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout;->e(Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;)V

    return-void

    .line 1436
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Tab not attached to a MTabLayout"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method setPosition(I)V
    .locals 0

    .line 1362
    iput p1, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->mPosition:I

    return-void
.end method

.method updateView()V
    .locals 1

    .line 1497
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUK:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;

    if-eqz v0, :cond_0

    .line 1498
    iget-object v0, p0, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$f;->cUK:Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/toolkit/widget/MTabLayout$i;->update()V

    :cond_0
    return-void
.end method
