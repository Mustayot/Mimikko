.class public Ldef/clw;
.super Ljava/lang/Object;
.source "SkinCompatResources.java"


# static fields
.field private static volatile egV:Ldef/clw;


# instance fields
.field private egW:Ljava/lang/String;

.field private egX:Ljava/lang/String;

.field private egY:Z

.field private egs:Ldef/clo$c;

.field private mResources:Landroid/content/res/Resources;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 20
    iput-object v0, p0, Ldef/clw;->egW:Ljava/lang/String;

    const-string v0, ""

    .line 21
    iput-object v0, p0, Ldef/clw;->egX:Ljava/lang/String;

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Ldef/clw;->egY:Z

    return-void
.end method

.method private a(Landroid/content/Context;ILandroid/util/TypedValue;Z)V
    .locals 1
    .param p2    # I
        .annotation build Landroid/support/annotation/AnyRes;
        .end annotation
    .end param

    .line 229
    iget-boolean v0, p0, Ldef/clw;->egY:Z

    if-nez v0, :cond_0

    .line 230
    invoke-direct {p0, p1, p2}, Ldef/clw;->am(Landroid/content/Context;I)I

    move-result v0

    if-eqz v0, :cond_0

    .line 232
    iget-object p1, p0, Ldef/clw;->mResources:Landroid/content/res/Resources;

    invoke-virtual {p1, v0, p3, p4}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    return-void

    .line 236
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2, p3, p4}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    return-void
.end method

.method private am(Landroid/content/Context;I)I
    .locals 2

    const/4 v0, 0x0

    .line 97
    :try_start_0
    iget-object v1, p0, Ldef/clw;->egs:Ldef/clo$c;

    if-eqz v1, :cond_0

    .line 98
    iget-object v0, p0, Ldef/clw;->egs:Ldef/clo$c;

    iget-object v1, p0, Ldef/clw;->egX:Ljava/lang/String;

    invoke-interface {v0, p1, v1, p2}, Ldef/clo$c;->h(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 100
    :cond_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 101
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v0

    .line 103
    :cond_1
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getResourceTypeName(I)Ljava/lang/String;

    move-result-object p1

    .line 104
    iget-object p2, p0, Ldef/clw;->mResources:Landroid/content/res/Resources;

    iget-object v1, p0, Ldef/clw;->egW:Ljava/lang/String;

    invoke-virtual {p2, v0, p1, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method private an(Landroid/content/Context;I)I
    .locals 2

    .line 112
    invoke-static {}, Ldef/cly;->bbP()Ldef/cly;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cly;->bbS()Z

    move-result v0

    if-nez v0, :cond_0

    .line 113
    invoke-static {}, Ldef/cly;->bbP()Ldef/cly;

    move-result-object v0

    invoke-virtual {v0, p2}, Ldef/cly;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 115
    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p1

    return p1

    .line 118
    :cond_0
    iget-object v0, p0, Ldef/clw;->egs:Ldef/clo$c;

    if-eqz v0, :cond_1

    .line 119
    iget-object v0, p0, Ldef/clw;->egs:Ldef/clo$c;

    iget-object v1, p0, Ldef/clw;->egX:Ljava/lang/String;

    invoke-interface {v0, p1, v1, p2}, Ldef/clo$c;->i(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/res/ColorStateList;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 121
    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p1

    return p1

    .line 124
    :cond_1
    iget-boolean v0, p0, Ldef/clw;->egY:Z

    if-nez v0, :cond_2

    .line 125
    invoke-direct {p0, p1, p2}, Ldef/clw;->am(Landroid/content/Context;I)I

    move-result v0

    if-eqz v0, :cond_2

    .line 127
    iget-object p1, p0, Ldef/clw;->mResources:Landroid/content/res/Resources;

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    return p1

    .line 130
    :cond_2
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    return p1
.end method

.method private ao(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    .locals 2

    .line 134
    invoke-static {}, Ldef/cly;->bbP()Ldef/cly;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cly;->bbS()Z

    move-result v0

    if-nez v0, :cond_0

    .line 135
    invoke-static {}, Ldef/cly;->bbP()Ldef/cly;

    move-result-object v0

    invoke-virtual {v0, p2}, Ldef/cly;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 140
    :cond_0
    iget-object v0, p0, Ldef/clw;->egs:Ldef/clo$c;

    if-eqz v0, :cond_1

    .line 141
    iget-object v0, p0, Ldef/clw;->egs:Ldef/clo$c;

    iget-object v1, p0, Ldef/clw;->egX:Ljava/lang/String;

    invoke-interface {v0, p1, v1, p2}, Ldef/clo$c;->j(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/res/ColorStateList;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    .line 146
    :cond_1
    iget-boolean v0, p0, Ldef/clw;->egY:Z

    if-nez v0, :cond_2

    .line 147
    invoke-direct {p0, p1, p2}, Ldef/clw;->am(Landroid/content/Context;I)I

    move-result v0

    if-eqz v0, :cond_2

    .line 149
    iget-object p1, p0, Ldef/clw;->mResources:Landroid/content/res/Resources;

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1

    .line 152
    :cond_2
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1
.end method

.method private ap(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 156
    invoke-static {}, Ldef/cly;->bbP()Ldef/cly;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cly;->bbS()Z

    move-result v0

    if-nez v0, :cond_0

    .line 157
    invoke-static {}, Ldef/cly;->bbP()Ldef/cly;

    move-result-object v0

    invoke-virtual {v0, p2}, Ldef/cly;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 159
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p2

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    return-object p1

    .line 162
    :cond_0
    invoke-static {}, Ldef/cly;->bbP()Ldef/cly;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cly;->bbT()Z

    move-result v0

    if-nez v0, :cond_1

    .line 163
    invoke-static {}, Ldef/cly;->bbP()Ldef/cly;

    move-result-object v0

    invoke-virtual {v0, p2}, Ldef/cly;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    .line 168
    :cond_1
    iget-object v0, p0, Ldef/clw;->egs:Ldef/clo$c;

    if-eqz v0, :cond_2

    .line 169
    iget-object v0, p0, Ldef/clw;->egs:Ldef/clo$c;

    iget-object v1, p0, Ldef/clw;->egX:Ljava/lang/String;

    invoke-interface {v0, p1, v1, p2}, Ldef/clo$c;->k(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_2

    return-object v0

    .line 174
    :cond_2
    iget-boolean v0, p0, Ldef/clw;->egY:Z

    if-nez v0, :cond_3

    .line 175
    invoke-direct {p0, p1, p2}, Ldef/clw;->am(Landroid/content/Context;I)I

    move-result v0

    if-eqz v0, :cond_3

    .line 177
    iget-object p1, p0, Ldef/clw;->mResources:Landroid/content/res/Resources;

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 180
    :cond_3
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method private aq(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 184
    invoke-static {}, Landroid/support/v7/app/AppCompatDelegate;->isCompatVectorFromResourcesEnabled()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 185
    iget-boolean v0, p0, Ldef/clw;->egY:Z

    if-nez v0, :cond_0

    .line 187
    :try_start_0
    invoke-static {}, Ldef/clu;->bbI()Ldef/clu;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ldef/clu;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 189
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 194
    :cond_0
    invoke-static {}, Ldef/cly;->bbP()Ldef/cly;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cly;->bbS()Z

    move-result v0

    if-nez v0, :cond_1

    .line 195
    invoke-static {}, Ldef/cly;->bbP()Ldef/cly;

    move-result-object v0

    invoke-virtual {v0, p2}, Ldef/cly;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 197
    new-instance p1, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p2

    invoke-direct {p1, p2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    return-object p1

    .line 200
    :cond_1
    invoke-static {}, Ldef/cly;->bbP()Ldef/cly;

    move-result-object v0

    invoke-virtual {v0}, Ldef/cly;->bbT()Z

    move-result v0

    if-nez v0, :cond_2

    .line 201
    invoke-static {}, Ldef/cly;->bbP()Ldef/cly;

    move-result-object v0

    invoke-virtual {v0, p2}, Ldef/cly;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_2

    return-object v0

    .line 206
    :cond_2
    iget-object v0, p0, Ldef/clw;->egs:Ldef/clo$c;

    if-eqz v0, :cond_3

    .line 207
    iget-object v0, p0, Ldef/clw;->egs:Ldef/clo$c;

    iget-object v1, p0, Ldef/clw;->egX:Ljava/lang/String;

    invoke-interface {v0, p1, v1, p2}, Ldef/clo$c;->k(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_3

    return-object v0

    .line 212
    :cond_3
    invoke-static {p1, p2}, Landroid/support/v7/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    .line 214
    :cond_4
    invoke-direct {p0, p1, p2}, Ldef/clw;->ap(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method private ar(Landroid/content/Context;I)Landroid/content/res/XmlResourceParser;
    .locals 1

    .line 219
    iget-boolean v0, p0, Ldef/clw;->egY:Z

    if-nez v0, :cond_0

    .line 220
    invoke-direct {p0, p1, p2}, Ldef/clw;->am(Landroid/content/Context;I)I

    move-result v0

    if-eqz v0, :cond_0

    .line 222
    iget-object p1, p0, Ldef/clw;->mResources:Landroid/content/res/Resources;

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p1

    return-object p1

    .line 225
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p1

    return-object p1
.end method

.method public static as(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 252
    invoke-static {}, Ldef/clw;->bbK()Ldef/clw;

    move-result-object v0

    invoke-direct {v0, p0, p1}, Ldef/clw;->aq(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static at(Landroid/content/Context;I)Landroid/content/res/XmlResourceParser;
    .locals 1

    .line 256
    invoke-static {}, Ldef/clw;->bbK()Ldef/clw;

    move-result-object v0

    invoke-direct {v0, p0, p1}, Ldef/clw;->ar(Landroid/content/Context;I)Landroid/content/res/XmlResourceParser;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/content/Context;ILandroid/util/TypedValue;Z)V
    .locals 1
    .param p1    # I
        .annotation build Landroid/support/annotation/AnyRes;
        .end annotation
    .end param

    .line 260
    invoke-static {}, Ldef/clw;->bbK()Ldef/clw;

    move-result-object v0

    invoke-direct {v0, p0, p1, p2, p3}, Ldef/clw;->a(Landroid/content/Context;ILandroid/util/TypedValue;Z)V

    return-void
.end method

.method public static bbK()Ldef/clw;
    .locals 2

    .line 29
    sget-object v0, Ldef/clw;->egV:Ldef/clw;

    if-nez v0, :cond_1

    .line 30
    const-class v0, Ldef/clw;

    monitor-enter v0

    .line 31
    :try_start_0
    sget-object v1, Ldef/clw;->egV:Ldef/clw;

    if-nez v1, :cond_0

    .line 32
    new-instance v1, Ldef/clw;

    invoke-direct {v1}, Ldef/clw;-><init>()V

    sput-object v1, Ldef/clw;->egV:Ldef/clw;

    .line 34
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 36
    :cond_1
    :goto_0
    sget-object v0, Ldef/clw;->egV:Ldef/clw;

    return-object v0
.end method

.method public static getColor(Landroid/content/Context;I)I
    .locals 1

    .line 240
    invoke-static {}, Ldef/clw;->bbK()Ldef/clw;

    move-result-object v0

    invoke-direct {v0, p0, p1}, Ldef/clw;->an(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method public static getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    .locals 1

    .line 244
    invoke-static {}, Ldef/clw;->bbK()Ldef/clw;

    move-result-object v0

    invoke-direct {v0, p0, p1}, Ldef/clw;->ao(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object p0

    return-object p0
.end method

.method public static getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 248
    invoke-static {}, Ldef/clw;->bbK()Ldef/clw;

    move-result-object v0

    invoke-direct {v0, p0, p1}, Ldef/clw;->ap(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a(Landroid/content/res/Resources;Ljava/lang/String;Ljava/lang/String;Ldef/clo$c;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 54
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 58
    :cond_0
    iput-object p1, p0, Ldef/clw;->mResources:Landroid/content/res/Resources;

    .line 59
    iput-object p2, p0, Ldef/clw;->egW:Ljava/lang/String;

    .line 60
    iput-object p3, p0, Ldef/clw;->egX:Ljava/lang/String;

    .line 61
    iput-object p4, p0, Ldef/clw;->egs:Ldef/clo$c;

    const/4 p1, 0x0

    .line 62
    iput-boolean p1, p0, Ldef/clw;->egY:Z

    .line 63
    invoke-static {}, Ldef/cly;->bbP()Ldef/cly;

    move-result-object p1

    invoke-virtual {p1}, Ldef/cly;->bbJ()V

    .line 64
    invoke-static {}, Ldef/clu;->bbI()Ldef/clu;

    move-result-object p1

    invoke-virtual {p1}, Ldef/clu;->bbJ()V

    return-void

    .line 55
    :cond_1
    :goto_0
    invoke-virtual {p0, p4}, Ldef/clw;->b(Ldef/clo$c;)V

    return-void
.end method

.method public b(Ldef/clo$c;)V
    .locals 1

    .line 44
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    invoke-virtual {v0}, Ldef/clo;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Ldef/clw;->mResources:Landroid/content/res/Resources;

    const-string v0, ""

    .line 45
    iput-object v0, p0, Ldef/clw;->egW:Ljava/lang/String;

    const-string v0, ""

    .line 46
    iput-object v0, p0, Ldef/clw;->egX:Ljava/lang/String;

    .line 47
    iput-object p1, p0, Ldef/clw;->egs:Ldef/clo$c;

    const/4 p1, 0x1

    .line 48
    iput-boolean p1, p0, Ldef/clw;->egY:Z

    .line 49
    invoke-static {}, Ldef/cly;->bbP()Ldef/cly;

    move-result-object p1

    invoke-virtual {p1}, Ldef/cly;->bbJ()V

    .line 50
    invoke-static {}, Ldef/clu;->bbI()Ldef/clu;

    move-result-object p1

    invoke-virtual {p1}, Ldef/clu;->bbJ()V

    return-void
.end method

.method public bbL()Landroid/content/res/Resources;
    .locals 1

    .line 68
    iget-object v0, p0, Ldef/clw;->mResources:Landroid/content/res/Resources;

    return-object v0
.end method

.method public bbM()Ljava/lang/String;
    .locals 1

    .line 72
    iget-object v0, p0, Ldef/clw;->egW:Ljava/lang/String;

    return-object v0
.end method

.method public bbN()Z
    .locals 1

    .line 76
    iget-boolean v0, p0, Ldef/clw;->egY:Z

    return v0
.end method

.method public getColor(I)I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 81
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    invoke-virtual {v0}, Ldef/clo;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/clw;->getColor(Landroid/content/Context;I)I

    move-result p1

    return p1
.end method

.method public getColorStateList(I)Landroid/content/res/ColorStateList;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 91
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    invoke-virtual {v0}, Ldef/clo;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/clw;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1
.end method

.method public getDrawable(I)Landroid/graphics/drawable/Drawable;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 86
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    invoke-virtual {v0}, Ldef/clo;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Ldef/clw;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public reset()V
    .locals 2

    .line 40
    invoke-static {}, Ldef/clo;->bbb()Ldef/clo;

    move-result-object v0

    invoke-virtual {v0}, Ldef/clo;->bbd()Landroid/util/SparseArray;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldef/clo$c;

    invoke-virtual {p0, v0}, Ldef/clw;->b(Ldef/clo$c;)V

    return-void
.end method
