.class Lcom/mimikko/mimikkoui/task/b$a;
.super Ljava/lang/Object;
.source "GuideTaskManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mimikko/mimikkoui/task/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final cOV:Lcom/mimikko/mimikkoui/task/b;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    new-instance v0, Lcom/mimikko/mimikkoui/task/b;

    invoke-direct {v0}, Lcom/mimikko/mimikkoui/task/b;-><init>()V

    sput-object v0, Lcom/mimikko/mimikkoui/task/b$a;->cOV:Lcom/mimikko/mimikkoui/task/b;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic asK()Lcom/mimikko/mimikkoui/task/b;
    .locals 1

    .line 22
    sget-object v0, Lcom/mimikko/mimikkoui/task/b$a;->cOV:Lcom/mimikko/mimikkoui/task/b;

    return-object v0
.end method
