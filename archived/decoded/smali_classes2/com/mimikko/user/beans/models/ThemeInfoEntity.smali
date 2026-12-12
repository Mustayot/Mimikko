.class public Lcom/mimikko/user/beans/models/ThemeInfoEntity;
.super Lcom/mimikko/user/beans/models/ThemeInfo;
.source "ThemeInfoEntity.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Lio/requery/v;


# static fields
.field public static final $TYPE:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
            ">;"
        }
    .end annotation
.end field

.field private static final PARCELER:Ldef/bor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bor<",
            "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final SKIN_ALPHA:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final SKIN_FUZZY:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final SKIN_IMG_URL:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SKIN_THEME_COLOR:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final SKIN_TYPE:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final THEME_ID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final transient $proxy:Lio/requery/proxy/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/i<",
            "Lcom/mimikko/user/beans/models/ThemeInfoEntity;",
            ">;"
        }
    .end annotation
.end field

.field private $skinAlpha_state:Lio/requery/proxy/PropertyState;

.field private $skinFuzzy_state:Lio/requery/proxy/PropertyState;

.field private $skinImgUrl_state:Lio/requery/proxy/PropertyState;

.field private $skinThemeColor_state:Lio/requery/proxy/PropertyState;

.field private $skinType_state:Lio/requery/proxy/PropertyState;

.field private $themeId_state:Lio/requery/proxy/PropertyState;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 25
    new-instance v0, Lio/requery/meta/b;

    const-string v1, "themeId"

    const-class v2, Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity$2;

    invoke-direct {v1}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$2;-><init>()V

    .line 27
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v1, "themeId"

    .line 38
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity$1;

    invoke-direct {v1}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$1;-><init>()V

    .line 39
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const/4 v1, 0x1

    .line 50
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->ge(Z)Lio/requery/meta/b;

    move-result-object v0

    const/4 v2, 0x0

    .line 51
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 52
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 53
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 54
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 55
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 56
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->THEME_ID:Lio/requery/meta/n;

    .line 58
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "skinFuzzy"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/ThemeInfoEntity$4;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$4;-><init>()V

    .line 60
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "skinFuzzy"

    .line 81
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/ThemeInfoEntity$3;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$3;-><init>()V

    .line 82
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 93
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 94
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 95
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 96
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 97
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 98
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_FUZZY:Lio/requery/meta/n;

    .line 100
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "skinAlpha"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/ThemeInfoEntity$6;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$6;-><init>()V

    .line 102
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "skinAlpha"

    .line 123
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/ThemeInfoEntity$5;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$5;-><init>()V

    .line 124
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 135
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 136
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 137
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 138
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 139
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_ALPHA:Lio/requery/meta/n;

    .line 142
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "skinType"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/ThemeInfoEntity$8;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$8;-><init>()V

    .line 144
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "skinType"

    .line 165
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/ThemeInfoEntity$7;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$7;-><init>()V

    .line 166
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 177
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 178
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 179
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 180
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 181
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 182
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_TYPE:Lio/requery/meta/n;

    .line 184
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "skinImgUrl"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/ThemeInfoEntity$10;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$10;-><init>()V

    .line 186
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "skinImgUrl"

    .line 197
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/ThemeInfoEntity$9;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$9;-><init>()V

    .line 198
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 209
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 210
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 211
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 212
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 213
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 214
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_IMG_URL:Lio/requery/meta/n;

    .line 216
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "skinThemeColor"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/user/beans/models/ThemeInfoEntity$12;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$12;-><init>()V

    .line 218
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "skinThemeColor"

    .line 239
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/user/beans/models/ThemeInfoEntity$11;

    invoke-direct {v3}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$11;-><init>()V

    .line 240
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 251
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 252
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 253
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 254
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 255
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 256
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_THEME_COLOR:Lio/requery/meta/n;

    .line 258
    new-instance v0, Lio/requery/meta/s;

    const-class v3, Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    const-string v4, "ThemeInfo"

    invoke-direct {v0, v3, v4}, Lio/requery/meta/s;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    const-class v3, Lcom/mimikko/user/beans/models/ThemeInfo;

    .line 259
    invoke-virtual {v0, v3}, Lio/requery/meta/s;->ar(Ljava/lang/Class;)Lio/requery/meta/s;

    move-result-object v0

    .line 260
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->gj(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 261
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gk(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 262
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gl(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 263
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gm(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 264
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gn(Z)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity$14;

    invoke-direct {v1}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$14;-><init>()V

    .line 265
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->e(Ldef/btu;)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity$13;

    invoke-direct {v1}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$13;-><init>()V

    .line 271
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Ldef/bts;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_ALPHA:Lio/requery/meta/n;

    .line 277
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_THEME_COLOR:Lio/requery/meta/n;

    .line 278
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_IMG_URL:Lio/requery/meta/n;

    .line 279
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_TYPE:Lio/requery/meta/n;

    .line 280
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->THEME_ID:Lio/requery/meta/n;

    .line 281
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_FUZZY:Lio/requery/meta/n;

    .line 282
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    .line 283
    invoke-virtual {v0}, Lio/requery/meta/s;->aHo()Lio/requery/meta/r;

    move-result-object v0

    sput-object v0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$TYPE:Lio/requery/meta/r;

    .line 285
    new-instance v0, Lcom/mimikko/user/beans/models/ThemeInfoEntity$15;

    invoke-direct {v0}, Lcom/mimikko/user/beans/models/ThemeInfoEntity$15;-><init>()V

    sput-object v0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 297
    new-instance v0, Ldef/bor;

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$TYPE:Lio/requery/meta/r;

    invoke-direct {v0, v1}, Ldef/bor;-><init>(Lio/requery/meta/r;)V

    sput-object v0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->PARCELER:Ldef/bor;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 313
    invoke-direct {p0}, Lcom/mimikko/user/beans/models/ThemeInfo;-><init>()V

    .line 311
    new-instance v0, Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$TYPE:Lio/requery/meta/r;

    invoke-direct {v0, p0, v1}, Lio/requery/proxy/i;-><init>(Ljava/lang/Object;Lio/requery/meta/r;)V

    iput-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    return-void
.end method

.method static synthetic access$000(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$themeId_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$002(Lcom/mimikko/user/beans/models/ThemeInfoEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$themeId_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$100(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$skinFuzzy_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$102(Lcom/mimikko/user/beans/models/ThemeInfoEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$skinFuzzy_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$200(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$skinAlpha_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$202(Lcom/mimikko/user/beans/models/ThemeInfoEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$skinAlpha_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$300(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$skinType_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$302(Lcom/mimikko/user/beans/models/ThemeInfoEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$skinType_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$400(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$skinImgUrl_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$402(Lcom/mimikko/user/beans/models/ThemeInfoEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$skinImgUrl_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$500(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$skinThemeColor_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$502(Lcom/mimikko/user/beans/models/ThemeInfoEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$skinThemeColor_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$600(Lcom/mimikko/user/beans/models/ThemeInfoEntity;)Lio/requery/proxy/i;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    return-object p0
.end method

.method static synthetic access$700()Ldef/bor;
    .locals 1

    .line 24
    sget-object v0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->PARCELER:Ldef/bor;

    return-object v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 372
    instance-of v0, p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;

    iget-object p1, p1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {p1, v0}, Lio/requery/proxy/i;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public getSkinAlpha()I
    .locals 2

    .line 336
    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_ALPHA:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getSkinFuzzy()I
    .locals 2

    .line 327
    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_FUZZY:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getSkinImgUrl()Ljava/lang/String;
    .locals 2

    .line 354
    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_IMG_URL:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getSkinThemeColor()I
    .locals 2

    .line 363
    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_THEME_COLOR:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getSkinType()I
    .locals 2

    .line 345
    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_TYPE:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getThemeId()Ljava/lang/String;
    .locals 2

    .line 318
    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->THEME_ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 377
    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->hashCode()I

    move-result v0

    return v0
.end method

.method public setSkinAlpha(I)V
    .locals 2

    .line 340
    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_ALPHA:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setSkinFuzzy(I)V
    .locals 2

    .line 331
    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_FUZZY:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setSkinImgUrl(Ljava/lang/String;)V
    .locals 2

    .line 358
    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_IMG_URL:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setSkinThemeColor(I)V
    .locals 2

    .line 367
    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_THEME_COLOR:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setSkinType(I)V
    .locals 2

    .line 349
    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->SKIN_TYPE:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setThemeId(Ljava/lang/String;)V
    .locals 2

    .line 322
    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->THEME_ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 382
    iget-object v0, p0, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 392
    sget-object p2, Lcom/mimikko/user/beans/models/ThemeInfoEntity;->PARCELER:Ldef/bor;

    invoke-virtual {p2, p0, p1}, Ldef/bor;->a(Ljava/lang/Object;Landroid/os/Parcel;)V

    return-void
.end method
