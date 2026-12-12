.class Lcom/google/android/flexbox/FlexboxLayout$d;
.super Ljava/lang/Object;
.source "FlexboxLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/flexbox/FlexboxLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "d"
.end annotation


# instance fields
.field aTM:I

.field aTN:I

.field aTO:F

.field aTP:F

.field aTQ:I

.field aTR:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field itemCount:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 2083
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2113
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/flexbox/FlexboxLayout$d;->aTR:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lcom/google/android/flexbox/FlexboxLayout$1;)V
    .locals 0

    .line 2083
    invoke-direct {p0}, Lcom/google/android/flexbox/FlexboxLayout$d;-><init>()V

    return-void
.end method
