.class public final Lcom/aigestudio/wheelpicker/d$g;
.super Ljava/lang/Object;
.source "R.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/aigestudio/wheelpicker/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "g"
.end annotation


# static fields
.field public static final WheelPicker:[I

.field public static final WheelPicker_wheel_atmospheric:I = 0x0

.field public static final WheelPicker_wheel_curtain:I = 0x1

.field public static final WheelPicker_wheel_curtain_color:I = 0x2

.field public static final WheelPicker_wheel_curved:I = 0x3

.field public static final WheelPicker_wheel_cyclic:I = 0x4

.field public static final WheelPicker_wheel_data:I = 0x5

.field public static final WheelPicker_wheel_indicator:I = 0x6

.field public static final WheelPicker_wheel_indicator_color:I = 0x7

.field public static final WheelPicker_wheel_indicator_size:I = 0x8

.field public static final WheelPicker_wheel_item_align:I = 0x9

.field public static final WheelPicker_wheel_item_space:I = 0xa

.field public static final WheelPicker_wheel_item_text_color:I = 0xb

.field public static final WheelPicker_wheel_item_text_size:I = 0xc

.field public static final WheelPicker_wheel_maximum_width_text:I = 0xd

.field public static final WheelPicker_wheel_maximum_width_text_position:I = 0xe

.field public static final WheelPicker_wheel_same_width:I = 0xf

.field public static final WheelPicker_wheel_selected_item_position:I = 0x10

.field public static final WheelPicker_wheel_selected_item_text_color:I = 0x11

.field public static final WheelPicker_wheel_visible_item_count:I = 0x12


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x13

    .line 77
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/aigestudio/wheelpicker/d$g;->WheelPicker:[I

    return-void

    :array_0
    .array-data 4
        0x7f040392
        0x7f040393
        0x7f040394
        0x7f040395
        0x7f040396
        0x7f040397
        0x7f040398
        0x7f040399
        0x7f04039a
        0x7f04039b
        0x7f04039c
        0x7f04039d
        0x7f04039e
        0x7f04039f
        0x7f0403a0
        0x7f0403a1
        0x7f0403a2
        0x7f0403a3
        0x7f0403a4
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
