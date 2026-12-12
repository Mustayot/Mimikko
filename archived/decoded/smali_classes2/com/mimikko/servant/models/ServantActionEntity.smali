.class public Lcom/mimikko/servant/models/ServantActionEntity;
.super Lcom/mimikko/servant/models/ServantAction;
.source "ServantActionEntity.java"

# interfaces
.implements Lio/requery/v;


# static fields
.field public static final $TYPE:Lio/requery/meta/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/r<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            ">;"
        }
    .end annotation
.end field

.field public static final CATEGORY_ID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final DOC:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final DUR_MSEC:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final FADE_IN_MSEC:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final FADE_OUT_MSEC:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final ID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public static final LANGUAGE:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final LEVEL:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final MOTION_PATH:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final NICKNAME:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SERVANT_ID:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SOUND_PATH:Lio/requery/meta/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/meta/n<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private $categoryId_state:Lio/requery/proxy/PropertyState;

.field private $doc_state:Lio/requery/proxy/PropertyState;

.field private $durMsec_state:Lio/requery/proxy/PropertyState;

.field private $fadeInMsec_state:Lio/requery/proxy/PropertyState;

.field private $fadeOutMsec_state:Lio/requery/proxy/PropertyState;

.field private $id_state:Lio/requery/proxy/PropertyState;

.field private $language_state:Lio/requery/proxy/PropertyState;

.field private $level_state:Lio/requery/proxy/PropertyState;

.field private $motionPath_state:Lio/requery/proxy/PropertyState;

.field private $nickname_state:Lio/requery/proxy/PropertyState;

.field private final transient $proxy:Lio/requery/proxy/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/requery/proxy/i<",
            "Lcom/mimikko/servant/models/ServantActionEntity;",
            ">;"
        }
    .end annotation
.end field

.field private $servantId_state:Lio/requery/proxy/PropertyState;

.field private $soundPath_state:Lio/requery/proxy/PropertyState;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 22
    new-instance v0, Lio/requery/meta/b;

    const-string v1, "id"

    const-class v2, Ljava/lang/Long;

    invoke-direct {v0, v1, v2}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v1, Lcom/mimikko/servant/models/ServantActionEntity$2;

    invoke-direct {v1}, Lcom/mimikko/servant/models/ServantActionEntity$2;-><init>()V

    .line 24
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v1, "id"

    .line 35
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/models/ServantActionEntity$1;

    invoke-direct {v1}, Lcom/mimikko/servant/models/ServantActionEntity$1;-><init>()V

    .line 36
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const/4 v1, 0x1

    .line 47
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->ge(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 48
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 49
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    const/4 v2, 0x0

    .line 50
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 51
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 52
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 53
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantActionEntity;->ID:Lio/requery/meta/n;

    .line 55
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "lan"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$4;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$4;-><init>()V

    .line 57
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "language"

    .line 68
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$3;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$3;-><init>()V

    .line 69
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 80
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 81
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 82
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 83
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 84
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 85
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    .line 87
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "servantId"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$6;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$6;-><init>()V

    .line 89
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "servantId"

    .line 100
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$5;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$5;-><init>()V

    .line 101
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 112
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 113
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 114
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 115
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 116
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 117
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    .line 119
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "categoryId"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$8;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$8;-><init>()V

    .line 121
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "categoryId"

    .line 132
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$7;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$7;-><init>()V

    .line 133
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 144
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 145
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 146
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 147
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 148
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 149
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantActionEntity;->CATEGORY_ID:Lio/requery/meta/n;

    .line 151
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "doc"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$10;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$10;-><init>()V

    .line 153
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "doc"

    .line 164
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$9;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$9;-><init>()V

    .line 165
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 176
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 177
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 178
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 179
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 180
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 181
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantActionEntity;->DOC:Lio/requery/meta/n;

    .line 183
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "level"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$12;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$12;-><init>()V

    .line 185
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "level"

    .line 208
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$11;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$11;-><init>()V

    .line 209
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 220
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 221
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 222
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 223
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 224
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 225
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantActionEntity;->LEVEL:Lio/requery/meta/n;

    .line 227
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "fadeInMsec"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$14;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$14;-><init>()V

    .line 229
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "fadeInMsec"

    .line 252
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$13;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$13;-><init>()V

    .line 253
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 264
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 265
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 266
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 267
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 268
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 269
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantActionEntity;->FADE_IN_MSEC:Lio/requery/meta/n;

    .line 271
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "fadeOutMsec"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$16;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$16;-><init>()V

    .line 273
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "fadeOutMsec"

    .line 296
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$15;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$15;-><init>()V

    .line 297
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 308
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 309
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 310
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 311
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 312
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 313
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantActionEntity;->FADE_OUT_MSEC:Lio/requery/meta/n;

    .line 315
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "durMsec"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$18;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$18;-><init>()V

    .line 317
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "durMsec"

    .line 340
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$17;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$17;-><init>()V

    .line 341
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 352
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 353
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 354
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 355
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 356
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 357
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantActionEntity;->DUR_MSEC:Lio/requery/meta/n;

    .line 359
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "soundPath"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$20;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$20;-><init>()V

    .line 361
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "soundPath"

    .line 372
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$19;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$19;-><init>()V

    .line 373
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 384
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 385
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 386
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 387
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 388
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 389
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantActionEntity;->SOUND_PATH:Lio/requery/meta/n;

    .line 391
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "motionPath"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$22;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$22;-><init>()V

    .line 393
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "motionPath"

    .line 404
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$21;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$21;-><init>()V

    .line 405
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 416
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 417
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 418
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 419
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 420
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 421
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantActionEntity;->MOTION_PATH:Lio/requery/meta/n;

    .line 423
    new-instance v0, Lio/requery/meta/b;

    const-string v3, "nickname"

    const-class v4, Ljava/lang/String;

    invoke-direct {v0, v3, v4}, Lio/requery/meta/b;-><init>(Ljava/lang/String;Ljava/lang/Class;)V

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$24;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$24;-><init>()V

    .line 425
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->b(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "nickname"

    .line 436
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mo(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    new-instance v3, Lcom/mimikko/servant/models/ServantActionEntity$23;

    invoke-direct {v3}, Lcom/mimikko/servant/models/ServantActionEntity$23;-><init>()V

    .line 437
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->c(Lio/requery/proxy/y;)Lio/requery/meta/b;

    move-result-object v0

    .line 448
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gb(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 449
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gd(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 450
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gf(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 451
    invoke-virtual {v0, v1}, Lio/requery/meta/b;->gg(Z)Lio/requery/meta/b;

    move-result-object v0

    .line 452
    invoke-virtual {v0, v2}, Lio/requery/meta/b;->gh(Z)Lio/requery/meta/b;

    move-result-object v0

    const-string v3, "\u9ed8\u8ba4\u79f0\u547c"

    .line 453
    invoke-virtual {v0, v3}, Lio/requery/meta/b;->mm(Ljava/lang/String;)Lio/requery/meta/b;

    move-result-object v0

    .line 454
    invoke-virtual {v0}, Lio/requery/meta/b;->aGX()Lio/requery/meta/n;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantActionEntity;->NICKNAME:Lio/requery/meta/n;

    .line 456
    new-instance v0, Lio/requery/meta/s;

    const-class v3, Lcom/mimikko/servant/models/ServantActionEntity;

    const-string v4, "ServantAction"

    invoke-direct {v0, v3, v4}, Lio/requery/meta/s;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    const-class v3, Lcom/mimikko/servant/models/ServantAction;

    .line 457
    invoke-virtual {v0, v3}, Lio/requery/meta/s;->ar(Ljava/lang/Class;)Lio/requery/meta/s;

    move-result-object v0

    .line 458
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->gj(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 459
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gk(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 460
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gl(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 461
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gm(Z)Lio/requery/meta/s;

    move-result-object v0

    .line 462
    invoke-virtual {v0, v2}, Lio/requery/meta/s;->gn(Z)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/models/ServantActionEntity$26;

    invoke-direct {v1}, Lcom/mimikko/servant/models/ServantActionEntity$26;-><init>()V

    .line 463
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->e(Ldef/btu;)Lio/requery/meta/s;

    move-result-object v0

    new-instance v1, Lcom/mimikko/servant/models/ServantActionEntity$25;

    invoke-direct {v1}, Lcom/mimikko/servant/models/ServantActionEntity$25;-><init>()V

    .line 469
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Ldef/bts;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    .line 475
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->CATEGORY_ID:Lio/requery/meta/n;

    .line 476
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->NICKNAME:Lio/requery/meta/n;

    .line 477
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->FADE_IN_MSEC:Lio/requery/meta/n;

    .line 478
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->SOUND_PATH:Lio/requery/meta/n;

    .line 479
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->DOC:Lio/requery/meta/n;

    .line 480
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->MOTION_PATH:Lio/requery/meta/n;

    .line 481
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->ID:Lio/requery/meta/n;

    .line 482
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->LEVEL:Lio/requery/meta/n;

    .line 483
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->FADE_OUT_MSEC:Lio/requery/meta/n;

    .line 484
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    .line 485
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->DUR_MSEC:Lio/requery/meta/n;

    .line 486
    invoke-virtual {v0, v1}, Lio/requery/meta/s;->a(Lio/requery/meta/a;)Lio/requery/meta/s;

    move-result-object v0

    .line 487
    invoke-virtual {v0}, Lio/requery/meta/s;->aHo()Lio/requery/meta/r;

    move-result-object v0

    sput-object v0, Lcom/mimikko/servant/models/ServantActionEntity;->$TYPE:Lio/requery/meta/r;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 515
    invoke-direct {p0}, Lcom/mimikko/servant/models/ServantAction;-><init>()V

    .line 513
    new-instance v0, Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->$TYPE:Lio/requery/meta/r;

    invoke-direct {v0, p0, v1}, Lio/requery/proxy/i;-><init>(Ljava/lang/Object;Lio/requery/meta/r;)V

    iput-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    return-void
.end method

.method static synthetic access$000(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$id_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$002(Lcom/mimikko/servant/models/ServantActionEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$id_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$100(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$language_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$motionPath_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/mimikko/servant/models/ServantActionEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$motionPath_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$102(Lcom/mimikko/servant/models/ServantActionEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$language_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$nickname_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$1102(Lcom/mimikko/servant/models/ServantActionEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$nickname_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$1200(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/i;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    return-object p0
.end method

.method static synthetic access$200(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$servantId_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$202(Lcom/mimikko/servant/models/ServantActionEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$servantId_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$300(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$categoryId_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$302(Lcom/mimikko/servant/models/ServantActionEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$categoryId_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$400(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$doc_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$402(Lcom/mimikko/servant/models/ServantActionEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$doc_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$500(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$level_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$502(Lcom/mimikko/servant/models/ServantActionEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$level_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$600(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$fadeInMsec_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$602(Lcom/mimikko/servant/models/ServantActionEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$fadeInMsec_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$700(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$fadeOutMsec_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$702(Lcom/mimikko/servant/models/ServantActionEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$fadeOutMsec_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$800(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$durMsec_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$802(Lcom/mimikko/servant/models/ServantActionEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$durMsec_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method

.method static synthetic access$900(Lcom/mimikko/servant/models/ServantActionEntity;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$soundPath_state:Lio/requery/proxy/PropertyState;

    return-object p0
.end method

.method static synthetic access$902(Lcom/mimikko/servant/models/ServantActionEntity;Lio/requery/proxy/PropertyState;)Lio/requery/proxy/PropertyState;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$soundPath_state:Lio/requery/proxy/PropertyState;

    return-object p1
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 624
    instance-of v0, p1, Lcom/mimikko/servant/models/ServantActionEntity;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/mimikko/servant/models/ServantActionEntity;

    iget-object p1, p1, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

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

.method public getCategoryId()Ljava/lang/String;
    .locals 2

    .line 543
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->CATEGORY_ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getDoc()Ljava/lang/String;
    .locals 2

    .line 552
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->DOC:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getDurMsec()I
    .locals 2

    .line 588
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->DUR_MSEC:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getFadeInMsec()I
    .locals 2

    .line 570
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->FADE_IN_MSEC:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getFadeOutMsec()I
    .locals 2

    .line 579
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->FADE_OUT_MSEC:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getId()Ljava/lang/Long;
    .locals 2

    .line 520
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    return-object v0
.end method

.method public getLanguage()Ljava/lang/String;
    .locals 2

    .line 525
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getLevel()I
    .locals 2

    .line 561
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->LEVEL:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getMotionPath()Ljava/lang/String;
    .locals 2

    .line 606
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->MOTION_PATH:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getNickname()Ljava/lang/String;
    .locals 2

    .line 615
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->NICKNAME:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getServantId()Ljava/lang/String;
    .locals 2

    .line 534
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getSoundPath()Ljava/lang/String;
    .locals 2

    .line 597
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->SOUND_PATH:Lio/requery/meta/n;

    invoke-virtual {v0, v1}, Lio/requery/proxy/i;->c(Lio/requery/meta/a;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 629
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->hashCode()I

    move-result v0

    return v0
.end method

.method public setCategoryId(Ljava/lang/String;)V
    .locals 2

    .line 547
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->CATEGORY_ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setDoc(Ljava/lang/String;)V
    .locals 2

    .line 556
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->DOC:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setDurMsec(I)V
    .locals 2

    .line 592
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->DUR_MSEC:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setFadeInMsec(I)V
    .locals 2

    .line 574
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->FADE_IN_MSEC:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setFadeOutMsec(I)V
    .locals 2

    .line 583
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->FADE_OUT_MSEC:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setLanguage(Ljava/lang/String;)V
    .locals 2

    .line 529
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->LANGUAGE:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setLevel(I)V
    .locals 2

    .line 565
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->LEVEL:Lio/requery/meta/n;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setMotionPath(Ljava/lang/String;)V
    .locals 2

    .line 610
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->MOTION_PATH:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setNickname(Ljava/lang/String;)V
    .locals 2

    .line 619
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->NICKNAME:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setServantId(Ljava/lang/String;)V
    .locals 2

    .line 538
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->SERVANT_ID:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public setSoundPath(Ljava/lang/String;)V
    .locals 2

    .line 601
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    sget-object v1, Lcom/mimikko/servant/models/ServantActionEntity;->SOUND_PATH:Lio/requery/meta/n;

    invoke-virtual {v0, v1, p1}, Lio/requery/proxy/i;->set(Lio/requery/meta/a;Ljava/lang/Object;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 634
    iget-object v0, p0, Lcom/mimikko/servant/models/ServantActionEntity;->$proxy:Lio/requery/proxy/i;

    invoke-virtual {v0}, Lio/requery/proxy/i;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
