.class public Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;
.super Ljava/lang/Object;
.source "RecyclerItemManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;
    }
.end annotation


# static fields
.field static final DEBUG:Z = true

.field static final TAG:Ljava/lang/String; = "RecyclerItemManager"


# instance fields
.field crs:I

.field crt:I

.field cru:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field

.field crv:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Landroid/view/ViewGroup;",
            ">;"
        }
    .end annotation
.end field

.field crw:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field crx:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field cry:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xa

    .line 24
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crs:I

    const/4 v0, 0x2

    .line 25
    iput v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crt:I

    .line 27
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->cru:Ljava/util/LinkedList;

    .line 28
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crv:Ljava/util/LinkedList;

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crw:Ljava/util/Map;

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crx:Ljava/util/Map;

    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->cry:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;

    return-void
.end method


# virtual methods
.method public a(Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->cry:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;

    return-void
.end method

.method public aM(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/ViewGroup;",
            ">;)V"
        }
    .end annotation

    .line 174
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->clear()V

    .line 175
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 176
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crv:Ljava/util/LinkedList;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 177
    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 178
    iget-object v3, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crx:Ljava/util/Map;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public alJ()I
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->cru:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    return v0
.end method

.method public alK()I
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crw:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

.method public alL()I
    .locals 2

    .line 53
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crv:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->alJ()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public alM()I
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crx:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->alK()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public alN()Landroid/view/ViewGroup;
    .locals 2

    .line 117
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->cry:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;

    if-eqz v0, :cond_2

    .line 127
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->alL()I

    move-result v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crt:I

    if-gt v0, v1, :cond_0

    .line 129
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->cry:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;->ajm()Landroid/view/ViewGroup;

    move-result-object v0

    .line 130
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crv:Ljava/util/LinkedList;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object v0

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->cru:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    return-object v0

    .line 138
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->cry:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;->ajm()Landroid/view/ViewGroup;

    move-result-object v0

    .line 139
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crv:Ljava/util/LinkedList;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object v0

    :cond_2
    const-string v0, "RecyclerItemManager"

    const-string v1, "RecyclerItemManager does\'t have more free container"

    .line 118
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "RecyclerItemManager does\'t have more free container"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public alO()Landroid/view/View;
    .locals 3

    .line 145
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->cry:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;

    if-eqz v0, :cond_2

    .line 154
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->alM()I

    move-result v0

    iget v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crs:I

    const/4 v2, 0x0

    if-gt v0, v1, :cond_0

    .line 155
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->cry:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;->ajl()Landroid/view/View;

    move-result-object v0

    .line 156
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crx:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    .line 160
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crw:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 161
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 162
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 163
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 164
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crx:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    .line 168
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->cry:Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;

    invoke-interface {v0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d$a;->ajl()Landroid/view/View;

    move-result-object v0

    .line 169
    iget-object v1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crx:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_2
    const-string v0, "RecyclerItemManager"

    const-string v1, "RecyclerItemManager does\'t have more free items"

    .line 146
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "RecyclerItemManager does\'t have more free items"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bp(Landroid/view/View;)V
    .locals 2

    if-nez p1, :cond_0

    const-string p1, "RecyclerItemManager"

    const-string v0, "recycle viewgroup is null"

    .line 100
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 105
    :cond_0
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crx:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 106
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crx:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    :cond_1
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crw:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 110
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crw:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void
.end method

.method public clear()V
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crw:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 215
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crx:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 216
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->cru:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 217
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crv:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    return-void
.end method

.method public lK(I)V
    .locals 0

    .line 37
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crs:I

    return-void
.end method

.method public lL(I)V
    .locals 0

    .line 41
    iput p1, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crt:I

    return-void
.end method

.method public lM(I)Landroid/util/Pair;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Landroid/util/Pair<",
            "Landroid/view/ViewGroup;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation

    .line 187
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->alN()Landroid/view/ViewGroup;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 197
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p1, :cond_1

    .line 200
    invoke-virtual {p0}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->alO()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 208
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-string p1, "RecyclerItemManager"

    const-string v0, "Can\'t get enough item!"

    .line 202
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 204
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Can\'t get available container"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 210
    :cond_1
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :cond_2
    const-string p1, "RecyclerItemManager"

    const-string v0, "Can\'t get available container"

    .line 190
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Can\'t get available container"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public p(Landroid/view/ViewGroup;)V
    .locals 4

    if-nez p1, :cond_0

    const-string p1, "RecyclerItemManager"

    const-string v0, "recycle viewgroup is null"

    .line 68
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 73
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 78
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 80
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 83
    :cond_2
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crv:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 84
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->crv:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 86
    :cond_3
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->cru:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 87
    iget-object v0, p0, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->cru:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 90
    :cond_4
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 91
    invoke-virtual {p0, v1}, Lcom/mimikko/mimikkoui/launcher3/customization/overpanel/d;->bp(Landroid/view/View;)V

    .line 92
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_1

    :cond_5
    return-void
.end method
