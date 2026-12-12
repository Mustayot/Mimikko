.class public Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;
.super Landroid/support/v4/app/Fragment;
.source "NoFragment.java"


# static fields
.field public static final RESULT_CANCELED:I = 0x0

.field public static final RESULT_OK:I = -0x1

.field private static final cEy:I = -0x1


# instance fields
.field private cED:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;

.field private cEE:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;

.field private mToolbar:Landroid/support/v7/widget/Toolbar;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/Class;)Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 56
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->instantiate(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/support/v4/app/Fragment;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/Class;Landroid/os/Bundle;)Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "TT;>;",
            "Landroid/os/Bundle;",
            ")TT;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 73
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->instantiate(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/support/v4/app/Fragment;

    move-result-object p0

    check-cast p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    return-object p0
.end method

.method private a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(TT;ZI)V"
        }
    .end annotation

    .line 412
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->cED:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V

    return-void
.end method


# virtual methods
.method public final Y(Ljava/lang/Class;)Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 85
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->instantiate(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    return-object p1
.end method

.method public final Z(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 306
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    const/4 v0, 0x1

    const/4 v1, -0x1

    .line 307
    invoke-direct {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 309
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public final a(Ljava/lang/Class;Landroid/os/Bundle;)Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Landroid/os/Bundle;",
            ")TT;"
        }
    .end annotation

    .line 98
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->instantiate(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    return-object p1
.end method

.method public a(IILandroid/os/Bundle;)V
    .locals 0
    .param p3    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    return-void
.end method

.method public final a(Landroid/support/v7/widget/Toolbar;)V
    .locals 2
    .param p1    # Landroid/support/v7/widget/Toolbar;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 160
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->mToolbar:Landroid/support/v7/widget/Toolbar;

    .line 161
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->mToolbar:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {p1}, Landroid/support/v7/widget/Toolbar;->getMenu()Landroid/view/Menu;

    move-result-object p1

    new-instance v0, Landroid/support/v7/view/SupportMenuInflater;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->cED:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;

    invoke-direct {v0, v1}, Landroid/support/v7/view/SupportMenuInflater;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, p1, v0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    .line 162
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->mToolbar:Landroid/support/v7/widget/Toolbar;

    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a$1;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a$1;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;)V

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/Toolbar;->setOnMenuItemClickListener(Landroid/support/v7/widget/Toolbar$OnMenuItemClickListener;)V

    return-void
.end method

.method final a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;)V
    .locals 0
    .param p1    # Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 286
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->cEE:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;

    return-void
.end method

.method public final a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(TT;)V"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, -0x1

    .line 336
    invoke-direct {p0, p1, v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V

    return-void
.end method

.method public final a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(TT;I)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 373
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->b(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;I)V

    return-void
.end method

.method public final a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(TT;Z)V"
        }
    .end annotation

    const/4 v0, -0x1

    .line 347
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V

    return-void
.end method

.method protected final aa(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/app/Activity;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 127
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->cED:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected final ab(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/app/Activity;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 137
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->cED:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->startActivity(Landroid/content/Intent;)V

    .line 138
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->cED:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;

    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->finish()V

    return-void
.end method

.method protected final aqA()Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->cED:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;

    return-object v0
.end method

.method public aqB()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected final aqC()Landroid/support/v7/widget/Toolbar;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 212
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->mToolbar:Landroid/support/v7/widget/Toolbar;

    return-object v0
.end method

.method protected final b(ILandroid/os/Bundle;)V
    .locals 1
    .param p2    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 278
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->cEE:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;

    iput p1, v0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->resultCode:I

    .line 279
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->cEE:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;

    iput-object p2, p1, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->result:Landroid/os/Bundle;

    return-void
.end method

.method public final b(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(TT;I)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 400
    invoke-direct {p0, p1, v0, p2}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V

    return-void
.end method

.method public final b(Ljava/lang/Class;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;I)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 360
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->c(Ljava/lang/Class;I)V

    return-void
.end method

.method public final c(Ljava/lang/Class;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;I)V"
        }
    .end annotation

    .line 385
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    const/4 v0, 0x1

    .line 386
    invoke-direct {p0, p1, v0, p2}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 388
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public final d(Ljava/lang/Class;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;Z)V"
        }
    .end annotation

    .line 322
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    const/4 v0, -0x1

    .line 323
    invoke-direct {p0, p1, p2, v0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 325
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public finish()V
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->cED:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;

    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->onBackPressed()V

    return-void
.end method

.method public final mO(I)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/DrawableRes;
        .end annotation
    .end param

    .line 176
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->cED:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;

    invoke-static {v0, p1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->y(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 143
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onAttach(Landroid/content/Context;)V

    .line 144
    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->cED:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;

    return-void
.end method

.method protected final setResult(I)V
    .locals 1

    .line 268
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->cEE:Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;

    iput p1, v0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->resultCode:I

    return-void
.end method

.method protected setSubtitle(I)V
    .locals 1

    .line 251
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->mToolbar:Landroid/support/v7/widget/Toolbar;

    if-eqz v0, :cond_0

    .line 252
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->mToolbar:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/Toolbar;->setSubtitle(I)V

    :cond_0
    return-void
.end method

.method protected setSubtitle(Ljava/lang/CharSequence;)V
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->mToolbar:Landroid/support/v7/widget/Toolbar;

    if-eqz v0, :cond_0

    .line 242
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->mToolbar:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/Toolbar;->setSubtitle(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method protected setTitle(I)V
    .locals 1

    .line 231
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->mToolbar:Landroid/support/v7/widget/Toolbar;

    if-eqz v0, :cond_0

    .line 232
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->mToolbar:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/Toolbar;->setTitle(I)V

    :cond_0
    return-void
.end method

.method protected setTitle(Ljava/lang/CharSequence;)V
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->mToolbar:Landroid/support/v7/widget/Toolbar;

    if-eqz v0, :cond_0

    .line 222
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->mToolbar:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public final y(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->mToolbar:Landroid/support/v7/widget/Toolbar;

    invoke-virtual {v0, p1}, Landroid/support/v7/widget/Toolbar;->setNavigationIcon(Landroid/graphics/drawable/Drawable;)V

    .line 186
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->mToolbar:Landroid/support/v7/widget/Toolbar;

    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a$2;

    invoke-direct {v0, p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a$2;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;)V

    invoke-virtual {p1, v0}, Landroid/support/v7/widget/Toolbar;->setNavigationOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
