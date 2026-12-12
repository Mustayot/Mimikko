.class public abstract Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;
.super Landroid/support/v7/app/AppCompatActivity;
.source "CompatActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;
    }
.end annotation


# static fields
.field public static final cEy:I = -0x1


# instance fields
.field private cEA:Ljava/util/concurrent/atomic/AtomicInteger;

.field private cEB:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">;"
        }
    .end annotation
.end field

.field private cEC:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;",
            ">;"
        }
    .end annotation
.end field

.field private cEz:Landroid/support/v4/app/FragmentManager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    .line 41
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEA:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEB:Ljava/util/List;

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEC:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final Y(Ljava/lang/Class;)Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 58
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/support/v4/app/Fragment;->instantiate(Landroid/content/Context;Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    return-object p1
.end method

.method public final Z(Ljava/lang/Class;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    .line 79
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, -0x1

    .line 80
    invoke-virtual {p0, v0, p1, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 82
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public final a(Ljava/lang/Class;Landroid/os/Bundle;)Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;
    .locals 0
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

    .line 63
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Landroid/support/v4/app/Fragment;->instantiate(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/support/v4/app/Fragment;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    return-object p1
.end method

.method public final a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(TT;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, -0x1

    .line 108
    invoke-virtual {p0, v0, p1, v1, v2}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V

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

    .line 145
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->b(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;I)V

    return-void
.end method

.method protected final a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(TT;TT;ZI)V"
        }
    .end annotation

    .line 190
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;-><init>(Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$1;)V

    .line 191
    invoke-static {v0, p3}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->access$102(Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;Z)Z

    .line 192
    invoke-static {v0, p4}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->access$202(Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;I)I

    .line 193
    invoke-virtual {p2, v0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;)V

    .line 195
    iget-object p3, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEz:Landroid/support/v4/app/FragmentManager;

    invoke-virtual {p3}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object p3

    if-eqz p1, :cond_1

    .line 197
    iget-object p4, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEC:Ljava/util/Map;

    invoke-interface {p4, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    if-eqz p4, :cond_0

    iget-object p4, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEC:Ljava/util/Map;

    invoke-interface {p4, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;

    invoke-static {p4}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->access$100(Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;)Z

    move-result p4

    if-eqz p4, :cond_0

    .line 198
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->onPause()V

    .line 199
    invoke-virtual {p1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->onStop()V

    .line 200
    invoke-virtual {p3, p1}, Landroid/support/v4/app/FragmentTransaction;->hide(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    goto :goto_0

    .line 202
    :cond_0
    invoke-virtual {p3, p1}, Landroid/support/v4/app/FragmentTransaction;->remove(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    .line 203
    invoke-virtual {p3}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 204
    iget-object p3, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEB:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 205
    iget-object p3, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEC:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEz:Landroid/support/v4/app/FragmentManager;

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object p3

    .line 211
    :cond_1
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p4, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEA:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p4}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p4

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 212
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->aqz()I

    move-result p4

    invoke-virtual {p3, p4, p2, p1}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 213
    invoke-virtual {p3, p1}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 214
    invoke-virtual {p3}, Landroid/support/v4/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 216
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEB:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 217
    iget-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEC:Ljava/util/Map;

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(TT;Z)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 119
    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V

    return-void
.end method

.method protected final aqy()Z
    .locals 5

    .line 224
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEB:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    .line 225
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEz:Landroid/support/v4/app/FragmentManager;

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    .line 226
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEB:Ljava/util/List;

    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEB:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    .line 228
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEz:Landroid/support/v4/app/FragmentManager;

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v2

    .line 229
    invoke-virtual {v2, v0}, Landroid/support/v4/app/FragmentTransaction;->show(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    .line 230
    invoke-virtual {v2}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    .line 232
    iget-object v2, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEB:Ljava/util/List;

    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEB:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    .line 233
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->onResume()V

    .line 235
    iget-object v3, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEC:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;

    .line 236
    iget-object v4, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEB:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 237
    iget-object v4, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEC:Ljava/util/Map;

    invoke-interface {v4, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    invoke-static {v3}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->access$200(Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;)I

    move-result v2

    const/4 v4, -0x1

    if-eq v2, v4, :cond_0

    .line 240
    invoke-static {v3}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->access$200(Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;)I

    move-result v2

    iget v4, v3, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->resultCode:I

    iget-object v3, v3, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity$FragmentStackEntity;->result:Landroid/os/Bundle;

    invoke-virtual {v0, v2, v4, v3}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;->a(IILandroid/os/Bundle;)V

    :cond_0
    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method protected abstract aqz()I
    .annotation build Landroid/support/annotation/IdRes;
    .end annotation
.end method

.method public final b(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(TT;I)V"
        }
    .end annotation

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 176
    invoke-virtual {p0, v0, p1, v1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V

    return-void

    .line 175
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "The requestCode must be positive integer."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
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

    .line 132
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->c(Ljava/lang/Class;I)V

    return-void
.end method

.method public final c(Ljava/lang/Class;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;I)V"
        }
    .end annotation

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    .line 159
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 160
    invoke-virtual {p0, v0, p1, v1, p2}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 162
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void

    .line 157
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "The requestCode must be positive integer."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final d(Ljava/lang/Class;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;Z)V"
        }
    .end annotation

    .line 94
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;

    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 95
    invoke-virtual {p0, v0, p1, p2, v1}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->a(Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;Lcom/mimikko/mimikkoui/photo_process/album/fragment/a;ZI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 97
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 249
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->aqy()Z

    move-result v0

    if-nez v0, :cond_0

    .line 250
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->finish()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0
    .param p1    # Landroid/os/Bundle;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 68
    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 69
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/album/fragment/CompatActivity;->cEz:Landroid/support/v4/app/FragmentManager;

    return-void
.end method
