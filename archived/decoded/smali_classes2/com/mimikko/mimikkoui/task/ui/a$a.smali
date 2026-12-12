.class public Lcom/mimikko/mimikkoui/task/ui/a$a;
.super Ljava/lang/Object;
.source "BrowseMask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/task/ui/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private cPI:Lcom/mimikko/mimikkoui/task/TaskEvent;

.field private cPJ:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private cPK:I

.field private cPL:Z

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mimikko/mimikkoui/task/TaskEvent;)V
    .locals 1

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 164
    iput-boolean v0, p0, Lcom/mimikko/mimikkoui/task/ui/a$a;->cPL:Z

    .line 167
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/a$a;->mContext:Landroid/content/Context;

    .line 168
    iput-object p2, p0, Lcom/mimikko/mimikkoui/task/ui/a$a;->cPI:Lcom/mimikko/mimikkoui/task/TaskEvent;

    return-void
.end method

.method static synthetic a(Lcom/mimikko/mimikkoui/task/ui/a$a;)Ljava/util/List;
    .locals 0

    .line 154
    iget-object p0, p0, Lcom/mimikko/mimikkoui/task/ui/a$a;->cPJ:Ljava/util/List;

    return-object p0
.end method

.method static synthetic b(Lcom/mimikko/mimikkoui/task/ui/a$a;)Lcom/mimikko/mimikkoui/task/TaskEvent;
    .locals 0

    .line 154
    iget-object p0, p0, Lcom/mimikko/mimikkoui/task/ui/a$a;->cPI:Lcom/mimikko/mimikkoui/task/TaskEvent;

    return-object p0
.end method

.method static synthetic c(Lcom/mimikko/mimikkoui/task/ui/a$a;)I
    .locals 0

    .line 154
    iget p0, p0, Lcom/mimikko/mimikkoui/task/ui/a$a;->cPK:I

    return p0
.end method

.method static synthetic d(Lcom/mimikko/mimikkoui/task/ui/a$a;)Landroid/content/Context;
    .locals 0

    .line 154
    iget-object p0, p0, Lcom/mimikko/mimikkoui/task/ui/a$a;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic e(Lcom/mimikko/mimikkoui/task/ui/a$a;)Z
    .locals 0

    .line 154
    iget-boolean p0, p0, Lcom/mimikko/mimikkoui/task/ui/a$a;->cPL:Z

    return p0
.end method


# virtual methods
.method public asV()Lcom/mimikko/mimikkoui/task/ui/a;
    .locals 2

    .line 187
    new-instance v0, Lcom/mimikko/mimikkoui/task/ui/a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mimikko/mimikkoui/task/ui/a;-><init>(Lcom/mimikko/mimikkoui/task/ui/a$a;Lcom/mimikko/mimikkoui/task/ui/a$1;)V

    return-object v0
.end method

.method public bh(Ljava/util/List;)Lcom/mimikko/mimikkoui/task/ui/a$a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/drawable/Drawable;",
            ">;)",
            "Lcom/mimikko/mimikkoui/task/ui/a$a;"
        }
    .end annotation

    .line 172
    iput-object p1, p0, Lcom/mimikko/mimikkoui/task/ui/a$a;->cPJ:Ljava/util/List;

    return-object p0
.end method

.method public eA(Z)Lcom/mimikko/mimikkoui/task/ui/a$a;
    .locals 0

    .line 182
    iput-boolean p1, p0, Lcom/mimikko/mimikkoui/task/ui/a$a;->cPL:Z

    return-object p0
.end method

.method public nA(I)Lcom/mimikko/mimikkoui/task/ui/a$a;
    .locals 0

    .line 177
    iput p1, p0, Lcom/mimikko/mimikkoui/task/ui/a$a;->cPK:I

    return-object p0
.end method
