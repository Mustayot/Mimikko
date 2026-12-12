.class public final Lcom/mimikko/mimikkoui/photo_process/album/b;
.super Ljava/lang/Object;
.source "Album.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/photo_process/album/b$c;,
        Lcom/mimikko/mimikkoui/photo_process/album/b$a;,
        Lcom/mimikko/mimikkoui/photo_process/album/b$b;
    }
.end annotation


# static fields
.field public static final DEFAULT_REQUEST_CODE:I = 0x112c

.field public static final cDA:Ljava/lang/String; = "KEY_INPUT_CAMERA_DURATION"

.field public static final cDB:Ljava/lang/String; = "KEY_INPUT_CAMERA_BYTES"

.field public static final cDC:Ljava/lang/String; = "KEY_INPUT_FILTER_VISIBILITY"

.field public static final cDD:Ljava/lang/String; = "KEY_INPUT_FILTER_LIST"

.field public static final cDE:Ljava/lang/String; = "ALBUM_KEY_CHOOSE_RESULT_DATA_LIST"

.field public static final cDF:Ljava/lang/String; = "ALBUM_KEY_CAMERA_RESULT_DATA"

.field private static cDG:Lcom/mimikko/mimikkoui/photo_process/album/c; = null

.field public static final cDg:Ljava/lang/String; = "KEY_INPUT_REQUEST_CODE"

.field public static final cDh:Ljava/lang/String; = "KEY_INPUT_WIDGET"

.field public static final cDi:Ljava/lang/String; = "KEY_INPUT_CHECKED_LIST"

.field public static final cDj:Ljava/lang/String; = "KEY_INPUT_FUNCTION"

.field public static final cDk:I = 0x0

.field public static final cDl:I = 0x1

.field public static final cDm:I = 0x2

.field public static final cDn:I = 0x0

.field public static final cDo:I = 0x1

.field public static final cDp:Ljava/lang/String; = "KEY_INPUT_CHOICE_MODE"

.field public static final cDq:I = 0x1

.field public static final cDr:I = 0x2

.field public static final cDs:Ljava/lang/String; = "KEY_INPUT_COLUMN_COUNT"

.field public static final cDt:Ljava/lang/String; = "KEY_INPUT_ALLOW_CAMERA"

.field public static final cDu:Ljava/lang/String; = "KEY_INPUT_LIMIT_COUNT"

.field public static final cDv:Ljava/lang/String; = "KEY_INPUT_CURRENT_POSITION"

.field public static final cDw:Ljava/lang/String; = "KEY_INPUT_GALLERY_CHECKABLE"

.field public static final cDx:Ljava/lang/String; = "KEY_INPUT_NAVIGATION_ALPHA"

.field public static final cDy:Ljava/lang/String; = "KEY_INPUT_FILE_PATH"

.field public static final cDz:Ljava/lang/String; = "KEY_INPUT_CAMERA_QUALITY"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static N(Landroid/app/Activity;)Ldef/bby;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ldef/bby<",
            "Ldef/bbr;",
            "Ldef/bbu;",
            ">;"
        }
    .end annotation

    .line 183
    new-instance v0, Ldef/bbx;

    invoke-direct {v0, p0}, Ldef/bbx;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static O(Landroid/app/Activity;)Ldef/bca;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ldef/bca<",
            "Ldef/bbs;",
            "Ldef/bbt;",
            ">;"
        }
    .end annotation

    .line 190
    new-instance v0, Ldef/bcb;

    invoke-direct {v0, p0}, Ldef/bcb;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static P(Landroid/app/Activity;)Ldef/bca;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ldef/bca<",
            "Ldef/bbv;",
            "Ldef/bbw;",
            ">;"
        }
    .end annotation

    .line 197
    new-instance v0, Ldef/bcc;

    invoke-direct {v0, p0}, Ldef/bcc;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static Q(Landroid/app/Activity;)Ldef/bca;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ldef/bca<",
            "Ldef/bbh;",
            "Ldef/bbi;",
            ">;"
        }
    .end annotation

    .line 204
    new-instance v0, Ldef/bbz;

    invoke-direct {v0, p0}, Ldef/bbz;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static R(Landroid/app/Activity;)Ldef/bbo;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ldef/bbo<",
            "Ldef/bbq;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 211
    new-instance v0, Ldef/bbq;

    invoke-direct {v0, p0}, Ldef/bbq;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static S(Landroid/app/Activity;)Ldef/bbo;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Ldef/bbo<",
            "Ldef/bbp;",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            "Ljava/lang/String;",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation

    .line 218
    new-instance v0, Ldef/bbp;

    invoke-direct {v0, p0}, Ldef/bbp;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static a(Lcom/mimikko/mimikkoui/photo_process/album/c;)V
    .locals 1

    .line 121
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/b;->cDG:Lcom/mimikko/mimikkoui/photo_process/album/c;

    if-nez v0, :cond_0

    .line 122
    sput-object p0, Lcom/mimikko/mimikkoui/photo_process/album/b;->cDG:Lcom/mimikko/mimikkoui/photo_process/album/c;

    :cond_0
    return-void
.end method

.method public static a(Ljava/lang/Object;Landroid/content/Intent;I)V
    .locals 7

    .line 332
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "startActivityForResult"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Intent;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 333
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->isAccessible()Z

    move-result v1

    if-nez v1, :cond_0

    .line 334
    invoke-virtual {v0, v6}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 335
    :cond_0
    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v6

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 337
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static aM(Ljava/lang/Object;)Landroid/content/Context;
    .locals 2
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .line 321
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 322
    check-cast p0, Landroid/content/Context;

    return-object p0

    .line 323
    :cond_0
    instance-of v0, p0, Landroid/support/v4/app/Fragment;

    if-eqz v0, :cond_1

    .line 324
    check-cast p0, Landroid/support/v4/app/Fragment;

    invoke-virtual {p0}, Landroid/support/v4/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object p0

    return-object p0

    .line 325
    :cond_1
    instance-of v0, p0, Landroid/app/Fragment;

    if-eqz v0, :cond_2

    .line 326
    move-object v0, p0

    check-cast v0, Landroid/app/Fragment;

    invoke-virtual {v0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    .line 327
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " is not supported."

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static apT()Lcom/mimikko/mimikkoui/photo_process/album/c;
    .locals 1

    .line 129
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/b;->cDG:Lcom/mimikko/mimikkoui/photo_process/album/c;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 130
    invoke-static {v0}, Lcom/mimikko/mimikkoui/photo_process/album/c;->fg(Landroid/content/Context;)Lcom/mimikko/mimikkoui/photo_process/album/c$a;

    move-result-object v0

    .line 131
    invoke-virtual {v0}, Lcom/mimikko/mimikkoui/photo_process/album/c$a;->apV()Lcom/mimikko/mimikkoui/photo_process/album/c;

    move-result-object v0

    sput-object v0, Lcom/mimikko/mimikkoui/photo_process/album/b;->cDG:Lcom/mimikko/mimikkoui/photo_process/album/c;

    .line 133
    :cond_0
    sget-object v0, Lcom/mimikko/mimikkoui/photo_process/album/b;->cDG:Lcom/mimikko/mimikkoui/photo_process/album/c;

    return-object v0
.end method

.method public static e(Landroid/app/Fragment;)Ldef/bby;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Fragment;",
            ")",
            "Ldef/bby<",
            "Ldef/bbr;",
            "Ldef/bbu;",
            ">;"
        }
    .end annotation

    .line 225
    new-instance v0, Ldef/bbx;

    invoke-direct {v0, p0}, Ldef/bbx;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static e(Landroid/support/v4/app/Fragment;)Ldef/bby;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/app/Fragment;",
            ")",
            "Ldef/bby<",
            "Ldef/bbr;",
            "Ldef/bbu;",
            ">;"
        }
    .end annotation

    .line 267
    new-instance v0, Ldef/bbx;

    invoke-direct {v0, p0}, Ldef/bbx;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static f(Landroid/app/Fragment;)Ldef/bca;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Fragment;",
            ")",
            "Ldef/bca<",
            "Ldef/bbs;",
            "Ldef/bbt;",
            ">;"
        }
    .end annotation

    .line 232
    new-instance v0, Ldef/bcb;

    invoke-direct {v0, p0}, Ldef/bcb;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static f(Landroid/support/v4/app/Fragment;)Ldef/bca;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/app/Fragment;",
            ")",
            "Ldef/bca<",
            "Ldef/bbs;",
            "Ldef/bbt;",
            ">;"
        }
    .end annotation

    .line 274
    new-instance v0, Ldef/bcb;

    invoke-direct {v0, p0}, Ldef/bcb;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static fa(Landroid/content/Context;)Ldef/bby;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ldef/bby<",
            "Ldef/bbr;",
            "Ldef/bbu;",
            ">;"
        }
    .end annotation

    .line 141
    new-instance v0, Ldef/bbx;

    invoke-direct {v0, p0}, Ldef/bbx;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static fb(Landroid/content/Context;)Ldef/bca;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ldef/bca<",
            "Ldef/bbs;",
            "Ldef/bbt;",
            ">;"
        }
    .end annotation

    .line 148
    new-instance v0, Ldef/bcb;

    invoke-direct {v0, p0}, Ldef/bcb;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static fc(Landroid/content/Context;)Ldef/bca;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ldef/bca<",
            "Ldef/bbv;",
            "Ldef/bbw;",
            ">;"
        }
    .end annotation

    .line 155
    new-instance v0, Ldef/bcc;

    invoke-direct {v0, p0}, Ldef/bcc;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static fd(Landroid/content/Context;)Ldef/bca;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ldef/bca<",
            "Ldef/bbh;",
            "Ldef/bbi;",
            ">;"
        }
    .end annotation

    .line 162
    new-instance v0, Ldef/bbz;

    invoke-direct {v0, p0}, Ldef/bbz;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static fe(Landroid/content/Context;)Ldef/bbq;
    .locals 1

    .line 169
    new-instance v0, Ldef/bbq;

    invoke-direct {v0, p0}, Ldef/bbq;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static ff(Landroid/content/Context;)Ldef/bbp;
    .locals 1

    .line 176
    new-instance v0, Ldef/bbp;

    invoke-direct {v0, p0}, Ldef/bbp;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static g(Landroid/app/Fragment;)Ldef/bca;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Fragment;",
            ")",
            "Ldef/bca<",
            "Ldef/bbv;",
            "Ldef/bbw;",
            ">;"
        }
    .end annotation

    .line 239
    new-instance v0, Ldef/bcc;

    invoke-direct {v0, p0}, Ldef/bcc;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static g(Landroid/support/v4/app/Fragment;)Ldef/bca;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/app/Fragment;",
            ")",
            "Ldef/bca<",
            "Ldef/bbv;",
            "Ldef/bbw;",
            ">;"
        }
    .end annotation

    .line 281
    new-instance v0, Ldef/bcc;

    invoke-direct {v0, p0}, Ldef/bcc;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static h(Landroid/app/Fragment;)Ldef/bca;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Fragment;",
            ")",
            "Ldef/bca<",
            "Ldef/bbh;",
            "Ldef/bbi;",
            ">;"
        }
    .end annotation

    .line 246
    new-instance v0, Ldef/bbz;

    invoke-direct {v0, p0}, Ldef/bbz;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static h(Landroid/support/v4/app/Fragment;)Ldef/bca;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/app/Fragment;",
            ")",
            "Ldef/bca<",
            "Ldef/bbh;",
            "Ldef/bbi;",
            ">;"
        }
    .end annotation

    .line 288
    new-instance v0, Ldef/bbz;

    invoke-direct {v0, p0}, Ldef/bbz;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static i(Landroid/app/Fragment;)Ldef/bbo;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Fragment;",
            ")",
            "Ldef/bbo<",
            "Ldef/bbq;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 253
    new-instance v0, Ldef/bbq;

    invoke-direct {v0, p0}, Ldef/bbq;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static i(Landroid/support/v4/app/Fragment;)Ldef/bbo;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/app/Fragment;",
            ")",
            "Ldef/bbo<",
            "Ldef/bbq;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 295
    new-instance v0, Ldef/bbq;

    invoke-direct {v0, p0}, Ldef/bbq;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static j(Landroid/app/Fragment;)Ldef/bbo;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Fragment;",
            ")",
            "Ldef/bbo<",
            "Ldef/bbp;",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            "Ljava/lang/String;",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation

    .line 260
    new-instance v0, Ldef/bbp;

    invoke-direct {v0, p0}, Ldef/bbp;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static j(Landroid/support/v4/app/Fragment;)Ldef/bbo;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/support/v4/app/Fragment;",
            ")",
            "Ldef/bbo<",
            "Ldef/bbp;",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            "Ljava/lang/String;",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation

    .line 302
    new-instance v0, Ldef/bbp;

    invoke-direct {v0, p0}, Ldef/bbp;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static k(Landroid/content/Intent;)Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/mimikko/mimikkoui/photo_process/album/AlbumFile;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "ALBUM_KEY_CHOOSE_RESULT_DATA_LIST"

    .line 309
    invoke-virtual {p0, v0}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method public static l(Landroid/content/Intent;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    const-string v0, "ALBUM_KEY_CAMERA_RESULT_DATA"

    .line 316
    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
