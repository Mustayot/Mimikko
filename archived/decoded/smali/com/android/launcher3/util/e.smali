.class public abstract Lcom/android/launcher3/util/e;
.super Ljava/lang/Object;
.source "FlagOp.java"


# static fields
.field public static alS:Lcom/android/launcher3/util/e;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 5
    new-instance v0, Lcom/android/launcher3/util/e$1;

    invoke-direct {v0}, Lcom/android/launcher3/util/e$1;-><init>()V

    sput-object v0, Lcom/android/launcher3/util/e;->alS:Lcom/android/launcher3/util/e;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/launcher3/util/e$1;)V
    .locals 0

    .line 3
    invoke-direct {p0}, Lcom/android/launcher3/util/e;-><init>()V

    return-void
.end method

.method public static bC(I)Lcom/android/launcher3/util/e;
    .locals 1

    .line 14
    new-instance v0, Lcom/android/launcher3/util/e$2;

    invoke-direct {v0, p0}, Lcom/android/launcher3/util/e$2;-><init>(I)V

    return-object v0
.end method

.method public static bD(I)Lcom/android/launcher3/util/e;
    .locals 1

    .line 23
    new-instance v0, Lcom/android/launcher3/util/e$3;

    invoke-direct {v0, p0}, Lcom/android/launcher3/util/e$3;-><init>(I)V

    return-object v0
.end method


# virtual methods
.method public bB(I)I
    .locals 0

    return p1
.end method
