.class Ldev/verlari/relapse/MainActivity$Swatch;
.super Landroid/view/View;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/verlari/relapse/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Swatch"
.end annotation


# instance fields
.field final index:I

.field final l:Landroid/graphics/Paint;

.field final p:Landroid/graphics/Paint;

.field final path:Landroid/graphics/Path;

.field final synthetic this$0:Ldev/verlari/relapse/MainActivity;


# direct methods
.method constructor <init>(Ldev/verlari/relapse/MainActivity;I)V
    .locals 1

    .line 1555
    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$Swatch;->this$0:Ldev/verlari/relapse/MainActivity;

    .line 1556
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1551
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$Swatch;->p:Landroid/graphics/Paint;

    .line 1552
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$Swatch;->l:Landroid/graphics/Paint;

    .line 1553
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$Swatch;->path:Landroid/graphics/Path;

    .line 1557
    iput p2, p0, Ldev/verlari/relapse/MainActivity$Swatch;->index:I

    .line 1558
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 27

    .line 1562
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/MainActivity$Swatch;->getWidth()I

    move-result v8

    .line 1563
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/MainActivity$Swatch;->getHeight()I

    move-result v1

    .line 1564
    if-lez v8, :cond_2

    if-gtz v1, :cond_0

    goto/16 :goto_1

    .line 1567
    :cond_0
    sget-object v2, Ldev/verlari/relapse/MainActivity;->THEMES:[[I

    iget v3, v0, Ldev/verlari/relapse/MainActivity$Swatch;->index:I

    aget-object v9, v2, v3

    .line 1568
    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v10, v2

    .line 1569
    const v2, -0xfbf8f4

    invoke-virtual {v7, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 1571
    iget-object v2, v0, Ldev/verlari/relapse/MainActivity$Swatch;->p:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RadialGradient;

    int-to-float v6, v8

    const v4, 0x3e3851ec    # 0.18f

    mul-float v12, v6, v4

    int-to-float v5, v1

    const v1, 0x3da3d70a    # 0.08f

    mul-float v13, v5, v1

    const v1, 0x3f51eb85    # 0.82f

    mul-float v14, v10, v1

    const/4 v4, 0x2

    aget v1, v9, v4

    .line 1572
    const/16 v11, 0xaa

    invoke-static {v1, v11}, Ldev/verlari/relapse/MainActivity;->withAlpha(II)I

    move-result v1

    const/4 v15, 0x0

    aget v11, v9, v15

    const/16 v4, 0x44

    invoke-static {v11, v4}, Ldev/verlari/relapse/MainActivity;->withAlpha(II)I

    move-result v4

    const v11, 0x4070c

    filled-new-array {v1, v4, v11}, [I

    move-result-object v1

    const/4 v4, 0x3

    move/from16 v18, v5

    new-array v5, v4, [F

    fill-array-data v5, :array_0

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v7, v11

    move-object v11, v3

    move-object v15, v1

    move-object/from16 v16, v5

    invoke-direct/range {v11 .. v17}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 1571
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1574
    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v11, v0, Ldev/verlari/relapse/MainActivity$Swatch;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v13, v4

    const/4 v12, 0x2

    move v4, v6

    move/from16 v14, v18

    move v5, v14

    move v15, v6

    move-object v6, v11

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1575
    iget-object v1, v0, Ldev/verlari/relapse/MainActivity$Swatch;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/RadialGradient;

    const v3, 0x3f6147ae    # 0.88f

    mul-float v20, v15, v3

    const v3, 0x3f75c28f    # 0.96f

    mul-float v21, v14, v3

    const v3, 0x3f28f5c3    # 0.66f

    mul-float v22, v10, v3

    const/4 v3, 0x4

    aget v3, v9, v3

    .line 1576
    const/16 v4, 0xcc

    invoke-static {v3, v4}, Ldev/verlari/relapse/MainActivity;->withAlpha(II)I

    move-result v3

    filled-new-array {v3, v7}, [I

    move-result-object v23

    new-array v3, v12, [F

    fill-array-data v3, :array_1

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v19, v2

    move-object/from16 v24, v3

    invoke-direct/range {v19 .. v25}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 1575
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1578
    const/4 v2, 0x0

    const/4 v3, 0x0

    iget-object v6, v0, Ldev/verlari/relapse/MainActivity$Swatch;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v4, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1580
    iget-object v1, v0, Ldev/verlari/relapse/MainActivity$Swatch;->l:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1581
    iget-object v1, v0, Ldev/verlari/relapse/MainActivity$Swatch;->l:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1582
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v13, :cond_1

    .line 1583
    int-to-float v2, v1

    const v3, 0x3eb851ec    # 0.36f

    mul-float/2addr v3, v2

    const v4, 0x3dcccccd    # 0.1f

    add-float/2addr v3, v4

    mul-float v5, v14, v3

    .line 1584
    const v3, 0x3d0f5c29    # 0.035f

    mul-float/2addr v3, v2

    const v4, 0x3e4ccccd    # 0.2f

    sub-float v3, v4, v3

    mul-float/2addr v3, v14

    .line 1585
    iget-object v6, v0, Ldev/verlari/relapse/MainActivity$Swatch;->path:Landroid/graphics/Path;

    invoke-virtual {v6}, Landroid/graphics/Path;->reset()V

    .line 1586
    iget-object v6, v0, Ldev/verlari/relapse/MainActivity$Swatch;->path:Landroid/graphics/Path;

    neg-int v7, v8

    int-to-float v7, v7

    const v11, 0x3e6147ae    # 0.22f

    mul-float/2addr v7, v11

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v11, v3

    add-float/2addr v11, v5

    invoke-virtual {v6, v7, v11}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1587
    iget-object v6, v0, Ldev/verlari/relapse/MainActivity$Swatch;->path:Landroid/graphics/Path;

    mul-float v20, v15, v4

    const v4, 0x3fcccccd    # 1.6f

    mul-float/2addr v4, v3

    sub-float v21, v5, v4

    const v4, 0x3f1eb852    # 0.62f

    mul-float v22, v15, v4

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v3

    add-float v23, v5, v4

    const v4, 0x3f9c28f6    # 1.22f

    mul-float/2addr v4, v15

    const v11, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v11

    sub-float v25, v5, v3

    move-object/from16 v19, v6

    move/from16 v24, v4

    invoke-virtual/range {v19 .. v25}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1590
    iget-object v3, v0, Ldev/verlari/relapse/MainActivity$Swatch;->l:Landroid/graphics/Paint;

    const v5, 0x3c656042    # 0.014f

    mul-float/2addr v2, v5

    const v5, 0x3d99999a    # 0.075f

    sub-float/2addr v5, v2

    mul-float/2addr v5, v10

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1591
    iget-object v2, v0, Ldev/verlari/relapse/MainActivity$Swatch;->l:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/LinearGradient;

    const/16 v21, 0x0

    const/16 v23, 0x0

    const/4 v5, 0x0

    aget v6, v9, v5

    mul-int/lit8 v11, v1, 0x16

    rsub-int/lit8 v11, v11, 0x70

    .line 1592
    invoke-static {v6, v11}, Ldev/verlari/relapse/MainActivity;->withAlpha(II)I

    move-result v6

    filled-new-array {v5, v6, v5}, [I

    move-result-object v24

    new-array v6, v13, [F

    fill-array-data v6, :array_2

    sget-object v26, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v19, v3

    move/from16 v20, v7

    move/from16 v22, v4

    move-object/from16 v25, v6

    invoke-direct/range {v19 .. v26}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 1591
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1594
    iget-object v2, v0, Ldev/verlari/relapse/MainActivity$Swatch;->path:Landroid/graphics/Path;

    iget-object v3, v0, Ldev/verlari/relapse/MainActivity$Swatch;->l:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual {v4, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1582
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 1596
    :cond_1
    iget-object v1, v0, Ldev/verlari/relapse/MainActivity$Swatch;->l:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1597
    return-void

    .line 1565
    :cond_2
    :goto_1
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x3d23d70a    # 0.04f
        0x3f051eb8    # 0.52f
        0x3f800000    # 1.0f
    .end array-data
.end method
