.class Lcom/android/launcher3/compat/a$a;
.super Lcom/android/launcher3/compat/a$c;
.source "AlphabeticIndexCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/launcher3/compat/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private Sd:Ljava/lang/Object;

.field private Se:Ljava/lang/reflect/Method;

.field private Sf:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 140
    invoke-direct {p0, v0}, Lcom/android/launcher3/compat/a$c;-><init>(Lcom/android/launcher3/compat/a$1;)V

    .line 141
    invoke-static {p1}, Lcom/android/launcher3/bf;->ai(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object p1

    const-string v0, "libcore.icu.AlphabeticIndex"

    .line 142
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getBucketIndex"

    const/4 v2, 0x1

    .line 143
    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/compat/a$a;->Se:Ljava/lang/reflect/Method;

    const-string v1, "getBucketLabel"

    .line 144
    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/compat/a$a;->Sf:Ljava/lang/reflect/Method;

    .line 145
    new-array v1, v2, [Ljava/lang/Class;

    const-class v3, Ljava/util/Locale;

    aput-object v3, v1, v5

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    aput-object p1, v3, v5

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lcom/android/launcher3/compat/a$a;->Sd:Ljava/lang/Object;

    .line 147
    invoke-virtual {p1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "addLabels"

    .line 148
    new-array v1, v2, [Ljava/lang/Class;

    const-class v3, Ljava/util/Locale;

    aput-object v3, v1, v5

    invoke-virtual {v0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iget-object v0, p0, Lcom/android/launcher3/compat/a$a;->Sd:Ljava/lang/Object;

    new-array v1, v2, [Ljava/lang/Object;

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    aput-object v2, v1, v5

    .line 149
    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method


# virtual methods
.method protected aG(Ljava/lang/String;)I
    .locals 4

    .line 161
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/compat/a$a;->Se:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/android/launcher3/compat/a$a;->Sd:Ljava/lang/Object;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 163
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 165
    invoke-super {p0, p1}, Lcom/android/launcher3/compat/a$c;->aG(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method protected aT(I)Ljava/lang/String;
    .locals 5

    .line 174
    :try_start_0
    iget-object v0, p0, Lcom/android/launcher3/compat/a$a;->Sf:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/android/launcher3/compat/a$a;->Sd:Ljava/lang/Object;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 176
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 178
    invoke-super {p0, p1}, Lcom/android/launcher3/compat/a$c;->aT(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
