.class public Ldef/ckm;
.super Ljava/lang/Object;
.source "MDC.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/ckm$a;
    }
.end annotation


# static fields
.field static final efj:Ljava/lang/String; = "http://www.slf4j.org/codes.html#null_MDCA"

.field static final efk:Ljava/lang/String; = "http://www.slf4j.org/codes.html#no_static_mdc_binder"

.field static efl:Ldef/clj;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 108
    :try_start_0
    invoke-static {}, Ldef/ckm;->bav()Ldef/clj;

    move-result-object v0

    sput-object v0, Ldef/ckm;->efl:Ldef/clj;
    :try_end_0
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "MDC binding unsuccessful."

    .line 121
    invoke-static {v1, v0}, Ldef/clb;->l(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 110
    new-instance v1, Ldef/ckx;

    invoke-direct {v1}, Ldef/ckx;-><init>()V

    sput-object v1, Ldef/ckm;->efl:Ldef/clj;

    .line 111
    invoke-virtual {v0}, Ljava/lang/NoClassDefFoundError;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string v2, "StaticMDCBinder"

    .line 112
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "Failed to load class \"org.slf4j.impl.StaticMDCBinder\"."

    .line 113
    invoke-static {v0}, Ldef/clb;->pP(Ljava/lang/String;)V

    const-string v0, "Defaulting to no-operation MDCAdapter implementation."

    .line 114
    invoke-static {v0}, Ldef/clb;->pP(Ljava/lang/String;)V

    const-string v0, "See http://www.slf4j.org/codes.html#no_static_mdc_binder for further details."

    .line 115
    invoke-static {v0}, Ldef/clb;->pP(Ljava/lang/String;)V

    :goto_0
    return-void

    .line 117
    :cond_0
    throw v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static O(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 261
    sget-object v0, Ldef/ckm;->efl:Ldef/clj;

    if-eqz v0, :cond_0

    .line 264
    sget-object v0, Ldef/ckm;->efl:Ldef/clj;

    invoke-interface {v0, p0}, Ldef/clj;->O(Ljava/util/Map;)V

    return-void

    .line 262
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "MDCAdapter cannot be null. See also http://www.slf4j.org/codes.html#null_MDCA"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static aX(Ljava/lang/String;Ljava/lang/String;)Ldef/ckm$a;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 179
    invoke-static {p0, p1}, Ldef/ckm;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    new-instance p1, Ldef/ckm$a;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Ldef/ckm$a;-><init>(Ljava/lang/String;Ldef/ckm$1;)V

    return-object p1
.end method

.method private static bav()Ldef/clj;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoClassDefFoundError;
        }
    .end annotation

    .line 99
    :try_start_0
    invoke-static {}, Ldef/clf;->baU()Ldef/clf;

    move-result-object v0

    invoke-virtual {v0}, Ldef/clf;->baV()Ldef/clj;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 102
    :catch_0
    sget-object v0, Ldef/clf;->egc:Ldef/clf;

    invoke-virtual {v0}, Ldef/clf;->baV()Ldef/clj;

    move-result-object v0

    return-object v0
.end method

.method public static baw()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 245
    sget-object v0, Ldef/ckm;->efl:Ldef/clj;

    if-eqz v0, :cond_0

    .line 248
    sget-object v0, Ldef/ckm;->efl:Ldef/clj;

    invoke-interface {v0}, Ldef/clj;->baw()Ljava/util/Map;

    move-result-object v0

    return-object v0

    .line 246
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "MDCAdapter cannot be null. See also http://www.slf4j.org/codes.html#null_MDCA"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static bax()Ldef/clj;
    .locals 1

    .line 274
    sget-object v0, Ldef/ckm;->efl:Ldef/clj;

    return-object v0
.end method

.method public static clear()V
    .locals 2

    .line 231
    sget-object v0, Ldef/ckm;->efl:Ldef/clj;

    if-eqz v0, :cond_0

    .line 234
    sget-object v0, Ldef/ckm;->efl:Ldef/clj;

    invoke-interface {v0}, Ldef/clj;->clear()V

    return-void

    .line 232
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "MDCAdapter cannot be null. See also http://www.slf4j.org/codes.html#null_MDCA"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static get(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 200
    sget-object v0, Ldef/ckm;->efl:Ldef/clj;

    if-eqz v0, :cond_0

    .line 203
    sget-object v0, Ldef/ckm;->efl:Ldef/clj;

    invoke-interface {v0, p0}, Ldef/clj;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 201
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "MDCAdapter cannot be null. See also http://www.slf4j.org/codes.html#null_MDCA"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 197
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "key parameter cannot be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static put(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 144
    sget-object v0, Ldef/ckm;->efl:Ldef/clj;

    if-eqz v0, :cond_0

    .line 147
    sget-object v0, Ldef/ckm;->efl:Ldef/clj;

    invoke-interface {v0, p0, p1}, Ldef/clj;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 145
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "MDCAdapter cannot be null. See also http://www.slf4j.org/codes.html#null_MDCA"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 142
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "key parameter cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static remove(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 221
    sget-object v0, Ldef/ckm;->efl:Ldef/clj;

    if-eqz v0, :cond_0

    .line 224
    sget-object v0, Ldef/ckm;->efl:Ldef/clj;

    invoke-interface {v0, p0}, Ldef/clj;->remove(Ljava/lang/String;)V

    return-void

    .line 222
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "MDCAdapter cannot be null. See also http://www.slf4j.org/codes.html#null_MDCA"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 218
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "key parameter cannot be null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
