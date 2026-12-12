.class public final Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;
.super Ljava/lang/Object;
.source "Controller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/photo_process/durban/Controller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private cHo:Z

.field private cHp:Z

.field private cHq:Z

.field private cHr:Z

.field private enable:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 106
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->enable:Z

    .line 108
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->cHo:Z

    .line 109
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->cHp:Z

    .line 111
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->cHq:Z

    .line 112
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->cHr:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$1;)V
    .locals 0

    .line 104
    invoke-direct {p0}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;)Z
    .locals 0

    .line 104
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->enable:Z

    return p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;)Z
    .locals 0

    .line 104
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->cHo:Z

    return p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;)Z
    .locals 0

    .line 104
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->cHp:Z

    return p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;)Z
    .locals 0

    .line 104
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->cHq:Z

    return p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;)Z
    .locals 0

    .line 104
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->cHr:Z

    return p0
.end method


# virtual methods
.method public arp()Lcom/mimikko/mimikkoui/photo_process/durban/Controller;
    .locals 2

    .line 143
    new-instance v0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/photo_process/durban/Controller;-><init>(Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;Lcom/mimikko/mimikkoui/photo_process/durban/Controller$1;)V

    return-object v0
.end method

.method public es(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;
    .locals 0

    .line 118
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->enable:Z

    return-object p0
.end method

.method public et(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;
    .locals 0

    .line 123
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->cHo:Z

    return-object p0
.end method

.method public eu(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;
    .locals 0

    .line 128
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->cHp:Z

    return-object p0
.end method

.method public ev(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;
    .locals 0

    .line 133
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->cHq:Z

    return-object p0
.end method

.method public ew(Z)Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;
    .locals 0

    .line 138
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/photo_process/durban/Controller$a;->cHr:Z

    return-object p0
.end method
