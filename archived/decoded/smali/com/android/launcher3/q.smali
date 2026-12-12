.class public Lcom/android/launcher3/q;
.super Lcom/android/launcher3/aa;
.source "FolderInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/q$a;
    }
.end annotation


# static fields
.field public static final wR:I = 0x0

.field public static final wS:I = 0x1

.field public static final wT:I = 0x2

.field public static final wU:I = 0x4


# instance fields
.field public wV:I

.field public wW:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/bb;",
            ">;"
        }
    .end annotation
.end field

.field wX:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/q$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 57
    invoke-direct {p0}, Lcom/android/launcher3/aa;-><init>()V

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/q;->wX:Ljava/util/ArrayList;

    const/4 v0, 0x2

    .line 58
    iput v0, p0, Lcom/android/launcher3/q;->ze:I

    .line 59
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/q;->yl:Landroid/os/UserHandle;

    return-void
.end method


# virtual methods
.method public T(I)Z
    .locals 1

    .line 140
    iget v0, p0, Lcom/android/launcher3/q;->wV:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public Z(Z)V
    .locals 2

    const/4 v0, 0x0

    .line 120
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/q;->wX:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 121
    iget-object v1, p0, Lcom/android/launcher3/q;->wX:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/q$a;

    invoke-interface {v1, p1}, Lcom/android/launcher3/q$a;->onItemsChanged(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(IZLcom/android/launcher3/model/j;)V
    .locals 1

    .line 149
    iget v0, p0, Lcom/android/launcher3/q;->wV:I

    if-eqz p2, :cond_0

    .line 151
    iget p2, p0, Lcom/android/launcher3/q;->wV:I

    or-int/2addr p1, p2

    iput p1, p0, Lcom/android/launcher3/q;->wV:I

    goto :goto_0

    .line 153
    :cond_0
    iget p2, p0, Lcom/android/launcher3/q;->wV:I

    xor-int/lit8 p1, p1, -0x1

    and-int/2addr p1, p2

    iput p1, p0, Lcom/android/launcher3/q;->wV:I

    :goto_0
    if-eqz p3, :cond_1

    .line 155
    iget p1, p0, Lcom/android/launcher3/q;->wV:I

    if-eq v0, p1, :cond_1

    .line 156
    invoke-virtual {p3, p0}, Lcom/android/launcher3/model/j;->m(Lcom/android/launcher3/aa;)V

    :cond_1
    return-void
.end method

.method public a(Lcom/android/launcher3/bb;IZ)V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p2, v1, v0}, Lcom/android/launcher3/bf;->c(III)I

    move-result p2

    .line 76
    iget-object v0, p0, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v0, p2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 77
    :goto_0
    iget-object v0, p0, Lcom/android/launcher3/q;->wX:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    .line 78
    iget-object v0, p0, Lcom/android/launcher3/q;->wX:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/q$a;

    invoke-interface {v0, p1, p2}, Lcom/android/launcher3/q$a;->a(Lcom/android/launcher3/bb;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 80
    :cond_0
    invoke-virtual {p0, p3}, Lcom/android/launcher3/q;->Z(Z)V

    return-void
.end method

.method public a(Lcom/android/launcher3/q$a;)V
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/android/launcher3/q;->wX:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lcom/android/launcher3/util/d;)V
    .locals 2

    .line 105
    invoke-super {p0, p1}, Lcom/android/launcher3/aa;->a(Lcom/android/launcher3/util/d;)V

    const-string v0, "title"

    .line 106
    iget-object v1, p0, Lcom/android/launcher3/q;->title:Ljava/lang/CharSequence;

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->b(Ljava/lang/String;Ljava/lang/CharSequence;)Lcom/android/launcher3/util/d;

    move-result-object p1

    const-string v0, "options"

    iget v1, p0, Lcom/android/launcher3/q;->wV:I

    .line 107
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/android/launcher3/util/d;->a(Ljava/lang/String;Ljava/lang/Integer;)Lcom/android/launcher3/util/d;

    return-void
.end method

.method public b(Lcom/android/launcher3/bb;Z)V
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p0, p1, v0, p2}, Lcom/android/launcher3/q;->a(Lcom/android/launcher3/bb;IZ)V

    return-void
.end method

.method public b(Lcom/android/launcher3/q$a;)V
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/android/launcher3/q;->wX:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public c(Lcom/android/launcher3/bb;Z)V
    .locals 2

    .line 89
    iget-object v0, p0, Lcom/android/launcher3/q;->wW:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    .line 90
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/q;->wX:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 91
    iget-object v1, p0, Lcom/android/launcher3/q;->wX:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/q$a;

    invoke-interface {v1, p1}, Lcom/android/launcher3/q$a;->b(Lcom/android/launcher3/bb;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 93
    :cond_0
    invoke-virtual {p0, p2}, Lcom/android/launcher3/q;->Z(Z)V

    return-void
.end method

.method public iw()V
    .locals 2

    const/4 v0, 0x0

    .line 126
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/q;->wX:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 127
    iget-object v1, p0, Lcom/android/launcher3/q;->wX:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/q$a;

    invoke-interface {v1}, Lcom/android/launcher3/q$a;->iw()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setTitle(Ljava/lang/CharSequence;)V
    .locals 2

    .line 97
    iput-object p1, p0, Lcom/android/launcher3/q;->title:Ljava/lang/CharSequence;

    const/4 v0, 0x0

    .line 98
    :goto_0
    iget-object v1, p0, Lcom/android/launcher3/q;->wX:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 99
    iget-object v1, p0, Lcom/android/launcher3/q;->wX:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/q$a;

    invoke-interface {v1, p1}, Lcom/android/launcher3/q$a;->a(Ljava/lang/CharSequence;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
