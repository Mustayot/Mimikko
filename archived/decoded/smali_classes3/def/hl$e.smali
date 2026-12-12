.class public final Ldef/hl$e;
.super Ldef/aah;
.source "LauncherLogProto.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldef/hl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# static fields
.field private static volatile alv:[Ldef/hl$e;


# instance fields
.field public alA:J

.field public alB:J

.field public alC:Z

.field public alD:Z

.field public alE:Ldef/hk$a;

.field public alw:Ldef/hl$a;

.field public alx:[Ldef/hl$f;

.field public aly:[Ldef/hl$f;

.field public alz:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 684
    invoke-direct {p0}, Ldef/aah;-><init>()V

    .line 685
    invoke-virtual {p0}, Ldef/hl$e;->sL()Ldef/hl$e;

    return-void
.end method

.method public static m(Ldef/zy;)Ldef/hl$e;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 898
    new-instance v0, Ldef/hl$e;

    invoke-direct {v0}, Ldef/hl$e;-><init>()V

    invoke-virtual {v0, p0}, Ldef/hl$e;->l(Ldef/zy;)Ldef/hl$e;

    move-result-object p0

    return-object p0
.end method

.method public static m([B)Ldef/hl$e;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ldef/aaf;
        }
    .end annotation

    .line 892
    new-instance v0, Ldef/hl$e;

    invoke-direct {v0}, Ldef/hl$e;-><init>()V

    invoke-static {v0, p0}, Ldef/aah;->a(Ldef/aah;[B)Ldef/aah;

    move-result-object p0

    check-cast p0, Ldef/hl$e;

    return-object p0
.end method

.method public static sK()[Ldef/hl$e;
    .locals 2

    .line 646
    sget-object v0, Ldef/hl$e;->alv:[Ldef/hl$e;

    if-nez v0, :cond_1

    .line 647
    sget-object v0, Ldef/aae;->aZP:Ljava/lang/Object;

    monitor-enter v0

    .line 649
    :try_start_0
    sget-object v1, Ldef/hl$e;->alv:[Ldef/hl$e;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 650
    new-array v1, v1, [Ldef/hl$e;

    sput-object v1, Ldef/hl$e;->alv:[Ldef/hl$e;

    .line 652
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 654
    :cond_1
    :goto_0
    sget-object v0, Ldef/hl$e;->alv:[Ldef/hl$e;

    return-object v0
.end method


# virtual methods
.method public a(Ldef/zz;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 705
    iget-object v0, p0, Ldef/hl$e;->alw:Ldef/hl$a;

    if-eqz v0, :cond_0

    .line 706
    iget-object v0, p0, Ldef/hl$e;->alw:Ldef/hl$a;

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Ldef/zz;->b(ILdef/aah;)V

    .line 708
    :cond_0
    iget-object v0, p0, Ldef/hl$e;->alx:[Ldef/hl$f;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Ldef/hl$e;->alx:[Ldef/hl$f;

    array-length v0, v0

    if-lez v0, :cond_2

    const/4 v0, 0x0

    .line 709
    :goto_0
    iget-object v2, p0, Ldef/hl$e;->alx:[Ldef/hl$f;

    array-length v2, v2

    if-ge v0, v2, :cond_2

    .line 710
    iget-object v2, p0, Ldef/hl$e;->alx:[Ldef/hl$f;

    aget-object v2, v2, v0

    if-eqz v2, :cond_1

    const/4 v3, 0x2

    .line 712
    invoke-virtual {p1, v3, v2}, Ldef/zz;->b(ILdef/aah;)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 716
    :cond_2
    iget-object v0, p0, Ldef/hl$e;->aly:[Ldef/hl$f;

    if-eqz v0, :cond_4

    iget-object v0, p0, Ldef/hl$e;->aly:[Ldef/hl$f;

    array-length v0, v0

    if-lez v0, :cond_4

    .line 717
    :goto_1
    iget-object v0, p0, Ldef/hl$e;->aly:[Ldef/hl$f;

    array-length v0, v0

    if-ge v1, v0, :cond_4

    .line 718
    iget-object v0, p0, Ldef/hl$e;->aly:[Ldef/hl$f;

    aget-object v0, v0, v1

    if-eqz v0, :cond_3

    const/4 v2, 0x3

    .line 720
    invoke-virtual {p1, v2, v0}, Ldef/zz;->b(ILdef/aah;)V

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 724
    :cond_4
    iget-wide v0, p0, Ldef/hl$e;->alz:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_5

    const/4 v0, 0x4

    .line 725
    iget-wide v4, p0, Ldef/hl$e;->alz:J

    invoke-virtual {p1, v0, v4, v5}, Ldef/zz;->c(IJ)V

    .line 727
    :cond_5
    iget-wide v0, p0, Ldef/hl$e;->alA:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_6

    const/4 v0, 0x5

    .line 728
    iget-wide v4, p0, Ldef/hl$e;->alA:J

    invoke-virtual {p1, v0, v4, v5}, Ldef/zz;->c(IJ)V

    .line 730
    :cond_6
    iget-wide v0, p0, Ldef/hl$e;->alB:J

    cmp-long v4, v0, v2

    if-eqz v4, :cond_7

    const/4 v0, 0x6

    .line 731
    iget-wide v1, p0, Ldef/hl$e;->alB:J

    invoke-virtual {p1, v0, v1, v2}, Ldef/zz;->c(IJ)V

    .line 733
    :cond_7
    iget-boolean v0, p0, Ldef/hl$e;->alC:Z

    if-eqz v0, :cond_8

    const/4 v0, 0x7

    .line 734
    iget-boolean v1, p0, Ldef/hl$e;->alC:Z

    invoke-virtual {p1, v0, v1}, Ldef/zz;->g(IZ)V

    .line 736
    :cond_8
    iget-boolean v0, p0, Ldef/hl$e;->alD:Z

    if-eqz v0, :cond_9

    const/16 v0, 0x8

    .line 737
    iget-boolean v1, p0, Ldef/hl$e;->alD:Z

    invoke-virtual {p1, v0, v1}, Ldef/zz;->g(IZ)V

    .line 739
    :cond_9
    iget-object v0, p0, Ldef/hl$e;->alE:Ldef/hk$a;

    if-eqz v0, :cond_a

    const/16 v0, 0x9

    .line 740
    iget-object v1, p0, Ldef/hl$e;->alE:Ldef/hk$a;

    invoke-virtual {p1, v0, v1}, Ldef/zz;->b(ILdef/aah;)V

    .line 742
    :cond_a
    invoke-super {p0, p1}, Ldef/aah;->a(Ldef/zz;)V

    return-void
.end method

.method public synthetic c(Ldef/zy;)Ldef/aah;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 640
    invoke-virtual {p0, p1}, Ldef/hl$e;->l(Ldef/zy;)Ldef/hl$e;

    move-result-object p1

    return-object p1
.end method

.method public l(Ldef/zy;)Ldef/hl$e;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 802
    :cond_0
    :goto_0
    invoke-virtual {p1}, Ldef/zy;->IR()I

    move-result v0

    if-eqz v0, :cond_12

    const/16 v1, 0xa

    if-eq v0, v1, :cond_10

    const/16 v1, 0x12

    const/4 v2, 0x0

    if-eq v0, v1, :cond_c

    const/16 v1, 0x1a

    if-eq v0, v1, :cond_8

    const/16 v1, 0x20

    if-eq v0, v1, :cond_7

    const/16 v1, 0x28

    if-eq v0, v1, :cond_6

    const/16 v1, 0x30

    if-eq v0, v1, :cond_5

    const/16 v1, 0x38

    if-eq v0, v1, :cond_4

    const/16 v1, 0x40

    if-eq v0, v1, :cond_3

    const/16 v1, 0x4a

    if-eq v0, v1, :cond_1

    .line 807
    invoke-static {p1, v0}, Ldef/aak;->b(Ldef/zy;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 880
    :cond_1
    iget-object v0, p0, Ldef/hl$e;->alE:Ldef/hk$a;

    if-nez v0, :cond_2

    .line 881
    new-instance v0, Ldef/hk$a;

    invoke-direct {v0}, Ldef/hk$a;-><init>()V

    iput-object v0, p0, Ldef/hl$e;->alE:Ldef/hk$a;

    .line 883
    :cond_2
    iget-object v0, p0, Ldef/hl$e;->alE:Ldef/hk$a;

    invoke-virtual {p1, v0}, Ldef/zy;->a(Ldef/aah;)V

    goto :goto_0

    .line 876
    :cond_3
    invoke-virtual {p1}, Ldef/zy;->IY()Z

    move-result v0

    iput-boolean v0, p0, Ldef/hl$e;->alD:Z

    goto :goto_0

    .line 872
    :cond_4
    invoke-virtual {p1}, Ldef/zy;->IY()Z

    move-result v0

    iput-boolean v0, p0, Ldef/hl$e;->alC:Z

    goto :goto_0

    .line 868
    :cond_5
    invoke-virtual {p1}, Ldef/zy;->IU()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/hl$e;->alB:J

    goto :goto_0

    .line 864
    :cond_6
    invoke-virtual {p1}, Ldef/zy;->IU()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/hl$e;->alA:J

    goto :goto_0

    .line 860
    :cond_7
    invoke-virtual {p1}, Ldef/zy;->IU()J

    move-result-wide v0

    iput-wide v0, p0, Ldef/hl$e;->alz:J

    goto :goto_0

    .line 841
    :cond_8
    invoke-static {p1, v1}, Ldef/aak;->c(Ldef/zy;I)I

    move-result v0

    .line 842
    iget-object v1, p0, Ldef/hl$e;->aly:[Ldef/hl$f;

    if-nez v1, :cond_9

    const/4 v1, 0x0

    goto :goto_1

    :cond_9
    iget-object v1, p0, Ldef/hl$e;->aly:[Ldef/hl$f;

    array-length v1, v1

    :goto_1
    add-int/2addr v0, v1

    .line 843
    new-array v0, v0, [Ldef/hl$f;

    if-eqz v1, :cond_a

    .line 846
    iget-object v3, p0, Ldef/hl$e;->aly:[Ldef/hl$f;

    invoke-static {v3, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 848
    :cond_a
    :goto_2
    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_b

    .line 849
    new-instance v2, Ldef/hl$f;

    invoke-direct {v2}, Ldef/hl$f;-><init>()V

    aput-object v2, v0, v1

    .line 850
    aget-object v2, v0, v1

    invoke-virtual {p1, v2}, Ldef/zy;->a(Ldef/aah;)V

    .line 851
    invoke-virtual {p1}, Ldef/zy;->IR()I

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 854
    :cond_b
    new-instance v2, Ldef/hl$f;

    invoke-direct {v2}, Ldef/hl$f;-><init>()V

    aput-object v2, v0, v1

    .line 855
    aget-object v1, v0, v1

    invoke-virtual {p1, v1}, Ldef/zy;->a(Ldef/aah;)V

    .line 856
    iput-object v0, p0, Ldef/hl$e;->aly:[Ldef/hl$f;

    goto/16 :goto_0

    .line 821
    :cond_c
    invoke-static {p1, v1}, Ldef/aak;->c(Ldef/zy;I)I

    move-result v0

    .line 822
    iget-object v1, p0, Ldef/hl$e;->alx:[Ldef/hl$f;

    if-nez v1, :cond_d

    const/4 v1, 0x0

    goto :goto_3

    :cond_d
    iget-object v1, p0, Ldef/hl$e;->alx:[Ldef/hl$f;

    array-length v1, v1

    :goto_3
    add-int/2addr v0, v1

    .line 823
    new-array v0, v0, [Ldef/hl$f;

    if-eqz v1, :cond_e

    .line 826
    iget-object v3, p0, Ldef/hl$e;->alx:[Ldef/hl$f;

    invoke-static {v3, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 828
    :cond_e
    :goto_4
    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_f

    .line 829
    new-instance v2, Ldef/hl$f;

    invoke-direct {v2}, Ldef/hl$f;-><init>()V

    aput-object v2, v0, v1

    .line 830
    aget-object v2, v0, v1

    invoke-virtual {p1, v2}, Ldef/zy;->a(Ldef/aah;)V

    .line 831
    invoke-virtual {p1}, Ldef/zy;->IR()I

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 834
    :cond_f
    new-instance v2, Ldef/hl$f;

    invoke-direct {v2}, Ldef/hl$f;-><init>()V

    aput-object v2, v0, v1

    .line 835
    aget-object v1, v0, v1

    invoke-virtual {p1, v1}, Ldef/zy;->a(Ldef/aah;)V

    .line 836
    iput-object v0, p0, Ldef/hl$e;->alx:[Ldef/hl$f;

    goto/16 :goto_0

    .line 813
    :cond_10
    iget-object v0, p0, Ldef/hl$e;->alw:Ldef/hl$a;

    if-nez v0, :cond_11

    .line 814
    new-instance v0, Ldef/hl$a;

    invoke-direct {v0}, Ldef/hl$a;-><init>()V

    iput-object v0, p0, Ldef/hl$e;->alw:Ldef/hl$a;

    .line 816
    :cond_11
    iget-object v0, p0, Ldef/hl$e;->alw:Ldef/hl$a;

    invoke-virtual {p1, v0}, Ldef/zy;->a(Ldef/aah;)V

    goto/16 :goto_0

    :cond_12
    return-object p0
.end method

.method protected rK()I
    .locals 7

    .line 747
    invoke-super {p0}, Ldef/aah;->rK()I

    move-result v0

    .line 748
    iget-object v1, p0, Ldef/hl$e;->alw:Ldef/hl$a;

    if-eqz v1, :cond_0

    .line 749
    iget-object v1, p0, Ldef/hl$e;->alw:Ldef/hl$a;

    const/4 v2, 0x1

    .line 750
    invoke-static {v2, v1}, Ldef/zz;->d(ILdef/aah;)I

    move-result v1

    add-int/2addr v0, v1

    .line 752
    :cond_0
    iget-object v1, p0, Ldef/hl$e;->alx:[Ldef/hl$f;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    iget-object v1, p0, Ldef/hl$e;->alx:[Ldef/hl$f;

    array-length v1, v1

    if-lez v1, :cond_3

    move v1, v0

    const/4 v0, 0x0

    .line 753
    :goto_0
    iget-object v3, p0, Ldef/hl$e;->alx:[Ldef/hl$f;

    array-length v3, v3

    if-ge v0, v3, :cond_2

    .line 754
    iget-object v3, p0, Ldef/hl$e;->alx:[Ldef/hl$f;

    aget-object v3, v3, v0

    if-eqz v3, :cond_1

    const/4 v4, 0x2

    .line 757
    invoke-static {v4, v3}, Ldef/zz;->d(ILdef/aah;)I

    move-result v3

    add-int/2addr v1, v3

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    move v0, v1

    .line 761
    :cond_3
    iget-object v1, p0, Ldef/hl$e;->aly:[Ldef/hl$f;

    if-eqz v1, :cond_5

    iget-object v1, p0, Ldef/hl$e;->aly:[Ldef/hl$f;

    array-length v1, v1

    if-lez v1, :cond_5

    .line 762
    :goto_1
    iget-object v1, p0, Ldef/hl$e;->aly:[Ldef/hl$f;

    array-length v1, v1

    if-ge v2, v1, :cond_5

    .line 763
    iget-object v1, p0, Ldef/hl$e;->aly:[Ldef/hl$f;

    aget-object v1, v1, v2

    if-eqz v1, :cond_4

    const/4 v3, 0x3

    .line 766
    invoke-static {v3, v1}, Ldef/zz;->d(ILdef/aah;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 770
    :cond_5
    iget-wide v1, p0, Ldef/hl$e;->alz:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_6

    const/4 v1, 0x4

    .line 771
    iget-wide v5, p0, Ldef/hl$e;->alz:J

    .line 772
    invoke-static {v1, v5, v6}, Ldef/zz;->h(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 774
    :cond_6
    iget-wide v1, p0, Ldef/hl$e;->alA:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_7

    const/4 v1, 0x5

    .line 775
    iget-wide v5, p0, Ldef/hl$e;->alA:J

    .line 776
    invoke-static {v1, v5, v6}, Ldef/zz;->h(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 778
    :cond_7
    iget-wide v1, p0, Ldef/hl$e;->alB:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_8

    const/4 v1, 0x6

    .line 779
    iget-wide v2, p0, Ldef/hl$e;->alB:J

    .line 780
    invoke-static {v1, v2, v3}, Ldef/zz;->h(IJ)I

    move-result v1

    add-int/2addr v0, v1

    .line 782
    :cond_8
    iget-boolean v1, p0, Ldef/hl$e;->alC:Z

    if-eqz v1, :cond_9

    const/4 v1, 0x7

    .line 783
    iget-boolean v2, p0, Ldef/hl$e;->alC:Z

    .line 784
    invoke-static {v1, v2}, Ldef/zz;->h(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 786
    :cond_9
    iget-boolean v1, p0, Ldef/hl$e;->alD:Z

    if-eqz v1, :cond_a

    const/16 v1, 0x8

    .line 787
    iget-boolean v2, p0, Ldef/hl$e;->alD:Z

    .line 788
    invoke-static {v1, v2}, Ldef/zz;->h(IZ)I

    move-result v1

    add-int/2addr v0, v1

    .line 790
    :cond_a
    iget-object v1, p0, Ldef/hl$e;->alE:Ldef/hk$a;

    if-eqz v1, :cond_b

    const/16 v1, 0x9

    .line 791
    iget-object v2, p0, Ldef/hl$e;->alE:Ldef/hk$a;

    .line 792
    invoke-static {v1, v2}, Ldef/zz;->d(ILdef/aah;)I

    move-result v1

    add-int/2addr v0, v1

    :cond_b
    return v0
.end method

.method public sL()Ldef/hl$e;
    .locals 3

    const/4 v0, 0x0

    .line 689
    iput-object v0, p0, Ldef/hl$e;->alw:Ldef/hl$a;

    .line 690
    invoke-static {}, Ldef/hl$f;->sM()[Ldef/hl$f;

    move-result-object v1

    iput-object v1, p0, Ldef/hl$e;->alx:[Ldef/hl$f;

    .line 691
    invoke-static {}, Ldef/hl$f;->sM()[Ldef/hl$f;

    move-result-object v1

    iput-object v1, p0, Ldef/hl$e;->aly:[Ldef/hl$f;

    const-wide/16 v1, 0x0

    .line 692
    iput-wide v1, p0, Ldef/hl$e;->alz:J

    .line 693
    iput-wide v1, p0, Ldef/hl$e;->alA:J

    .line 694
    iput-wide v1, p0, Ldef/hl$e;->alB:J

    const/4 v1, 0x0

    .line 695
    iput-boolean v1, p0, Ldef/hl$e;->alC:Z

    .line 696
    iput-boolean v1, p0, Ldef/hl$e;->alD:Z

    .line 697
    iput-object v0, p0, Ldef/hl$e;->alE:Ldef/hk$a;

    const/4 v0, -0x1

    .line 698
    iput v0, p0, Ldef/hl$e;->aZR:I

    return-object p0
.end method
