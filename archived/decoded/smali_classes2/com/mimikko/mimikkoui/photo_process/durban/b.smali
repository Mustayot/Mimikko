.class public Lcom/mimikko/mimikkoui/photo_process/durban/b;
.super Ljava/lang/Object;
.source "DurbanConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mimikko/mimikkoui/photo_process/durban/b$a;
    }
.end annotation


# instance fields
.field private mLocale:Ljava/util/Locale;


# direct methods
.method private constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/b$a;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    invoke-static {p1}, Lcom/mimikko/mimikkoui/photo_process/durban/b$a;->a(Lcom/mimikko/mimikkoui/photo_process/durban/b$a;)Ljava/util/Locale;

    move-result-object p1

    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/b;->mLocale:Ljava/util/Locale;

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/b$a;Lcom/mimikko/mimikkoui/photo_process/durban/b$1;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/b;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/b$a;)V

    return-void
.end method

.method public static fr(Landroid/content/Context;)Lcom/mimikko/mimikkoui/photo_process/durban/b$a;
    .locals 2

    .line 32
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/b$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/b$a;-><init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/photo_process/durban/b$1;)V

    return-object v0
.end method


# virtual methods
.method public getLocale()Ljava/util/Locale;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/b;->mLocale:Ljava/util/Locale;

    return-object v0
.end method
