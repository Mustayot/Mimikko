.class public Lcom/mimikko/mimikkoui/launcher3/customization/b;
.super Lcom/android/launcher3/b;
.source "MimikkoAllAppsList.java"


# instance fields
.field private ckE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/launcher3/t;Lcom/android/launcher3/d;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/android/launcher3/b;-><init>(Lcom/android/launcher3/t;Lcom/android/launcher3/d;)V

    .line 26
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/b;->ckE:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public a(Lcom/android/launcher3/e;Lcom/android/launcher3/compat/f;Ljava/util/HashSet;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/launcher3/e;",
            "Lcom/android/launcher3/compat/f;",
            "Ljava/util/HashSet<",
            "Lcom/android/launcher3/util/b;",
            ">;)V"
        }
    .end annotation

    .line 42
    invoke-virtual {p0, p1, p2}, Lcom/mimikko/mimikkoui/launcher3/customization/b;->a(Lcom/android/launcher3/e;Lcom/android/launcher3/compat/f;)V

    if-eqz p3, :cond_2

    .line 43
    invoke-virtual {p3}, Ljava/util/HashSet;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    goto :goto_1

    .line 47
    :cond_0
    new-instance v0, Lcom/android/launcher3/util/b;

    iget-object v2, p1, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    invoke-virtual {p1}, Lcom/android/launcher3/e;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lcom/android/launcher3/util/b;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    invoke-virtual {p3, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p3

    const/4 v0, 0x0

    if-eqz p3, :cond_1

    .line 48
    invoke-virtual {p1, v1}, Lcom/android/launcher3/e;->N(Z)V

    .line 49
    iget-object p3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/b;->pk:Lcom/android/launcher3/t;

    invoke-virtual {p3, p1, p2, v0}, Lcom/android/launcher3/t;->a(Lcom/android/launcher3/ab;Lcom/android/launcher3/compat/f;Z)V

    .line 50
    iget-object p2, p0, Lcom/mimikko/mimikkoui/launcher3/customization/b;->ckE:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 52
    :cond_1
    invoke-virtual {p1, v0}, Lcom/android/launcher3/e;->N(Z)V

    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/b;->ckE:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 63
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/b;->ckE:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public a(Ljava/lang/String;Landroid/os/UserHandle;)V
    .locals 4

    .line 86
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/b;->pg:Ljava/util/ArrayList;

    .line 87
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_1

    .line 88
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/e;

    .line 89
    iget-object v3, v2, Lcom/android/launcher3/e;->yl:Landroid/os/UserHandle;

    invoke-virtual {v3, p2}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, v2, Lcom/android/launcher3/e;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 90
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/b;->pi:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 91
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 93
    invoke-static {}, Lcom/android/launcher3/ad;->kv()Lcom/android/launcher3/ad;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 95
    invoke-virtual {v3}, Lcom/android/launcher3/ad;->kx()Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/mimikko/mimikkoui/launcher3/customization/model/MimikkoLauncherModel;->a(Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;)V

    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public aiA()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;"
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/b;->ckE:Ljava/util/List;

    return-object v0
.end method

.method public as(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;)V"
        }
    .end annotation

    .line 72
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;

    .line 73
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/b;->ckE:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 74
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/b;->ckE:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public at(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mimikko/mimikkoui/launcher3/customization/apphider/b;",
            ">;)V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/b;->ckE:Ljava/util/List;

    return-void
.end method

.method public clear()V
    .locals 1

    .line 34
    invoke-super {p0}, Lcom/android/launcher3/b;->clear()V

    .line 35
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/b;->ckE:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method
