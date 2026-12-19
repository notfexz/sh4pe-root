.class Ldev/verlari/relapse/MainActivity$GlowDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/verlari/relapse/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "GlowDrawable"
.end annotation


# instance fields
.field private final linePaint:Landroid/graphics/Paint;

.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field final synthetic this$0:Ldev/verlari/relapse/MainActivity;


# direct methods
.method constructor <init>(Ldev/verlari/relapse/MainActivity;)V
    .locals 1

    .line 3415
    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$GlowDrawable;->this$0:Ldev/verlari/relapse/MainActivity;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 3416
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$GlowDrawable;->paint:Landroid/graphics/Paint;

    .line 3417
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$GlowDrawable;->linePaint:Landroid/graphics/Paint;

    .line 3418
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Ldev/verlari/relapse/MainActivity$GlowDrawable;->path:Landroid/graphics/Path;

    return-void
.end method

.method private bloom(Landroid/graphics/Canvas;FFFIIII)V
    .locals 11

    .line 3421
    move-object v0, p0

    move/from16 v1, p5

    iget-object v2, v0, Ldev/verlari/relapse/MainActivity$GlowDrawable;->paint:Landroid/graphics/Paint;

    new-instance v10, Landroid/graphics/RadialGradient;

    .line 3422
    const/16 v3, 0x22

    invoke-static {v1, v3}, Ldev/verlari/relapse/MainActivity;->withAlpha(II)I

    move-result v3

    move/from16 v4, p6

    filled-new-array {v1, v3, v4}, [I

    move-result-object v7

    const/4 v1, 0x3

    new-array v8, v1, [F

    fill-array-data v8, :array_0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v3, v10

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    .line 3421
    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3424
    const/4 v1, 0x0

    const/4 v2, 0x0

    move/from16 v3, p7

    int-to-float v3, v3

    move/from16 v4, p8

    int-to-float v4, v4

    iget-object v5, v0, Ldev/verlari/relapse/MainActivity$GlowDrawable;->paint:Landroid/graphics/Paint;

    move p2, v1

    move p3, v2

    move p4, v3

    move/from16 p5, v4

    move-object/from16 p6, v5

    invoke-virtual/range {p1 .. p6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 3425
    return-void

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 25

    .line 3429
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/MainActivity$GlowDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v11

    .line 3430
    invoke-virtual/range {p0 .. p0}, Ldev/verlari/relapse/MainActivity$GlowDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v12

    .line 3431
    if-lez v11, :cond_2

    if-gtz v12, :cond_0

    goto/16 :goto_1

    .line 3434
    :cond_0
    const v0, -0xfbf8f4

    invoke-virtual {v10, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 3435
    invoke-static {v11, v12}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v13, v0

    .line 3437
    int-to-float v14, v11

    const v0, 0x3da3d70a    # 0.08f

    mul-float v2, v14, v0

    int-to-float v15, v12

    const/4 v0, 0x0

    mul-float v3, v15, v0

    const v0, 0x3f28f5c3    # 0.66f

    mul-float v4, v13, v0

    iget-object v0, v9, Ldev/verlari/relapse/MainActivity$GlowDrawable;->this$0:Ldev/verlari/relapse/MainActivity;

    iget v5, v0, Ldev/verlari/relapse/MainActivity;->GLOW_A:I

    const v6, 0x4070c

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v7, v11

    move v8, v12

    invoke-direct/range {v0 .. v8}, Ldev/verlari/relapse/MainActivity$GlowDrawable;->bloom(Landroid/graphics/Canvas;FFFIIII)V

    .line 3438
    const v0, 0x3f70a3d7    # 0.94f

    mul-float v2, v14, v0

    const v0, 0x3e0f5c29    # 0.14f

    mul-float v3, v15, v0

    const/high16 v16, 0x3f000000    # 0.5f

    mul-float v4, v13, v16

    iget-object v0, v9, Ldev/verlari/relapse/MainActivity$GlowDrawable;->this$0:Ldev/verlari/relapse/MainActivity;

    iget v5, v0, Ldev/verlari/relapse/MainActivity;->GLOW_B:I

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v8}, Ldev/verlari/relapse/MainActivity$GlowDrawable;->bloom(Landroid/graphics/Canvas;FFFIIII)V

    .line 3439
    const v0, 0x3ed70a3d    # 0.42f

    mul-float v2, v14, v0

    const v0, 0x3f87ae14    # 1.06f

    mul-float v3, v15, v0

    const v0, 0x3f1eb852    # 0.62f

    mul-float v4, v13, v0

    iget-object v0, v9, Ldev/verlari/relapse/MainActivity$GlowDrawable;->this$0:Ldev/verlari/relapse/MainActivity;

    iget v5, v0, Ldev/verlari/relapse/MainActivity;->GLOW_C:I

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v8}, Ldev/verlari/relapse/MainActivity$GlowDrawable;->bloom(Landroid/graphics/Canvas;FFFIIII)V

    .line 3441
    iget-object v0, v9, Ldev/verlari/relapse/MainActivity$GlowDrawable;->linePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3442
    iget-object v0, v9, Ldev/verlari/relapse/MainActivity$GlowDrawable;->linePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 3443
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    .line 3444
    int-to-float v2, v1

    const v3, 0x3e8a3d71    # 0.27f

    mul-float/2addr v3, v2

    const v4, 0x3d23d70a    # 0.04f

    add-float/2addr v3, v4

    mul-float/2addr v3, v15

    .line 3445
    const v4, 0x3ce56042    # 0.028f

    mul-float/2addr v4, v2

    const v5, 0x3db851ec    # 0.09f

    add-float/2addr v4, v5

    mul-float/2addr v4, v15

    .line 3446
    iget-object v5, v9, Ldev/verlari/relapse/MainActivity$GlowDrawable;->path:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    .line 3447
    iget-object v5, v9, Ldev/verlari/relapse/MainActivity$GlowDrawable;->path:Landroid/graphics/Path;

    neg-int v6, v11

    int-to-float v6, v6

    const v7, 0x3e4ccccd    # 0.2f

    mul-float/2addr v6, v7

    mul-float v7, v4, v16

    add-float/2addr v7, v3

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 3448
    iget-object v5, v9, Ldev/verlari/relapse/MainActivity$GlowDrawable;->path:Landroid/graphics/Path;

    const v7, 0x3e6147ae    # 0.22f

    mul-float v18, v14, v7

    const v7, 0x3fb33333    # 1.4f

    mul-float/2addr v7, v4

    sub-float v19, v3, v7

    const v7, 0x3f147ae1    # 0.58f

    mul-float v20, v14, v7

    const v7, 0x3fe66666    # 1.8f

    mul-float/2addr v7, v4

    add-float v21, v3, v7

    const v7, 0x3f99999a    # 1.2f

    mul-float/2addr v7, v14

    const v8, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, v8

    sub-float v23, v3, v4

    move-object/from16 v17, v5

    move/from16 v22, v7

    invoke-virtual/range {v17 .. v23}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 3451
    iget-object v3, v9, Ldev/verlari/relapse/MainActivity$GlowDrawable;->linePaint:Landroid/graphics/Paint;

    const v4, 0x3c343958    # 0.011f

    mul-float/2addr v2, v4

    const v4, 0x3d449ba6    # 0.048f

    add-float/2addr v2, v4

    mul-float/2addr v2, v13

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 3452
    iget-object v2, v9, Ldev/verlari/relapse/MainActivity$GlowDrawable;->this$0:Ldev/verlari/relapse/MainActivity;

    iget v2, v2, Ldev/verlari/relapse/MainActivity;->ACCENT:I

    mul-int/lit8 v3, v1, 0x6

    rsub-int/lit8 v3, v3, 0x26

    invoke-static {v2, v3}, Ldev/verlari/relapse/MainActivity;->withAlpha(II)I

    move-result v2

    .line 3453
    iget-object v3, v9, Ldev/verlari/relapse/MainActivity$GlowDrawable;->linePaint:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    const/16 v19, 0x0

    const/16 v21, 0x0

    filled-new-array {v0, v2, v0}, [I

    move-result-object v22

    const/4 v2, 0x3

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    sget-object v24, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v17, v4

    move/from16 v18, v6

    move/from16 v20, v7

    move-object/from16 v23, v2

    invoke-direct/range {v17 .. v24}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3456
    iget-object v2, v9, Ldev/verlari/relapse/MainActivity$GlowDrawable;->path:Landroid/graphics/Path;

    iget-object v3, v9, Ldev/verlari/relapse/MainActivity$GlowDrawable;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 3443
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 3458
    :cond_1
    iget-object v0, v9, Ldev/verlari/relapse/MainActivity$GlowDrawable;->linePaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3459
    return-void

    .line 3432
    :cond_2
    :goto_1
    return-void

    :array_0
    .array-data 4
        0x3d4ccccd    # 0.05f
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public getOpacity()I
    .locals 1

    .line 3471
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    .line 3463
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    .line 3467
    return-void
.end method
