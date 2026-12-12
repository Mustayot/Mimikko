.class public final Lcom/yanzhenjie/recyclerview/swipe/R$styleable;
.super Ljava/lang/Object;
.source "R.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanzhenjie/recyclerview/swipe/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final RecyclerView:[I

.field public static final RecyclerView_android_descendantFocusability:I = 0x1

.field public static final RecyclerView_android_orientation:I = 0x0

.field public static final RecyclerView_fastScrollEnabled:I = 0x2

.field public static final RecyclerView_fastScrollHorizontalThumbDrawable:I = 0x3

.field public static final RecyclerView_fastScrollHorizontalTrackDrawable:I = 0x4

.field public static final RecyclerView_fastScrollVerticalThumbDrawable:I = 0x5

.field public static final RecyclerView_fastScrollVerticalTrackDrawable:I = 0x6

.field public static final RecyclerView_layoutManager:I = 0x7

.field public static final RecyclerView_reverseLayout:I = 0x8

.field public static final RecyclerView_spanCount:I = 0x9

.field public static final RecyclerView_stackFromEnd:I = 0xa

.field public static final recycler_swipe_SwipeMenuLayout:[I

.field public static final recycler_swipe_SwipeMenuLayout_contentViewId:I = 0x0

.field public static final recycler_swipe_SwipeMenuLayout_leftViewId:I = 0x1

.field public static final recycler_swipe_SwipeMenuLayout_rightViewId:I = 0x2


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xb

    .line 75
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/yanzhenjie/recyclerview/swipe/R$styleable;->RecyclerView:[I

    const/4 v0, 0x3

    .line 87
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/yanzhenjie/recyclerview/swipe/R$styleable;->recycler_swipe_SwipeMenuLayout:[I

    return-void

    :array_0
    .array-data 4
        0x10100c4
        0x10100f1
        0x7f040127
        0x7f040128
        0x7f040129
        0x7f04012a
        0x7f04012b
        0x7f0401b0
        0x7f04029c
        0x7f0402e9
        0x7f0402f1
    .end array-data

    :array_1
    .array-data 4
        0x7f0400cd
        0x7f040201
        0x7f04029f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
