.class public Ldef/bho;
.super Ljava/lang/Object;
.source "TextExtUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldef/bho$a;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "TextExtUtils"

.field public static final cTF:C = '#'

.field public static final cTG:C = '&'


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static B(Ljava/lang/String;I)Landroid/text/SpannableStringBuilder;
    .locals 1
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 27
    new-instance v0, Ldef/-$$Lambda$bho$1v8blq95gqM_s3v69gKSdrI5C-g;

    invoke-direct {v0, p1}, Ldef/-$$Lambda$bho$1v8blq95gqM_s3v69gKSdrI5C-g;-><init>(I)V

    invoke-static {p0, v0}, Ldef/bho;->a(Ljava/lang/String;Ldef/bho$a;)Landroid/text/SpannableStringBuilder;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/String;Ldef/bho$a;)Landroid/text/SpannableStringBuilder;
    .locals 9
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Ldef/bho$a;
        .annotation build Landroid/support/annotation/NonNull;
        .end annotation
    .end param

    .line 38
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 40
    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    .line 42
    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v4, v3

    const/4 v5, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-char v6, p0, v2

    const/16 v7, 0x23

    if-ne v6, v7, :cond_2

    const/16 v7, 0x26

    if-ne v5, v7, :cond_0

    goto :goto_1

    :cond_0
    if-nez v4, :cond_1

    .line 51
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_2

    .line 53
    :cond_1
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    .line 54
    invoke-virtual {v0, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 55
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1, v4}, Ldef/bho$a;->createSpan(Ljava/lang/CharSequence;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    const/16 v8, 0x11

    invoke-virtual {v0, v4, v5, v7, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    move-object v4, v3

    goto :goto_2

    :cond_2
    :goto_1
    if-eqz v4, :cond_3

    .line 45
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 47
    :cond_3
    invoke-virtual {v0, v6}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    :goto_2
    add-int/lit8 v2, v2, 0x1

    move v5, v6

    goto :goto_0

    :cond_4
    if-eqz v4, :cond_5

    const-string p0, "TextExtUtils"

    .line 63
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "parseHotText: lost sb = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ldef/bgl;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    invoke-virtual {v0, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    :cond_5
    return-object v0
.end method

.method private static synthetic b(ILjava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0
    .param p0    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .line 27
    new-instance p1, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {p1, p0}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    return-object p1
.end method

.method public static synthetic lambda$1v8blq95gqM_s3v69gKSdrI5C-g(ILjava/lang/CharSequence;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1}, Ldef/bho;->b(ILjava/lang/CharSequence;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
