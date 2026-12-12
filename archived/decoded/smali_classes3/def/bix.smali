.class public Ldef/bix;
.super Ldef/cmf;
.source "CustomSkinStrategy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "CustomSkinStrategy"

.field public static final cXt:I = 0x64


# instance fields
.field private cXu:Ldef/beg;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 26
    invoke-direct {p0}, Ldef/cmf;-><init>()V

    :try_start_0
    const-string v0, "com.mimikko.mimikko.skin.SkinResTableImpl"

    .line 28
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 29
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/beg;

    iput-object v0, p0, Ldef/bix;->cXu:Ldef/beg;

    const-string v0, "CustomSkinStrategy"

    .line 30
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CustomSkinStrategy: mTableImpl="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ldef/bix;->cXu:Ldef/beg;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "CustomSkinStrategy"

    const-string v2, "CustomSkinStrategy: "

    .line 32
    invoke-static {v1, v2, v0}, Ldef/bgl;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public getType()I
    .locals 1

    const/16 v0, 0x64

    return v0
.end method

.method public h(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Ldef/bix;->cXu:Ldef/beg;

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 41
    :cond_0
    invoke-super {p0, p1, p2, p3}, Ldef/cmf;->h(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public i(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/res/ColorStateList;
    .locals 0

    .line 47
    iget-object p2, p0, Ldef/bix;->cXu:Ldef/beg;

    if-eqz p2, :cond_0

    .line 48
    iget-object p2, p0, Ldef/bix;->cXu:Ldef/beg;

    invoke-interface {p2, p3}, Ldef/beg;->jJ(I)I

    move-result p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    if-eqz p2, :cond_1

    .line 50
    invoke-static {p1, p2}, Landroid/support/v7/content/res/AppCompatResources;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object p1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method public j(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/res/ColorStateList;
    .locals 0

    .line 55
    invoke-virtual {p0, p1, p2, p3}, Ldef/bix;->i(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1
.end method

.method public k(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 62
    iget-object p2, p0, Ldef/bix;->cXu:Ldef/beg;

    if-eqz p2, :cond_0

    .line 63
    iget-object p2, p0, Ldef/bix;->cXu:Ldef/beg;

    invoke-interface {p2, p3}, Ldef/beg;->jK(I)I

    move-result p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 65
    :goto_0
    iget-object v0, p0, Ldef/bix;->cXu:Ldef/beg;

    if-eqz v0, :cond_1

    if-nez p2, :cond_1

    .line 66
    iget-object p2, p0, Ldef/bix;->cXu:Ldef/beg;

    invoke-interface {p2, p3}, Ldef/beg;->jJ(I)I

    move-result p2

    :cond_1
    if-eqz p2, :cond_2

    .line 68
    invoke-static {p1, p2}, Ldef/bgo;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method
