.class public Lcom/mimikko/servant/models/ServantEntity;
.super Ljava/lang/Object;
.source "ServantEntity.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Lcom/mimikko/servant/models/Servant;
.implements Lio/requery/v;


# static fields
.field public static final $TYPE:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "Lcom/mimikko/servant/models/ServantEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final COVER:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/mimikko/servant/models/ServantEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final ID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final LANGUAGE:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final MAX_LEVEL:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantEntity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final NAME:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PARCELER:Ldef/bor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldef/bor<",
            "Lcom/mimikko/servant/models/ServantEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final VIEW_MATRIX:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantEntity;",
            "Lcom/mimikko/servant/beans/ViewMatrix;",
            ">;"
        }
    .end annotation
.end field

.field public static final VIEW_MATRIX1:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantEntity;",
            "Lcom/mimikko/servant/beans/ViewMatrix;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private $cover_state:Lio/requery/proxy/PropertyState;

.field private $id_state:Lio/requery/proxy/PropertyState;

.field private $language_state:Lio/requery/proxy/PropertyState;

.field private $maxLevel_state:Lio/requery/proxy/PropertyState;

.field private $name_state:Lio/requery/proxy/PropertyState;

.field private final transient $proxy:Lio/requery/proxy/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/i<",
            "Lcom/mimikko/servant/models/ServantEntity;",
            ">;"
        }
    .end annotation
.end field

.field private $viewMatrix1_state:Lio/requery/proxy/PropertyState;

.field private $viewMatrix_state:Lio/requery/proxy/PropertyState;

.field private cover:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private language:Ljava/lang/String;

.field private maxLevel:I

.field private name:Ljava/lang/String;

.field private viewMatrix:Lcom/mimikko/servant/beans/ViewMatrix;

.field private viewMatrix1:Lcom/mimikko/servant/beans/ViewMatrix;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 26
    new-instance v0, Lio/requery/meta/b;

    const-string v1, "id"

    const-class v2, Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v1, Lcom/mimikko/servant/models/ServantEntity$2;

    invoke-direct {v1}, Lcom/mimikko/servant/models/ServantEntity$2;-><init>()V

    .line 28
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v1, "getId"

    .line 39
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/models/ServantEntity$1;

    invoke-direct {v1}, Lcom/mimikko/servant/models/ServantEntity$1;-><init>()V

    .line 40
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const/4 v1, 0x1

    .line 51
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->ge(Z)Lio/requery/meta/b;

    move-result-object v0

    const/4 v2, 0x0

    .line 52
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 53
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 54
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 55
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 56
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 57
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantEntity;->ID:Lio/requery/meta/n;

    .line 59
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "viewMatrix"

    const-class v4, Lcom/mimikko/servant/beans/ViewMatrix;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantEntity$4;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantEntity$4;-><init>()V

    .line 61
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getViewMatrix"

    .line 72
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantEntity$3;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantEntity$3;-><init>()V

    .line 73
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 84
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 85
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 86
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 87
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 88
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/utils/h;

    invoke-direct {v3}, Lcom/mimikko/servant/utils/h;-><init>()V

    .line 89
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->a(Lio/requery/d;)Lio/requery/meta/b;

    move-result-object v0

    .line 90
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantEntity;->VIEW_MATRIX:Lio/requery/meta/n;

    .line 92
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "viewMatrix1"

    const-class v4, Lcom/mimikko/servant/beans/ViewMatrix;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantEntity$6;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantEntity$6;-><init>()V

    .line 94
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getViewMatrix1"

    .line 105
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantEntity$5;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantEntity$5;-><init>()V

    .line 106
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 117
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 118
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 119
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 120
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 121
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/utils/h;

    invoke-direct {v3}, Lcom/mimikko/servant/utils/h;-><init>()V

    .line 122
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->a(Lio/requery/d;)Lio/requery/meta/b;

    move-result-object v0

    .line 123
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantEntity;->VIEW_MATRIX1:Lio/requery/meta/n;

    .line 125
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "name"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantEntity$8;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantEntity$8;-><init>()V

    .line 127
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getName"

    .line 138
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantEntity$7;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantEntity$7;-><init>()V

    .line 139
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 150
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 151
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 152
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 153
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 154
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 155
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantEntity;->NAME:Lio/requery/meta/n;

    .line 157
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "cover"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantEntity$10;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantEntity$10;-><init>()V

    .line 159
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getCover"

    .line 170
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantEntity$9;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantEntity$9;-><init>()V

    .line 171
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 182
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 183
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 184
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 185
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 186
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 187
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantEntity;->COVER:Lio/requery/meta/n;

    .line 189
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "maxLevel"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantEntity$12;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantEntity$12;-><init>()V

    .line 191
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getMaxLevel"

    .line 212
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantEntity$11;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantEntity$11;-><init>()V

    .line 213
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 224
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 225
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 226
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 227
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 228
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 229
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantEntity;->MAX_LEVEL:Lio/requery/meta/n;

    .line 231
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "language"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantEntity$14;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantEntity$14;-><init>()V

    .line 233
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "getLanguage"

    .line 244
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantEntity$13;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantEntity$13;-><init>()V

    .line 245
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 256
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 257
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 258
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 259
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 260
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 261
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantEntity;->LANGUAGE:Lio/requery/meta/n;

    .line 263
    new-instance v0, Lio/requery/meta/s;

    const-class v3, Lcom/mimikko/servant/models/ServantEntity;

    const-string v4, "Servant"

    invoke-direct {v0, v3, v4}, Lio/requery/meta/s;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    const-class v3, Lcom/mimikko/servant/models/Servant;

    .line 264
    invoke-virtual {v0, v3}, Lio/requery/meta/s;->ar(Ljava/lang/Class;)Lio/requery/meta/s;

    move-result-object v0

    .line 265
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->gj(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 266
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gk(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 267
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gl(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 268
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gm(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 269
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gn(Z)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/models/ServantEntity$16;

    invoke-direct {v1}, Lcom/mimikko/servant/models/ServantEntity$16;-><init>()V

    .line 270
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->e(Ldef/btu;)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/models/ServantEntity$15;

    invoke-direct {v1}, Lcom/mimikko/servant/models/ServantEntity$15;-><init>()V

    .line 276
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Ldef/bts;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->LANGUAGE:Lio/requery/meta/n;

    .line 282
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->COVER:Lio/requery/meta/n;

    .line 283
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->VIEW_MATRIX1:Lio/requery/meta/n;

    .line 284
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->VIEW_MATRIX:Lio/requery/meta/n;

    .line 285
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->ID:Lio/requery/meta/n;

    .line 286
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->MAX_LEVEL:Lio/requery/meta/n;

    .line 287
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->NAME:Lio/requery/meta/n;

    .line 288
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    .line 289
    invoke-virtual {v0}, Lio/requery/meta/s;->aHo()Lio/requery/meta/r;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantEntity;->$TYPE:Lio/requery/meta/r;

    .line 291
    new-instance v0, Lcom/mimikko/servant/models/ServantEntity$17;

    invoke-direct {v0}, Lcom/mimikko/servant/models/ServantEntity$17;-><init>()V

    sput-object v0, Lcom/mimikko/servant/models/ServantEntity;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 303
    new-instance v0, Ldef/bor;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->$TYPE:Lio/requery/meta/r;

    invoke-direct {v0, v1}, Ldef/bor;-><init>(Lio/requery/meta/r;)V

    sput-object v0, Lcom/mimikko/servant/models/ServantEntity;->PARCELER:Ldef/bor;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 335
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 333
    new-instance v0, Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->$TYPE:Lio/requery/meta/r;

    invoke-direct {v0, p0, v1}, Lio/requery/proxy/i;-><init>(Ljava/lang/Object;Lio/requery/meta/r;)V

    iput-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    return-void
.end method

.method static synthetic access$000(Lcom/mimikko/servant/models/ServantEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantEntity;->$id_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$002(Lcom/mimikko/servant/models/ServantEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantEntity;->$id_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$100(Lcom/mimikko/servant/models/ServantEntity;)Ljava/lang/String;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantEntity;->id:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/mimikko/servant/models/ServantEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantEntity;->$maxLevel_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/mimikko/servant/models/ServantEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantEntity;->$maxLevel_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$102(Lcom/mimikko/servant/models/ServantEntity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantEntity;->id:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/mimikko/servant/models/ServantEntity;)I
    .locals 0

    .line 25
    iget p0, p0, Lcom/mimikko/servant/models/ServantEntity;->maxLevel:I

    return p0
.end method

.method static synthetic access$1102(Lcom/mimikko/servant/models/ServantEntity;I)I
    .locals 0

    .line 25
    iput p1, p0, Lcom/mimikko/servant/models/ServantEntity;->maxLevel:I

    return p1
.end method

.method static synthetic access$1200(Lcom/mimikko/servant/models/ServantEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantEntity;->$language_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/mimikko/servant/models/ServantEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantEntity;->$language_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/mimikko/servant/models/ServantEntity;)Ljava/lang/String;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantEntity;->language:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1302(Lcom/mimikko/servant/models/ServantEntity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantEntity;->language:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/mimikko/servant/models/ServantEntity;)Lio/requery/proxy/i;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    return-object p0
.end method

.method static synthetic access$1500()Ldef/bor;
    .locals 1

    .line 25
    sget-object v0, Lcom/mimikko/servant/models/ServantEntity;->PARCELER:Ldef/bor;

    return-object v0
.end method

.method static synthetic access$200(Lcom/mimikko/servant/models/ServantEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantEntity;->$viewMatrix_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$202(Lcom/mimikko/servant/models/ServantEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantEntity;->$viewMatrix_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$300(Lcom/mimikko/servant/models/ServantEntity;)Lcom/mimikko/servant/beans/ViewMatrix;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantEntity;->viewMatrix:Lcom/mimikko/servant/beans/ViewMatrix;

    return-object p0
.end method

.method static synthetic access$302(Lcom/mimikko/servant/models/ServantEntity;Lcom/mimikko/servant/beans/ViewMatrix;)Lcom/mimikko/servant/beans/ViewMatrix;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantEntity;->viewMatrix:Lcom/mimikko/servant/beans/ViewMatrix;

    return-object p1
.end method

.method static synthetic access$400(Lcom/mimikko/servant/models/ServantEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantEntity;->$viewMatrix1_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$402(Lcom/mimikko/servant/models/ServantEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantEntity;->$viewMatrix1_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$500(Lcom/mimikko/servant/models/ServantEntity;)Lcom/mimikko/servant/beans/ViewMatrix;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantEntity;->viewMatrix1:Lcom/mimikko/servant/beans/ViewMatrix;

    return-object p0
.end method

.method static synthetic access$502(Lcom/mimikko/servant/models/ServantEntity;Lcom/mimikko/servant/beans/ViewMatrix;)Lcom/mimikko/servant/beans/ViewMatrix;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantEntity;->viewMatrix1:Lcom/mimikko/servant/beans/ViewMatrix;

    return-object p1
.end method

.method static synthetic access$600(Lcom/mimikko/servant/models/ServantEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantEntity;->$name_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$602(Lcom/mimikko/servant/models/ServantEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantEntity;->$name_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$700(Lcom/mimikko/servant/models/ServantEntity;)Ljava/lang/String;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantEntity;->name:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$702(Lcom/mimikko/servant/models/ServantEntity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantEntity;->name:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$800(Lcom/mimikko/servant/models/ServantEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantEntity;->$cover_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$802(Lcom/mimikko/servant/models/ServantEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantEntity;->$cover_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$900(Lcom/mimikko/servant/models/ServantEntity;)Ljava/lang/String;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantEntity;->cover:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$902(Lcom/mimikko/servant/models/ServantEntity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantEntity;->cover:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 403
    instance-of v0, p1, Lcom/mimikko/servant/models/ServantEntity;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/mimikko/servant/models/ServantEntity;

    iget-object p1, p1, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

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

.method public getCover()Ljava/lang/String;
    .locals 2

    .line 376
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->COVER:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 2

    .line 340
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 2

    .line 394
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->LANGUAGE:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getMaxLevel()I
    .locals 2

    .line 385
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->MAX_LEVEL:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 2

    .line 367
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->NAME:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getViewMatrix()Lcom/mimikko/servant/beans/ViewMatrix;
    .locals 2

    .line 349
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->VIEW_MATRIX:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/beans/ViewMatrix;

    return-object v0
.end method

.method public getViewMatrix1()Lcom/mimikko/servant/beans/ViewMatrix;
    .locals 2

    .line 358
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->VIEW_MATRIX1:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mimikko/servant/beans/ViewMatrix;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 408
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->hashCode()I

    move-result v0

    return v0
.end method

.method public setCover(Ljava/lang/String;)V
    .locals 2

    .line 380
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->COVER:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 2

    .line 344
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setLanguage(Ljava/lang/String;)V
    .locals 2

    .line 398
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->LANGUAGE:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setMaxLevel(I)V
    .locals 2

    .line 389
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->MAX_LEVEL:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 2

    .line 371
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->NAME:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setViewMatrix(Lcom/mimikko/servant/beans/ViewMatrix;)V
    .locals 2

    .line 353
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->VIEW_MATRIX:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setViewMatrix1(Lcom/mimikko/servant/beans/ViewMatrix;)V
    .locals 2

    .line 362
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantEntity;->VIEW_MATRIX1:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 413
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 423
    sget-object p2, Lcom/mimikko/servant/models/ServantEntity;->PARCELER:Ldef/bor;

    invoke-virtual {p2, p0, p1}, Ldef/bor;->a(Ljava/lang/Object;Landroid/os/Parcel;)V

    return-void
.end method
