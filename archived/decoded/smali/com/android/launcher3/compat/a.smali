.class public Lcom/android/launcher3/compat/a;
.super Ljava/lang/Object;
.source "AlphabeticIndexCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/launcher3/compat/a$b;,
        Lcom/android/launcher3/compat/a$a;,
        Lcom/android/launcher3/compat/a$c;
    }
.end annotation


# static fields
.field private static final Sa:Ljava/lang/String; = "#"

.field private static final TAG:Ljava/lang/String; = "AlphabeticIndexCompat"


# instance fields
.field private final Sb:Lcom/android/launcher3/compat/a$c;

.field private final Sc:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    :try_start_0
    sget-boolean v1, Lcom/android/launcher3/bf;->Js:Z

    if-eqz v1, :cond_0

    .line 28
    new-instance v1, Lcom/android/launcher3/compat/a$b;

    invoke-direct {v1, p1}, Lcom/android/launcher3/compat/a$b;-><init>(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v2, "AlphabeticIndexCompat"

    const-string v3, "Unable to load the system index"

    .line 31
    invoke-static {v2, v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    move-object v1, v0

    :goto_0
    if-nez v1, :cond_1

    .line 35
    :try_start_1
    new-instance v2, Lcom/android/launcher3/compat/a$a;

    invoke-direct {v2, p1}, Lcom/android/launcher3/compat/a$a;-><init>(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v1, v2

    goto :goto_1

    :catch_1
    move-exception v2

    const-string v3, "AlphabeticIndexCompat"

    const-string v4, "Unable to load the system index"

    .line 37
    invoke-static {v3, v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1
    :goto_1
    if-nez v1, :cond_2

    .line 41
    new-instance v1, Lcom/android/launcher3/compat/a$c;

    invoke-direct {v1, v0}, Lcom/android/launcher3/compat/a$c;-><init>(Lcom/android/launcher3/compat/a$1;)V

    :cond_2
    iput-object v1, p0, Lcom/android/launcher3/compat/a;->Sb:Lcom/android/launcher3/compat/a$c;

    .line 43
    invoke-static {p1}, Lcom/android/launcher3/bf;->ai(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object p1

    .line 44
    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->JAPANESE:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "\u4ed6"

    .line 46
    iput-object p1, p0, Lcom/android/launcher3/compat/a;->Sc:Ljava/lang/String;

    goto :goto_2

    :cond_3
    const-string p1, "#"

    .line 50
    iput-object p1, p0, Lcom/android/launcher3/compat/a;->Sc:Ljava/lang/String;

    :goto_2
    return-void
.end method


# virtual methods
.method public b(Ljava/lang/CharSequence;Z)Ljava/lang/String;
    .locals 3

    .line 58
    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 63
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ldef/zb;->e(C)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz p2, :cond_0

    .line 67
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, ""

    invoke-static {p1, p2}, Ldef/zb;->C(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, v2, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "#"

    return-object p1

    .line 73
    :cond_1
    iget-object p1, p0, Lcom/android/launcher3/compat/a;->Sb:Lcom/android/launcher3/compat/a$c;

    iget-object p2, p0, Lcom/android/launcher3/compat/a;->Sb:Lcom/android/launcher3/compat/a$c;

    invoke-virtual {p2, v0}, Lcom/android/launcher3/compat/a$c;->aG(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/android/launcher3/compat/a$c;->aT(I)Ljava/lang/String;

    move-result-object p1

    .line 76
    :goto_0
    invoke-static {p1}, Lcom/android/launcher3/bf;->b(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_4

    .line 77
    invoke-virtual {v0, v2}, Ljava/lang/String;->codePointAt(I)I

    move-result p1

    .line 78
    invoke-static {p1}, Ljava/lang/Character;->isDigit(I)Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p1, "#"

    return-object p1

    .line 83
    :cond_2
    invoke-static {p1}, Ljava/lang/Character;->isLetter(I)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 85
    iget-object p1, p0, Lcom/android/launcher3/compat/a;->Sc:Ljava/lang/String;

    return-object p1

    :cond_3
    const-string p1, "#"

    return-object p1

    :cond_4
    const-string p2, "\u2026"

    .line 93
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    const-string p1, "#"

    return-object p1

    :cond_5
    return-object p1
.end method
