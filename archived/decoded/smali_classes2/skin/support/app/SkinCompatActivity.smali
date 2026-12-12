.class public Lskin/support/app/SkinCompatActivity;
.super Landroid/support/v7/app/AppCompatActivity;
.source "SkinCompatActivity.java"

# interfaces
.implements Ldef/cmk;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private egA:Lskin/support/app/c;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ldef/cmj;Ljava/lang/Object;)V
    .locals 0

    .line 87
    invoke-virtual {p0}, Lskin/support/app/SkinCompatActivity;->bbp()V

    .line 88
    invoke-virtual {p0}, Lskin/support/app/SkinCompatActivity;->bbq()V

    .line 89
    invoke-virtual {p0}, Lskin/support/app/SkinCompatActivity;->bbn()Lskin/support/app/c;

    move-result-object p1

    invoke-virtual {p1}, Lskin/support/app/c;->aeq()V

    return-void
.end method

.method public bbn()Lskin/support/app/c;
    .locals 1
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 38
    iget-object v0, p0, Lskin/support/app/SkinCompatActivity;->egA:Lskin/support/app/c;

    if-nez v0, :cond_0

    .line 39
    invoke-static {p0}, Lskin/support/app/c;->hS(Landroid/content/Context;)Lskin/support/app/c;

    move-result-object v0

    iput-object v0, p0, Lskin/support/app/SkinCompatActivity;->egA:Lskin/support/app/c;

    .line 41
    :cond_0
    iget-object v0, p0, Lskin/support/app/SkinCompatActivity;->egA:Lskin/support/app/c;

    return-object v0
.end method

.method protected bbo()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected bbp()V
    .locals 3

    .line 64
    invoke-virtual {p0}, Lskin/support/app/SkinCompatActivity;->bbo()Z

    move-result v0

    if-eqz v0, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_1

    .line 65
    invoke-static {p0}, Ldef/clx;->hY(Landroid/content/Context;)I

    move-result v0

    .line 66
    invoke-static {p0}, Ldef/clx;->hV(Landroid/content/Context;)I

    move-result v1

    .line 67
    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v2

    if-eqz v2, :cond_0

    .line 68
    invoke-virtual {p0}, Lskin/support/app/SkinCompatActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-static {p0, v0}, Ldef/clw;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    goto :goto_0

    .line 69
    :cond_0
    invoke-static {v1}, Lskin/support/widget/c;->tq(I)I

    move-result v0

    if-eqz v0, :cond_1

    .line 70
    invoke-virtual {p0}, Lskin/support/app/SkinCompatActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {p0, v1}, Ldef/clw;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected bbq()V
    .locals 2

    .line 76
    invoke-static {p0}, Ldef/clx;->hZ(Landroid/content/Context;)I

    move-result v0

    .line 77
    invoke-static {v0}, Lskin/support/widget/c;->tq(I)I

    move-result v1

    if-eqz v1, :cond_0

    .line 78
    invoke-static {p0, v0}, Ldef/clw;->as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 80
    invoke-virtual {p0}, Lskin/support/app/SkinCompatActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 30
    invoke-virtual {p0}, Lskin/support/app/SkinCompatActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {p0}, Lskin/support/app/SkinCompatActivity;->bbn()Lskin/support/app/c;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/support/v4/view/LayoutInflaterCompat;->setFactory(Landroid/view/LayoutInflater;Landroid/support/v4/view/LayoutInflaterFactory;)V

    .line 31
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 32
    invoke-virtual {p0}, Lskin/support/app/SkinCompatActivity;->bbp()V

    .line 33
    invoke-virtual {p0}, Lskin/support/app/SkinCompatActivity;->bbq()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 52
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onDestroy()V

    .line 53
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/clo;->b(Ldef/cmk;)V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 46
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onResume()V

    .line 47
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    invoke-virtual {v0, p0}, Ldef/clo;->a(Ldef/cmk;)V

    return-void
.end method
