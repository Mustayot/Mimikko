.class public Ldef/biq;
.super Ldef/bit;
.source "MenuPreferenceItem.java"

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/biq$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "MenuPreferenceItem"


# instance fields
.field public cWL:I
    .annotation build Landroid/support/annotation/MenuRes;
    .end annotation
.end field

.field protected cWM:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected cWN:Ldef/biq$a;

.field protected cWO:Landroid/widget/PopupMenu;

.field private cWP:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field protected value:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ldef/bit;-><init>()V

    .line 32
    sget v0, Ldef/bic$l;->preference_item_menu:I

    iput v0, p0, Ldef/biq;->cWW:I

    .line 33
    sget v0, Ldef/bic$i;->widget_menu:I

    iput v0, p0, Ldef/biq;->cXk:I

    return-void
.end method


# virtual methods
.method public a(Ldef/biq$a;)V
    .locals 0

    .line 48
    iput-object p1, p0, Ldef/biq;->cWN:Ldef/biq$a;

    return-void
.end method

.method public a(Ldef/biu;)V
    .locals 2

    .line 61
    invoke-super {p0, p1}, Ldef/bit;->a(Ldef/biu;)V

    .line 63
    iget v0, p0, Ldef/biq;->cXk:I

    invoke-virtual {p1, v0}, Ldef/biu;->getView(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 64
    iget-object v0, p0, Ldef/biq;->cWP:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/biq;->cWP:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p1, :cond_1

    .line 65
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ldef/biq;->cWP:Ljava/lang/ref/WeakReference;

    .line 67
    :cond_1
    iget-object v0, p0, Ldef/biq;->cWM:Landroid/util/SparseArray;

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/biq;->cWM:Landroid/util/SparseArray;

    iget v1, p0, Ldef/biq;->value:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_2

    .line 68
    iget-object v0, p0, Ldef/biq;->cWM:Landroid/util/SparseArray;

    iget v1, p0, Ldef/biq;->value:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method

.method public auI()Z
    .locals 5

    .line 74
    iget-object v0, p0, Ldef/biq;->cWP:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/biq;->cWP:Ljava/lang/ref/WeakReference;

    .line 75
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/biq;->cWM:Landroid/util/SparseArray;

    if-nez v0, :cond_0

    goto :goto_1

    .line 79
    :cond_0
    iget-object v0, p0, Ldef/biq;->cWP:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 80
    new-instance v2, Landroid/widget/PopupMenu;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v2, p0, Ldef/biq;->cWO:Landroid/widget/PopupMenu;

    .line 81
    iget-object v0, p0, Ldef/biq;->cWO:Landroid/widget/PopupMenu;

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    const/4 v2, 0x0

    .line 82
    :goto_0
    iget-object v3, p0, Ldef/biq;->cWM:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 83
    iget-object v3, p0, Ldef/biq;->cWM:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    iget-object v4, p0, Ldef/biq;->cWM:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v0, v1, v3, v2, v4}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 85
    :cond_1
    iget-object v0, p0, Ldef/biq;->cWO:Landroid/widget/PopupMenu;

    invoke-virtual {v0, p0}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 86
    iget-object v0, p0, Ldef/biq;->cWO:Landroid/widget/PopupMenu;

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    const/4 v0, 0x1

    return v0

    :cond_2
    :goto_1
    return v1
.end method

.method public c(Landroid/util/SparseArray;)V
    .locals 0
    .param p1    # Landroid/util/SparseArray;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 44
    iput-object p1, p0, Ldef/biq;->cWM:Landroid/util/SparseArray;

    return-void
.end method

.method public getValue()I
    .locals 1

    .line 56
    iget v0, p0, Ldef/biq;->value:I

    return v0
.end method

.method public l([Ljava/lang/String;)V
    .locals 3
    .param p1    # [Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 37
    new-instance v0, Landroid/util/SparseArray;

    array-length v1, p1

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Ldef/biq;->cWM:Landroid/util/SparseArray;

    const/4 v0, 0x0

    .line 38
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 39
    iget-object v1, p0, Ldef/biq;->cWM:Landroid/util/SparseArray;

    aget-object v2, p1, v0

    invoke-virtual {v1, v0, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 92
    invoke-interface {p1}, Landroid/view/MenuItem;->getOrder()I

    move-result p1

    if-ltz p1, :cond_0

    .line 93
    iget-object v0, p0, Ldef/biq;->cWM:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 94
    iget-object v0, p0, Ldef/biq;->cWM:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result p1

    .line 95
    iget-object v0, p0, Ldef/biq;->cWN:Ldef/biq$a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/biq;->cWN:Ldef/biq$a;

    .line 96
    invoke-interface {v0, p0, p1}, Ldef/biq$a;->a(Ldef/biq;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    iput p1, p0, Ldef/biq;->value:I

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public setValue(I)V
    .locals 0

    .line 52
    iput p1, p0, Ldef/biq;->value:I

    return-void
.end method
