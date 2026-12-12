.class public final Lcom/mimikko/mimikkoui/photo_process/durban/b$a;
.super Ljava/lang/Object;
.source "DurbanConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/durban/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private mLocale:Ljava/util/Locale;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/photo_process/durban/b$1;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/mimikko/mimikkoui/photo_process/durban/b$a;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/durban/b$a;)Ljava/util/Locale;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/b$a;->mLocale:Ljava/util/Locale;

    return-object p0
.end method


# virtual methods
.method public arC()Lcom/mimikko/mimikkoui/photo_process/durban/b;
    .locals 2

    .line 74
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/b;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/b$a;Lcom/mimikko/mimikkoui/photo_process/durban/b$1;)V

    return-object v0
.end method

.method public b(Ljava/util/Locale;)Lcom/mimikko/mimikkoui/photo_process/durban/b$a;
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/b$a;->mLocale:Ljava/util/Locale;

    return-object p0
.end method
