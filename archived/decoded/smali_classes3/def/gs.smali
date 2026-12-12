.class public Ldef/gs;
.super Ljava/lang/Object;
.source "BadgeInfo.java"


# static fields
.field public static final Rz:I = 0x3e7


# instance fields
.field private RA:Lcom/android/launcher3/util/u;

.field private RB:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/launcher3/notification/c;",
            ">;"
        }
    .end annotation
.end field

.field private RC:I

.field private RD:Lcom/android/launcher3/notification/b;

.field private RE:Landroid/graphics/Shader;


# direct methods
.method public constructor <init>(Lcom/android/launcher3/util/u;)V
    .locals 0

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    iput-object p1, p0, Ldef/gs;->RA:Lcom/android/launcher3/util/u;

    .line 67
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ldef/gs;->RB:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;III)Landroid/graphics/Shader;
    .locals 1
    .annotation build Landroid/support/annotation/Nullable;
    .end annotation

    .line 129
    iget-object v0, p0, Ldef/gs;->RD:Lcom/android/launcher3/notification/b;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 132
    :cond_0
    iget-object v0, p0, Ldef/gs;->RE:Landroid/graphics/Shader;

    if-nez v0, :cond_1

    .line 133
    iget-object v0, p0, Ldef/gs;->RD:Lcom/android/launcher3/notification/b;

    invoke-virtual {v0, p1, p2}, Lcom/android/launcher3/notification/b;->g(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 134
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    mul-int/lit8 p2, p4, 0x2

    sub-int p2, p3, p2

    const/4 v0, 0x0

    .line 136
    invoke-virtual {p1, v0, v0, p2, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 137
    sget-object p2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p3, p3, p2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 138
    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float p4, p4

    .line 139
    invoke-virtual {p3, p4, p4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 140
    invoke-virtual {p1, p3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 141
    new-instance p1, Landroid/graphics/BitmapShader;

    sget-object p3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object p4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {p1, p2, p3, p4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object p1, p0, Ldef/gs;->RE:Landroid/graphics/Shader;

    .line 144
    :cond_1
    iget-object p1, p0, Ldef/gs;->RE:Landroid/graphics/Shader;

    return-object p1
.end method

.method public a(Lcom/android/launcher3/notification/b;)V
    .locals 0
    .param p1    # Lcom/android/launcher3/notification/b;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 114
    iput-object p1, p0, Ldef/gs;->RD:Lcom/android/launcher3/notification/b;

    const/4 p1, 0x0

    .line 115
    iput-object p1, p0, Ldef/gs;->RE:Landroid/graphics/Shader;

    return-void
.end method

.method public a(Lcom/android/launcher3/notification/c;)Z
    .locals 3

    .line 74
    iget-object v0, p0, Ldef/gs;->RB:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 75
    :cond_0
    iget-object v1, p0, Ldef/gs;->RB:Ljava/util/List;

    .line 76
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/launcher3/notification/c;

    :goto_0
    if-eqz v0, :cond_2

    .line 78
    iget v1, v0, Lcom/android/launcher3/notification/c;->count:I

    iget v2, p1, Lcom/android/launcher3/notification/c;->count:I

    if-ne v1, v2, :cond_1

    const/4 p1, 0x0

    return p1

    .line 82
    :cond_1
    iget v1, p0, Ldef/gs;->RC:I

    iget v2, v0, Lcom/android/launcher3/notification/c;->count:I

    sub-int/2addr v1, v2

    iput v1, p0, Ldef/gs;->RC:I

    .line 83
    iget v1, p0, Ldef/gs;->RC:I

    iget v2, p1, Lcom/android/launcher3/notification/c;->count:I

    add-int/2addr v1, v2

    iput v1, p0, Ldef/gs;->RC:I

    .line 84
    iget p1, p1, Lcom/android/launcher3/notification/c;->count:I

    iput p1, v0, Lcom/android/launcher3/notification/c;->count:I

    const/4 p1, 0x1

    return p1

    .line 87
    :cond_2
    iget-object v0, p0, Ldef/gs;->RB:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 89
    iget v1, p0, Ldef/gs;->RC:I

    iget p1, p1, Lcom/android/launcher3/notification/c;->count:I

    add-int/2addr v1, p1

    iput v1, p0, Ldef/gs;->RC:I

    :cond_3
    return v0
.end method

.method public a(Ldef/gs;)Z
    .locals 2

    .line 160
    iget-object v0, p0, Ldef/gs;->RA:Lcom/android/launcher3/util/u;

    iget-object v1, p1, Ldef/gs;->RA:Lcom/android/launcher3/util/u;

    invoke-virtual {v0, v1}, Lcom/android/launcher3/util/u;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 161
    invoke-virtual {p0}, Ldef/gs;->oH()I

    move-result v0

    invoke-virtual {p1}, Ldef/gs;->oH()I

    move-result p1

    if-ne v0, p1, :cond_0

    .line 162
    invoke-virtual {p0}, Ldef/gs;->oI()Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public b(Lcom/android/launcher3/notification/c;)Z
    .locals 2

    .line 98
    iget-object v0, p0, Ldef/gs;->RB:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 100
    iget v1, p0, Ldef/gs;->RC:I

    iget p1, p1, Lcom/android/launcher3/notification/c;->count:I

    sub-int/2addr v1, p1

    iput v1, p0, Ldef/gs;->RC:I

    :cond_0
    return v0
.end method

.method public oG()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/launcher3/notification/c;",
            ">;"
        }
    .end annotation

    .line 106
    iget-object v0, p0, Ldef/gs;->RB:Ljava/util/List;

    return-object v0
.end method

.method public oH()I
    .locals 2

    .line 110
    iget v0, p0, Ldef/gs;->RC:I

    const/16 v1, 0x3e7

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method public oI()Z
    .locals 1

    .line 119
    iget-object v0, p0, Ldef/gs;->RD:Lcom/android/launcher3/notification/b;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public oJ()Z
    .locals 1

    .line 148
    iget-object v0, p0, Ldef/gs;->RD:Lcom/android/launcher3/notification/b;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldef/gs;->RD:Lcom/android/launcher3/notification/b;

    invoke-virtual {v0}, Lcom/android/launcher3/notification/b;->oJ()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
