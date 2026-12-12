.class public Ldef/auk;
.super Ljava/lang/Object;
.source "ModelSettingJson.java"

# interfaces
.implements Ldef/auj;


# static fields
.field private static final ID:Ljava/lang/String; = "id"

.field public static final MODEL:Ljava/lang/String; = "model"

.field private static final NAME:Ljava/lang/String; = "name"

.field private static final VALUE:Ljava/lang/String; = "val"

.field private static final bPT:Ljava/lang/String; = "textures"

.field public static final bPU:Ljava/lang/String; = "hit_areas"

.field public static final bPV:Ljava/lang/String; = "physics"

.field public static final bPW:Ljava/lang/String; = "pose"

.field private static final bPX:Ljava/lang/String; = "expressions"

.field private static final bPY:Ljava/lang/String; = "mouthstates"

.field private static final bPZ:Ljava/lang/String; = "motions"

.field private static final bQa:Ljava/lang/String; = "sound"

.field private static final bQb:Ljava/lang/String; = "fade_in"

.field private static final bQc:Ljava/lang/String; = "fade_out"

.field private static final bQd:Ljava/lang/String; = "file"

.field private static final bQe:Ljava/lang/String; = "init_parts_visible"

.field private static final bQf:Ljava/lang/String; = "init_param"

.field private static final bQg:Ljava/lang/String; = "layout"


# instance fields
.field private bPS:Ldef/bvh$a;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    invoke-static {p1}, Ldef/bvj;->I(Ljava/io/InputStream;)[B

    move-result-object p1

    .line 42
    invoke-static {p1}, Ldef/bvh;->aj([B)Ldef/bvh$a;

    move-result-object p1

    iput-object p1, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    return-void
.end method


# virtual methods
.method public YC()Ljava/lang/String;
    .locals 2

    .line 63
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "name"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 65
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "name"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public YD()Ljava/lang/String;
    .locals 2

    .line 70
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "model"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 72
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "model"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public YE()I
    .locals 2

    .line 77
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "textures"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 79
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "textures"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public YF()[Ljava/lang/String;
    .locals 3

    .line 244
    invoke-virtual {p0}, Ldef/auk;->YE()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 245
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 246
    invoke-virtual {p0, v1}, Ldef/auk;->jz(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public YG()Ljava/lang/String;
    .locals 2

    .line 89
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "hit_areas"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 91
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "hit_areas"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public YH()Ljava/lang/String;
    .locals 2

    .line 96
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "physics"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 98
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "physics"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public YI()Ljava/lang/String;
    .locals 2

    .line 103
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "pose"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 105
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "pose"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public YJ()I
    .locals 2

    .line 210
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "expressions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 212
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "expressions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public YK()[Ljava/lang/String;
    .locals 3

    .line 253
    invoke-virtual {p0}, Ldef/auk;->YJ()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 254
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 255
    invoke-virtual {p0, v1}, Ldef/auk;->jA(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public YL()[Ljava/lang/String;
    .locals 3

    .line 262
    invoke-virtual {p0}, Ldef/auk;->YJ()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 263
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 264
    invoke-virtual {p0, v1}, Ldef/auk;->jB(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public YM()I
    .locals 2

    .line 227
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "mouthstates"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 229
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "mouthstates"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public YN()[Ljava/lang/String;
    .locals 3

    .line 271
    invoke-virtual {p0}, Ldef/auk;->YM()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 272
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 273
    invoke-virtual {p0, v1}, Ldef/auk;->jC(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public YO()[Ljava/lang/String;
    .locals 3

    .line 280
    invoke-virtual {p0}, Ldef/auk;->YM()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 281
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 282
    invoke-virtual {p0, v1}, Ldef/auk;->jD(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public YP()[Ljava/lang/String;
    .locals 4

    .line 141
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "motions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 143
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v2, "motions"

    invoke-virtual {v0, v2}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, v1}, Ldef/bvh$a;->w(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v0

    .line 145
    array-length v2, v0

    if-nez v2, :cond_1

    return-object v1

    .line 148
    :cond_1
    array-length v1, v0

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 150
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_2

    .line 151
    aget-object v3, v0, v2

    check-cast v3, Ljava/lang/String;

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method public YQ()I
    .locals 2

    .line 175
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "init_param"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 177
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "init_param"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public YR()I
    .locals 2

    .line 193
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "init_parts_visible"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 195
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "init_parts_visible"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public YS()[Ljava/lang/String;
    .locals 7

    .line 288
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "motions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 291
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 293
    iget-object v2, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v3, "motions"

    invoke-virtual {v2, v3}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v2

    invoke-virtual {v2, v1}, Ldef/bvh$a;->w(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v2

    .line 294
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 297
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ldef/bvh$a;

    invoke-virtual {v3, v1}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v3

    .line 299
    :goto_0
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 300
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ldef/bvh$a;

    const-string v6, "sound"

    .line 301
    invoke-virtual {v5, v6}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 303
    invoke-virtual {v5}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 308
    :cond_3
    new-array v1, v4, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public eU(Ljava/lang/String;)I
    .locals 2

    .line 110
    invoke-virtual {p0, p1}, Ldef/auk;->eV(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 112
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "motions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ldef/bvh$a;->H(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    return p1
.end method

.method public eV(Ljava/lang/String;)Z
    .locals 2

    .line 46
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "motions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public jA(I)Ljava/lang/String;
    .locals 2

    .line 217
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "expressions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string v0, "file"

    invoke-virtual {p1, v0}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public jB(I)Ljava/lang/String;
    .locals 2

    .line 222
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "expressions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string v0, "name"

    invoke-virtual {p1, v0}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public jC(I)Ljava/lang/String;
    .locals 2

    .line 234
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "mouthstates"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string v0, "file"

    invoke-virtual {p1, v0}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public jD(I)Ljava/lang/String;
    .locals 2

    .line 239
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "mouthstates"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string v0, "name"

    invoke-virtual {p1, v0}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public jE(I)F
    .locals 2

    .line 182
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "init_param"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string v0, "val"

    invoke-virtual {p1, v0}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bvh$a;->aMi()F

    move-result p1

    return p1
.end method

.method public jF(I)Ljava/lang/String;
    .locals 2

    .line 187
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "init_param"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string v0, "id"

    invoke-virtual {p1, v0}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public jG(I)F
    .locals 2

    .line 200
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "init_parts_visible"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string v0, "val"

    invoke-virtual {p1, v0}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bvh$a;->aMi()F

    move-result p1

    return p1
.end method

.method public jH(I)Ljava/lang/String;
    .locals 2

    .line 205
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "init_parts_visible"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string v0, "id"

    invoke-virtual {p1, v0}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public jz(I)Ljava/lang/String;
    .locals 2

    .line 84
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "textures"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public q(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 117
    invoke-virtual {p0, p1}, Ldef/auk;->eV(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 119
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "motions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string p2, "file"

    invoke-virtual {p1, p2}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public r(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 124
    invoke-virtual {p0, p1, p2}, Ldef/auk;->u(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 126
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "motions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string p2, "sound"

    invoke-virtual {p1, p2}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bvh$a;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public s(Ljava/lang/String;I)I
    .locals 2

    .line 131
    invoke-virtual {p0, p1, p2}, Ldef/auk;->v(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_0

    const/16 p1, 0x3e8

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "motions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string p2, "fade_in"

    invoke-virtual {p1, p2}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bvh$a;->toInt()I

    move-result p1

    :goto_0
    return p1
.end method

.method public t(Ljava/lang/String;I)I
    .locals 2

    .line 136
    invoke-virtual {p0, p1, p2}, Ldef/auk;->w(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_0

    const/16 p1, 0x3e8

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "motions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string p2, "fade_out"

    invoke-virtual {p1, p2}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1}, Ldef/bvh$a;->toInt()I

    move-result p1

    :goto_0
    return p1
.end method

.method public t(Ljava/util/Map;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;)Z"
        }
    .end annotation

    .line 159
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "layout"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 163
    :cond_0
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v2, "layout"

    invoke-virtual {v0, v2}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ldef/bvh$a;->w(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    .line 164
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v2, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 166
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 167
    aget-object v2, v0, v1

    iget-object v3, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v4, "layout"

    invoke-virtual {v3, v4}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v3

    aget-object v4, v0, v1

    invoke-virtual {v3, v4}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v3

    invoke-virtual {v3}, Ldef/bvh$a;->aMi()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public u(Ljava/lang/String;I)Z
    .locals 2

    .line 50
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "motions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string p2, "sound"

    invoke-virtual {p1, p2}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public v(Ljava/lang/String;I)Z
    .locals 2

    .line 54
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "motions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string p2, "fade_in"

    invoke-virtual {p1, p2}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public w(Ljava/lang/String;I)Z
    .locals 2

    .line 58
    iget-object v0, p0, Ldef/auk;->bPS:Ldef/bvh$a;

    const-string v1, "motions"

    invoke-virtual {v0, v1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object v0

    invoke-virtual {v0, p1}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Ldef/bvh$a;->rl(I)Ldef/bvh$a;

    move-result-object p1

    const-string p2, "fade_out"

    invoke-virtual {p1, p2}, Ldef/bvh$a;->mT(Ljava/lang/String;)Ldef/bvh$a;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
