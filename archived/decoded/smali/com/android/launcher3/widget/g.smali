.class public Lcom/android/launcher3/widget/g;
.super Ljava/lang/Object;
.source "WidgetsDiffReporter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/widget/g$a;
    }
.end annotation


# instance fields
.field private final DEBUG:Z

.field private final TAG:Ljava/lang/String;

.field private apr:Lcom/android/launcher3/widget/g$a;

.field private final pk:Lcom/android/launcher3/t;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/t;)V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lcom/android/launcher3/widget/g;->DEBUG:Z

    const-string v0, "WidgetsDiffReporter"

    .line 33
    iput-object v0, p0, Lcom/android/launcher3/widget/g;->TAG:Ljava/lang/String;

    .line 45
    iput-object p1, p0, Lcom/android/launcher3/widget/g;->pk:Lcom/android/launcher3/t;

    return-void
.end method

.method private a(Lcom/android/launcher3/widget/f;Lcom/android/launcher3/widget/f;Lcom/android/launcher3/widget/h$a;)I
    .locals 0

    if-nez p1, :cond_1

    if-eqz p2, :cond_0

    goto :goto_0

    .line 126
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Cannot compare PackageItemInfo if both rows are null."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    if-nez p1, :cond_2

    if-eqz p2, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    if-eqz p1, :cond_3

    if-nez p2, :cond_3

    const/4 p1, -0x1

    return p1

    .line 134
    :cond_3
    invoke-virtual {p3, p1, p2}, Lcom/android/launcher3/widget/h$a;->a(Lcom/android/launcher3/widget/f;Lcom/android/launcher3/widget/f;)I

    move-result p1

    return p1
.end method

.method private a(Lcom/android/launcher3/model/l;Lcom/android/launcher3/model/l;)Z
    .locals 1

    .line 138
    iget-object v0, p1, Lcom/android/launcher3/model/l;->zi:Landroid/graphics/Bitmap;

    iget-object p2, p2, Lcom/android/launcher3/model/l;->zi:Landroid/graphics/Bitmap;

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/android/launcher3/widget/g;->pk:Lcom/android/launcher3/t;

    iget-object v0, p1, Lcom/android/launcher3/model/l;->zi:Landroid/graphics/Bitmap;

    iget-object p1, p1, Lcom/android/launcher3/model/l;->yl:Landroid/os/UserHandle;

    .line 139
    invoke-virtual {p2, v0, p1}, Lcom/android/launcher3/t;->a(Landroid/graphics/Bitmap;Landroid/os/UserHandle;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public a(Lcom/android/launcher3/widget/g$a;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/android/launcher3/widget/g;->apr:Lcom/android/launcher3/widget/g$a;

    return-void
.end method

.method public a(Ljava/util/ArrayList;Ljava/util/ArrayList;Lcom/android/launcher3/widget/h$a;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/widget/f;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/widget/f;",
            ">;",
            "Lcom/android/launcher3/widget/h$a;",
            ")V"
        }
    .end annotation

    .line 58
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 59
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 60
    iget-object p1, p0, Lcom/android/launcher3/widget/g;->apr:Lcom/android/launcher3/widget/g$a;

    invoke-interface {p1}, Lcom/android/launcher3/widget/g$a;->notifyDataSetChanged()V

    return-void

    .line 64
    :cond_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;

    .line 65
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 66
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    .line 68
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/widget/f;

    .line 69
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/launcher3/widget/f;

    .line 72
    :cond_1
    invoke-direct {p0, v1, v2, p3}, Lcom/android/launcher3/widget/g;->a(Lcom/android/launcher3/widget/f;Lcom/android/launcher3/widget/f;Lcom/android/launcher3/widget/h$a;)I

    move-result v3

    const/4 v4, 0x0

    if-gez v3, :cond_3

    .line 80
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 81
    iget-object v3, p0, Lcom/android/launcher3/widget/g;->apr:Lcom/android/launcher3/widget/g$a;

    invoke-interface {v3, v1}, Lcom/android/launcher3/widget/g$a;->notifyItemRemoved(I)V

    .line 86
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 87
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/android/launcher3/widget/f;

    :cond_2
    move-object v1, v4

    goto :goto_3

    :cond_3
    if-lez v3, :cond_7

    if-eqz v1, :cond_4

    .line 89
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    goto :goto_0

    .line 90
    :cond_4
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 91
    :goto_0
    invoke-virtual {p1, v3, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 96
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/android/launcher3/widget/f;

    .line 97
    :cond_5
    iget-object v2, p0, Lcom/android/launcher3/widget/g;->apr:Lcom/android/launcher3/widget/g$a;

    invoke-interface {v2, v3}, Lcom/android/launcher3/widget/g$a;->notifyItemInserted(I)V

    :cond_6
    :goto_1
    move-object v2, v4

    goto :goto_3

    .line 103
    :cond_7
    iget-object v3, v1, Lcom/android/launcher3/widget/f;->apd:Lcom/android/launcher3/model/l;

    iget-object v5, v2, Lcom/android/launcher3/widget/f;->apd:Lcom/android/launcher3/model/l;

    invoke-direct {p0, v3, v5}, Lcom/android/launcher3/widget/g;->a(Lcom/android/launcher3/model/l;Lcom/android/launcher3/model/l;)Z

    move-result v3

    if-eqz v3, :cond_8

    iget-object v3, v1, Lcom/android/launcher3/widget/f;->ape:Ljava/util/List;

    iget-object v5, v2, Lcom/android/launcher3/widget/f;->ape:Ljava/util/List;

    .line 104
    invoke-interface {v3, v5}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    .line 105
    :cond_8
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 106
    invoke-virtual {p1, v1, v2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 107
    iget-object v2, p0, Lcom/android/launcher3/widget/g;->apr:Lcom/android/launcher3/widget/g$a;

    invoke-interface {v2, v1}, Lcom/android/launcher3/widget/g$a;->notifyItemChanged(I)V

    .line 113
    :cond_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/widget/f;

    goto :goto_2

    :cond_a
    move-object v1, v4

    .line 114
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/android/launcher3/widget/f;

    goto :goto_1

    :goto_3
    if-nez v1, :cond_1

    if-nez v2, :cond_1

    return-void
.end method
