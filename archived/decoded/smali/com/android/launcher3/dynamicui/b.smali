.class public Lcom/android/launcher3/dynamicui/b;
.super Ljava/lang/Object;
.source "ExtractedColors.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/dynamicui/b$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ExtractedColors"

.field public static final XA:I = 0x4

.field public static final XB:I = 0x5

.field private static final XC:I = 0x3

.field private static final XD:[I

.field private static final XE:Ljava/lang/String; = ","

.field public static final Xu:I = -0x1

.field public static final Xv:I = -0x1000000

.field public static final Xw:I = 0x0

.field public static final Xx:I = 0x1

.field public static final Xy:I = 0x2

.field public static final Xz:I = 0x3


# instance fields
.field private final mColors:[I

.field private final mListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/launcher3/dynamicui/b$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x6

    .line 57
    new-array v0, v0, [I

    sget v1, Lcom/android/launcher3/dynamicui/b;->XC:I

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    const v2, 0x40ffffff    # 7.9999995f

    aput v2, v0, v1

    const/high16 v1, -0x1000000

    const/4 v2, 0x2

    aput v1, v0, v2

    const/4 v2, 0x3

    const v3, -0x333334

    aput v3, v0, v2

    const/4 v2, 0x4

    aput v1, v0, v2

    const/4 v2, 0x5

    aput v1, v0, v2

    sput-object v0, Lcom/android/launcher3/dynamicui/b;->XD:[I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/launcher3/dynamicui/b;->mListeners:Ljava/util/ArrayList;

    .line 90
    sget-object v0, Lcom/android/launcher3/dynamicui/b;->XD:[I

    sget-object v1, Lcom/android/launcher3/dynamicui/b;->XD:[I

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lcom/android/launcher3/dynamicui/b;->mColors:[I

    return-void
.end method


# virtual methods
.method public H(II)V
    .locals 2

    if-lez p1, :cond_0

    .line 94
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/b;->mColors:[I

    array-length v0, v0

    if-ge p1, v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/b;->mColors:[I

    aput p2, v0, p1

    goto :goto_0

    :cond_0
    const-string p2, "ExtractedColors"

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Attempted to set a color at an invalid index "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public a(Landroid/support/v7/graphics/Palette;)V
    .locals 2

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 146
    invoke-static {p1}, Lcom/android/launcher3/dynamicui/c;->d(Landroid/support/v7/graphics/Palette;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 p1, -0x1000000

    const/16 v1, 0x1e

    .line 147
    invoke-static {p1, v1}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 148
    invoke-static {p1}, Lcom/android/launcher3/dynamicui/c;->e(Landroid/support/v7/graphics/Palette;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, -0x1

    const/16 v1, 0x2d

    .line 149
    invoke-static {p1, v1}, Landroid/support/v4/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    goto :goto_0

    .line 151
    :cond_1
    sget-object p1, Lcom/android/launcher3/dynamicui/b;->XD:[I

    aget p1, p1, v0

    .line 153
    :goto_0
    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/dynamicui/b;->H(II)V

    return-void
.end method

.method public a(Lcom/android/launcher3/dynamicui/b$a;)V
    .locals 1

    .line 168
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/b;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public au(Landroid/content/Context;)V
    .locals 4

    .line 117
    invoke-static {p1}, Lcom/android/launcher3/bf;->getPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "pref_extractedColors"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget v3, Lcom/android/launcher3/dynamicui/b;->XC:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    .line 120
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 121
    array-length v1, v0

    sget-object v2, Lcom/android/launcher3/dynamicui/b;->XD:[I

    array-length v2, v2

    if-ne v1, v2, :cond_0

    const/4 v1, 0x0

    aget-object v2, v0, v1

    .line 122
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sget v3, Lcom/android/launcher3/dynamicui/b;->XC:I

    if-ne v2, v3, :cond_0

    .line 124
    :goto_0
    iget-object p1, p0, Lcom/android/launcher3/dynamicui/b;->mColors:[I

    array-length p1, p1

    if-ge v1, p1, :cond_1

    .line 125
    iget-object p1, p0, Lcom/android/launcher3/dynamicui/b;->mColors:[I

    aget-object v2, v0, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aput v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 129
    :cond_0
    invoke-static {p1}, Lcom/android/launcher3/dynamicui/c;->aw(Landroid/content/Context;)V

    :cond_1
    return-void
.end method

.method public b(Landroid/support/v7/graphics/Palette;)V
    .locals 1

    .line 157
    invoke-static {p1}, Lcom/android/launcher3/dynamicui/c;->d(Landroid/support/v7/graphics/Palette;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const/high16 p1, -0x1000000

    :goto_0
    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lcom/android/launcher3/dynamicui/b;->H(II)V

    return-void
.end method

.method public c(Landroid/support/v7/graphics/Palette;)V
    .locals 2
    .param p1    # Landroid/support/v7/graphics/Palette;
        .annotation build Landroid/support/annotation/Nullable;
        .end annotation
    .end param

    .line 162
    sget-object v0, Lcom/android/launcher3/dynamicui/b;->XD:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    if-nez p1, :cond_0

    goto :goto_0

    .line 164
    :cond_0
    invoke-virtual {p1, v0}, Landroid/support/v7/graphics/Palette;->getVibrantColor(I)I

    move-result v0

    .line 163
    :goto_0
    invoke-virtual {p0, v1, v0}, Lcom/android/launcher3/dynamicui/b;->H(II)V

    return-void
.end method

.method public getColor(I)I
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/b;->mColors:[I

    aget p1, v0, p1

    return p1
.end method

.method pM()Ljava/lang/String;
    .locals 5

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 106
    iget-object v1, p0, Lcom/android/launcher3/dynamicui/b;->mColors:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget v4, v1, v3

    .line 107
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 109
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public pN()V
    .locals 2

    .line 172
    iget-object v0, p0, Lcom/android/launcher3/dynamicui/b;->mListeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/launcher3/dynamicui/b$a;

    .line 173
    invoke-interface {v1}, Lcom/android/launcher3/dynamicui/b$a;->iT()V

    goto :goto_0

    :cond_0
    return-void
.end method
