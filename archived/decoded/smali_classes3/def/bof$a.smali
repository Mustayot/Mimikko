.class public final Ldef/bof$a;
.super Ljava/lang/Object;
.source "NumberPattern.kt"

# interfaces
.implements Ldef/bod;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldef/bof;-><init>(IILcom/uchia/patternview/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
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
        "\u0000-\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u001e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u000c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u0016J \u0010\n\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000cH\u0002J\u0010\u0010\u000e\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0002J\u0018\u0010\u000f\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0010\u001a\u00020\tH\u0002\u00a8\u0006\u0011"
    }
    aMD = {
        "com/uchia/patternview/rules/NumberPattern$drawProxy$1",
        "Lcom/uchia/patternview/rules/IDrawRule;",
        "(Lcom/uchia/patternview/rules/NumberPattern;)V",
        "draw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
        "pattern",
        "Ljava/util/ArrayList;",
        "Lcom/uchia/patternview/Cell;",
        "drawDeleteIcon",
        "col",
        "",
        "row",
        "drawNumbers",
        "drawSelectedCircle",
        "cell",
        "patternview_release"
    }
    k = 0x1
.end annotation


# instance fields
.field final synthetic dBS:Ldef/bof;


# direct methods
.method constructor <init>(Ldef/bof;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 124
    iput-object p1, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a(Landroid/graphics/Canvas;Lcom/uchia/patternview/Cell;)V
    .locals 4

    .line 183
    invoke-virtual {p2}, Lcom/uchia/patternview/Cell;->isSelected()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 187
    :cond_0
    iget-object v0, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {p2}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/bof;->qs(I)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {p2}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v1

    invoke-virtual {v0, v1}, Ldef/bof;->qt(I)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 191
    :cond_1
    iget-object v0, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {p2}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v1

    invoke-virtual {p2}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ldef/bof;->ck(II)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 195
    :cond_2
    invoke-virtual {p2}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result v0

    iget-object v1, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v1}, Ldef/bof;->aFl()Lcom/uchia/patternview/b;

    move-result-object v1

    invoke-interface {v1}, Lcom/uchia/patternview/b;->getGridColumns()I

    move-result v1

    mul-int v0, v0, v1

    invoke-virtual {p2}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-static {v1}, Ldef/bof;->d(Ldef/bof;)I

    move-result v1

    if-ne v0, v1, :cond_3

    return-void

    .line 200
    :cond_3
    iget-object v0, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v0}, Ldef/bof;->aFl()Lcom/uchia/patternview/b;

    move-result-object v0

    invoke-virtual {p2}, Lcom/uchia/patternview/Cell;->aEP()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/uchia/patternview/b;->qp(I)F

    move-result v0

    .line 201
    iget-object v1, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v1}, Ldef/bof;->aFl()Lcom/uchia/patternview/b;

    move-result-object v1

    invoke-virtual {p2}, Lcom/uchia/patternview/Cell;->getRow()I

    move-result p2

    invoke-interface {v1, p2}, Lcom/uchia/patternview/b;->qq(I)F

    move-result p2

    .line 203
    iget-object v1, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v1}, Ldef/bof;->aFq()F

    move-result v1

    iget-object v2, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-static {v2}, Ldef/bof;->e(Ldef/bof;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {p1, v0, p2, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 207
    iget-object v1, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v1}, Ldef/bof;->aFq()F

    move-result v1

    iget-object v2, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v2}, Ldef/bof;->aFr()F

    move-result v2

    const/4 v3, 0x2

    int-to-float v3, v3

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    .line 208
    iget-object v2, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-static {v2}, Ldef/bof;->f(Ldef/bof;)Landroid/graphics/Paint;

    move-result-object v2

    .line 204
    invoke-virtual {p1, v0, p2, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_4
    :goto_0
    return-void
.end method

.method private final c(Landroid/graphics/Canvas;II)V
    .locals 3

    .line 214
    iget-object v0, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v0}, Ldef/bof;->aFl()Lcom/uchia/patternview/b;

    move-result-object v0

    invoke-interface {v0}, Lcom/uchia/patternview/b;->getDeleteIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 218
    :cond_0
    iget-object v0, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v0}, Ldef/bof;->aFl()Lcom/uchia/patternview/b;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/uchia/patternview/b;->qp(I)F

    move-result p2

    .line 219
    iget-object v0, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v0}, Ldef/bof;->aFl()Lcom/uchia/patternview/b;

    move-result-object v0

    invoke-interface {v0, p3}, Lcom/uchia/patternview/b;->qq(I)F

    move-result p3

    .line 220
    iget-object v0, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v0}, Ldef/bof;->aFl()Lcom/uchia/patternview/b;

    move-result-object v0

    invoke-interface {v0}, Lcom/uchia/patternview/b;->getDeleteIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-static {}, Ldef/bzs;->aPe()V

    .line 221
    :cond_1
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    sub-float/2addr p2, v1

    float-to-int p2, p2

    .line 222
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    sub-float/2addr p3, v1

    float-to-int p3, p3

    .line 224
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    add-int/2addr v1, p2

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    add-int/2addr v2, p3

    invoke-virtual {v0, p2, p3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 225
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private final u(Landroid/graphics/Canvas;)V
    .locals 10

    .line 139
    iget-object v0, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v0}, Ldef/bof;->aFl()Lcom/uchia/patternview/b;

    move-result-object v0

    invoke-interface {v0}, Lcom/uchia/patternview/b;->getGridRows()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_6

    .line 141
    iget-object v3, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v3, v2}, Ldef/bof;->qt(I)Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_3

    .line 145
    :cond_0
    iget-object v3, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v3}, Ldef/bof;->aFl()Lcom/uchia/patternview/b;

    move-result-object v3

    invoke-interface {v3}, Lcom/uchia/patternview/b;->getGridColumns()I

    move-result v3

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_5

    .line 147
    iget-object v5, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v5, v4}, Ldef/bof;->qs(I)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_2

    .line 151
    :cond_1
    iget-object v5, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v5, v2, v4}, Ldef/bof;->ck(II)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_2

    .line 155
    :cond_2
    iget-object v5, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v5}, Ldef/bof;->aFl()Lcom/uchia/patternview/b;

    move-result-object v5

    invoke-interface {v5}, Lcom/uchia/patternview/b;->getGridColumns()I

    move-result v5

    mul-int v5, v5, v2

    add-int/2addr v5, v4

    .line 156
    iget-object v6, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-static {v6}, Ldef/bof;->a(Ldef/bof;)Ljava/util/Map;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 158
    iget-object v6, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-static {v6}, Ldef/bof;->b(Ldef/bof;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Ldef/bzs;->n(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 159
    invoke-direct {p0, p1, v4, v2}, Ldef/bof$a;->c(Landroid/graphics/Canvas;II)V

    goto :goto_2

    .line 166
    :cond_3
    iget-object v6, p0, Ldef/bof$a;->dBS:Ldef/bof;

    if-nez v5, :cond_4

    invoke-static {}, Ldef/bzs;->aPe()V

    :cond_4
    invoke-static {v6, v5}, Ldef/bof;->a(Ldef/bof;Ljava/lang/String;)[I

    move-result-object v6

    .line 167
    iget-object v7, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v7}, Ldef/bof;->aFl()Lcom/uchia/patternview/b;

    move-result-object v7

    invoke-interface {v7, v4}, Lcom/uchia/patternview/b;->qp(I)F

    move-result v7

    .line 168
    iget-object v8, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-virtual {v8}, Ldef/bof;->aFl()Lcom/uchia/patternview/b;

    move-result-object v8

    invoke-interface {v8, v2}, Lcom/uchia/patternview/b;->qq(I)F

    move-result v8

    .line 171
    aget v9, v6, v1

    int-to-float v9, v9

    sub-float/2addr v7, v9

    const/4 v9, 0x1

    .line 172
    aget v6, v6, v9

    int-to-float v6, v6

    add-float/2addr v8, v6

    .line 173
    iget-object v6, p0, Ldef/bof$a;->dBS:Ldef/bof;

    invoke-static {v6}, Ldef/bof;->c(Ldef/bof;)Landroid/graphics/Paint;

    move-result-object v6

    .line 169
    invoke-virtual {p1, v5, v7, v8, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_6
    return-void
.end method


# virtual methods
.method public a(Landroid/graphics/Canvas;Ljava/util/ArrayList;)V
    .locals 1
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .param p2    # Ljava/util/ArrayList;
        .annotation build Ldef/cka;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Canvas;",
            "Ljava/util/ArrayList<",
            "Lcom/uchia/patternview/Cell;",
            ">;)V"
        }
    .end annotation

    const-string v0, "canvas"

    invoke-static {p1, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pattern"

    invoke-static {p2, v0}, Ldef/bzs;->j(Ljava/lang/Object;Ljava/lang/String;)V

    .line 131
    invoke-direct {p0, p1}, Ldef/bof$a;->u(Landroid/graphics/Canvas;)V

    .line 132
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 133
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    const-string v0, "pattern[0]"

    invoke-static {p2, v0}, Ldef/bzs;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Lcom/uchia/patternview/Cell;

    invoke-direct {p0, p1, p2}, Ldef/bof$a;->a(Landroid/graphics/Canvas;Lcom/uchia/patternview/Cell;)V

    :cond_0
    return-void
.end method
