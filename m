Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500973;
	b=cgSttLW4V2ztoqXXB31hRTVN1aSAiL0TlSon3jM6vS+gPB2AwTnwU10AslS54+4dEVVC
	 MzclOdfSHsOPpFG04vY2tBhIB/gEM6J+ew/lEsS/NNzUwynXRYr5nJpfqp3bNllHOKBSh
	 ArfplGab/fCfiQe3hKkfS2l0JqFEXD5feuHavYvskuh4GNdq5bS7XXZb2TeK8NgM3xtNU
	 bYwiAIFrErbtXwBFDQbCnIWg99OUEalf7Q8jOlpxPoPedwQ8g1uLv25WWN7sBDhcxJSFX
	 bl4BLSdH4ZrLxFhunrO6DmvQuweP0IEf0G07ucwawoFLskfATIjzDI0dH2LyAU23QIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500973;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=REDwFwi5EsDD30fkY1I9u4anQKraB+dNt5W7QGT5wJo=;
	b=pohb3xJWWSiqzEWQLDQFlKN1wng9aNlluWqnHarpgJhsfAN1ZffJ4TeH1c3JsbfIVGhk
	 PeR1iTYKmcp57ypFFV7SpYnvWn96SO2xK9nQX3j7QPJR9e5bYyq1FlOKt7yoYoT52LSwl
	 73GxpXEYvjDzhaCaF7q07N4OFa9e6K6/xH3agM5mHc/bLTJvtVUZs5rqVt6hHYCW/QlLv
	 R3nCHuRFvk+aK0P32x9lWW4YFpziZDxAnmX6CXoBgkbz6J5yw9ZZKRF6QJz69BwV1kaRK
	 aGyo9D/GQKsLXmjnuouPRU8th7sW9+lbQozUvmNwt2S0mUuAuKzXqOsLJav/bdWLbtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=NNCjmL4j;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E62C8606A336
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 09:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62C8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=NNCjmL4j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797500971;
	bh=LMjqxCKwr0Vg3gCPsGwlvvmrMUDPyeEYs2Vk9cZVzPs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NNCjmL4jW0UgadoRizw9ZYU1tJm140dYWCzBzHitK85RDnLni442k5wa/bZy1lw4v
	 YEQEO3T5e6aGy/elCti1da5AukLUQ0YS2tTw3Zf5r1ROtOMlwUY3lruJl1u27IaWtt
	 esfZoHTG56xiPU4x2TpejkHPTNv5Pvs3xOkisiGvOuTbBsendKE0ZUcfxWKQkKhaBe
	 DzMI+HC4HGUrvSitsfPWSerjYGJHmhgeXwhV0lmGAkRp+1WTVDo08ku+lhwz0iOKpW
	 RKnHwKqFlnUAzlCOFOr4bUtJB95HM+VkelF0KUOPhfwokMWUH2Njy+CJ+QNwvOgz5W
	 vZn9758hUXL4A==
Received: from vignesh-thinkpad.. (unknown [100.64.0.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: vignesh)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id ADB1A17E03CA;
	Thu, 17 Dec 2026 10:49:27 +0100 (CET)
From: Vignesh Raman <vignesh.raman@collabora.com>
To: dri-devel@lists.freedesktop.org
Cc: daniels@collabora.com,
	valentine.burley@collabora.com,
	helen.fornazier@gmail.com,
	airlied@gmail.com,
	simona.vetter@ffwll.ch,
	dmitry.baryshkov@oss.qualcomm.com,
	lumag@kernel.org,
	robdclark@gmail.com,
	robin.clark@oss.qualcomm.com,
	linux-mediatek@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	amd-gfx@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 1/2] drm/ci: Remove rk3399 jobs
Date: Thu, 17 Dec 2026 15:19:10 +0530
Message-ID: <20261217094916.3260449-2-vignesh.raman@collabora.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217094916.3260449-1-vignesh.raman@collabora.com>
References: <20261217094916.3260449-1-vignesh.raman@collabora.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

rk3399-gru-kevin devices in the LAVA lab have been retired.
So remove the corresponding jobs from CI.

Signed-off-by: Vignesh Raman <vignesh.raman@collabora.com>
Reviewed-by: Valentine Burley <valentine.burley@collabora.com>
---
 drivers/gpu/drm/ci/build.sh                   |   3 +-
 drivers/gpu/drm/ci/test.yml                   |  21 --
 .../drm/ci/xfails/panfrost-rk3399-fails.txt   |   3 -
 .../drm/ci/xfails/panfrost-rk3399-flakes.txt  |   6 -
 .../drm/ci/xfails/panfrost-rk3399-skips.txt   |  27 ---
 .../drm/ci/xfails/rockchip-rk3399-fails.txt   |  76 --------
 .../drm/ci/xfails/rockchip-rk3399-flakes.txt  | 181 ------------------
 .../drm/ci/xfails/rockchip-rk3399-skips.txt   |  26 ---
 8 files changed, 1 insertion(+), 342 deletions(-)
 delete mode 100644 drivers/gpu/drm/ci/xfails/panfrost-rk3399-fails.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/panfrost-rk3399-flakes.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/panfrost-rk3399-skips.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/rockchip-rk3399-fails.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/rockchip-rk3399-flakes.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/rockchip-rk3399-skips.txt

diff --git a/drivers/gpu/drm/ci/build.sh b/drivers/gpu/drm/ci/build.sh
index fdaa26ad79d6..6f4dfd745a1a 100644
--- a/drivers/gpu/drm/ci/build.sh
+++ b/drivers/gpu/drm/ci/build.sh
@@ -15,8 +15,7 @@ apt-get install -y python3-lxml
 if [[ "$KERNEL_ARCH" = "arm64" ]]; then
     GCC_ARCH="aarch64-linux-gnu"
     DEBIAN_ARCH="arm64"
-    DEVICE_TREES="arch/arm64/boot/dts/rockchip/rk3399-gru-kevin.dtb"
-    DEVICE_TREES+=" arch/arm64/boot/dts/rockchip/rk3588-rock-5b.dtb"
+    DEVICE_TREES="arch/arm64/boot/dts/rockchip/rk3588-rock-5b.dtb"
     DEVICE_TREES+=" arch/arm64/boot/dts/amlogic/meson-gxl-s805x-libretech-ac.dtb"
     DEVICE_TREES+=" arch/arm64/boot/dts/allwinner/sun50i-h6-pine-h64.dtb"
     DEVICE_TREES+=" arch/arm64/boot/dts/amlogic/meson-gxm-khadas-vim2.dtb"
diff --git a/drivers/gpu/drm/ci/test.yml b/drivers/gpu/drm/ci/test.yml
index 3777189e9737..fed30377936c 100644
--- a/drivers/gpu/drm/ci/test.yml
+++ b/drivers/gpu/drm/ci/test.yml
@@ -185,17 +185,6 @@ msm:sm8350-hdk:
     KERNEL_IMAGE_TYPE: "zimage"
     RUNNER_TAG: mesa-ci-x86-64-lava-rk3288-veyron-jaq
 
-.rk3399:
-  extends:
-    - .lava-igt:arm64
-    - .rockchip-device
-  parallel: 2
-  variables:
-    DEVICE_TYPE: rk3399-gru-kevin
-    GPU_VERSION: rk3399
-    KERNEL_IMAGE_TYPE: ""
-    RUNNER_TAG: mesa-ci-x86-64-lava-rk3399-gru-kevin
-
 .rk3588:
   extends:
     - .lava-igt:arm64
@@ -219,16 +208,6 @@ panfrost:rk3288:
     - .rk3288
     - .panfrost-gpu
 
-rockchip:rk3399:
-  extends:
-    - .rk3399
-    - .rockchip-display
-
-panfrost:rk3399:
-  extends:
-    - .rk3399
-    - .panfrost-gpu
-
 rockchip:rk3588:
   extends:
     - .rk3588
diff --git a/drivers/gpu/drm/ci/xfails/panfrost-rk3399-fails.txt b/drivers/gpu/drm/ci/xfails/panfrost-rk3399-fails.txt
deleted file mode 100644
index cc5f7fe98dd7..000000000000
--- a/drivers/gpu/drm/ci/xfails/panfrost-rk3399-fails.txt
+++ /dev/null
@@ -1,3 +0,0 @@
-core_setmaster@master-drop-set-user,Fail
-panfrost/panfrost_prime@gem-prime-import,Fail
-panfrost/panfrost_submit@pan-submit-error-bad-requirements,Fail
diff --git a/drivers/gpu/drm/ci/xfails/panfrost-rk3399-flakes.txt b/drivers/gpu/drm/ci/xfails/panfrost-rk3399-flakes.txt
deleted file mode 100644
index ac4f8f7244d4..000000000000
--- a/drivers/gpu/drm/ci/xfails/panfrost-rk3399-flakes.txt
+++ /dev/null
@@ -1,6 +0,0 @@
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/5cc34a8b-c1fa-4744-9031-2d33ecf41011@collabora.com/T/#u
-# Failure Rate: 50
-# IGT Version: 1.28-g0df7b9b97
-# Linux Version: 6.9.0-rc7
-panfrost/panfrost_submit@pan-unhandled-pagefault
diff --git a/drivers/gpu/drm/ci/xfails/panfrost-rk3399-skips.txt b/drivers/gpu/drm/ci/xfails/panfrost-rk3399-skips.txt
deleted file mode 100644
index af99ac54c3a5..000000000000
--- a/drivers/gpu/drm/ci/xfails/panfrost-rk3399-skips.txt
+++ /dev/null
@@ -1,27 +0,0 @@
-# Suspend to RAM seems to be broken on this machine
-.*suspend.*
-
-# Skip driver specific tests
-^amdgpu.*
-^msm.*
-nouveau_.*
-^v3d.*
-^vc4.*
-^vmwgfx*
-
-# Skip intel specific tests
-gem_.*
-i915_.*
-tools_test.*
-kms_dp_link_training.*
-
-# Panfrost is not a KMS driver, so skip the KMS tests
-kms_.*
-
-# Skip display functionality tests for GPU-only drivers
-dumb_buffer.*
-fbdev.*
-
-# Currently fails and causes coverage loss for other tests
-# since core_getversion also fails.
-core_hotunplug.*
diff --git a/drivers/gpu/drm/ci/xfails/rockchip-rk3399-fails.txt b/drivers/gpu/drm/ci/xfails/rockchip-rk3399-fails.txt
deleted file mode 100644
index 5110ce2dc56e..000000000000
--- a/drivers/gpu/drm/ci/xfails/rockchip-rk3399-fails.txt
+++ /dev/null
@@ -1,76 +0,0 @@
-core_setmaster@master-drop-set-user,Fail
-kms_atomic_transition@modeset-transition,Fail
-kms_atomic_transition@modeset-transition-fencing,Fail
-kms_atomic_transition@plane-toggle-modeset-transition,Fail
-kms_cursor_crc@async-cursor-crc-framebuffer-change,Fail
-kms_cursor_crc@async-cursor-crc-position-change,Fail
-kms_cursor_crc@cursor-alpha-opaque,Fail
-kms_cursor_crc@cursor-alpha-transparent,Fail
-kms_cursor_crc@cursor-dpms,Fail
-kms_cursor_crc@cursor-offscreen-32x10,Fail
-kms_cursor_crc@cursor-offscreen-32x32,Fail
-kms_cursor_crc@cursor-offscreen-64x21,Fail
-kms_cursor_crc@cursor-offscreen-64x64,Fail
-kms_cursor_crc@cursor-onscreen-32x10,Fail
-kms_cursor_crc@cursor-onscreen-32x32,Fail
-kms_cursor_crc@cursor-onscreen-64x21,Fail
-kms_cursor_crc@cursor-onscreen-64x64,Fail
-kms_cursor_crc@cursor-random-32x10,Fail
-kms_cursor_crc@cursor-random-32x32,Fail
-kms_cursor_crc@cursor-random-64x21,Fail
-kms_cursor_crc@cursor-random-64x64,Fail
-kms_cursor_crc@cursor-rapid-movement-32x10,Fail
-kms_cursor_crc@cursor-rapid-movement-32x32,Fail
-kms_cursor_crc@cursor-rapid-movement-64x21,Fail
-kms_cursor_crc@cursor-rapid-movement-64x64,Fail
-kms_cursor_crc@cursor-size-change,Fail
-kms_cursor_crc@cursor-size-hints,Fail
-kms_cursor_crc@cursor-sliding-32x10,Fail
-kms_cursor_crc@cursor-sliding-32x32,Fail
-kms_cursor_crc@cursor-sliding-64x21,Fail
-kms_cursor_crc@cursor-sliding-64x64,Fail
-kms_cursor_edge_walk@64x64-left-edge,Fail
-kms_cursor_legacy@basic-flip-before-cursor-atomic,Fail
-kms_cursor_legacy@basic-flip-before-cursor-legacy,Fail
-kms_cursor_legacy@cursor-vs-flip-atomic,Fail
-kms_cursor_legacy@cursor-vs-flip-atomic-transitions,Fail
-kms_cursor_legacy@cursor-vs-flip-legacy,Fail
-kms_cursor_legacy@cursor-vs-flip-toggle,Fail
-kms_cursor_legacy@flip-vs-cursor-atomic,Fail
-kms_cursor_legacy@flip-vs-cursor-crc-atomic,Fail
-kms_cursor_legacy@flip-vs-cursor-crc-legacy,Fail
-kms_cursor_legacy@flip-vs-cursor-legacy,Fail
-kms_cursor_legacy@long-nonblocking-modeset-vs-cursor-atomic,Fail
-kms_flip@basic-flip-vs-dpms,Fail
-kms_flip@basic-flip-vs-wf_vblank,Fail
-kms_flip@blocking-wf_vblank,Fail
-kms_flip@flip-vs-dpms-on-nop,Fail
-kms_flip@flip-vs-dpms-on-nop-interruptible,Fail
-kms_flip@flip-vs-modeset-vs-hang,Fail
-kms_flip@flip-vs-panning,Fail
-kms_flip@flip-vs-panning-interruptible,Fail
-kms_flip@flip-vs-panning-vs-hang,Fail
-kms_flip@modeset-vs-vblank-race,Fail
-kms_flip@plain-flip-fb-recreate,Fail
-kms_flip@plain-flip-fb-recreate-interruptible,Fail
-kms_flip@plain-flip-ts-check,Fail
-kms_flip@wf_vblank-ts-check-interruptible,Fail
-kms_invalid_mode@int-max-clock,Fail
-kms_invalid_mode@overflow-vrefresh,Fail
-kms_lease@lease-uevent,Fail
-kms_lease@page-flip-implicit-plane,Fail
-kms_pipe_crc_basic@compare-crc-sanitycheck-nv12,Fail
-kms_pipe_crc_basic@compare-crc-sanitycheck-xr24,Fail
-kms_pipe_crc_basic@disable-crc-after-crtc,Fail
-kms_pipe_crc_basic@nonblocking-crc,Fail
-kms_pipe_crc_basic@nonblocking-crc-frame-sequence,Fail
-kms_pipe_crc_basic@read-crc,Fail
-kms_pipe_crc_basic@read-crc-frame-sequence,Fail
-kms_plane_cursor@primary,Fail
-kms_plane@pixel-format,Fail
-kms_plane@pixel-format-source-clamping,Fail
-kms_plane@plane-panning-bottom-right,Fail
-kms_plane@plane-panning-top-left,Fail
-kms_plane@plane-position-covered,Fail
-kms_plane@plane-position-hole,Fail
-kms_universal_plane@universal-plane-functional,Fail
diff --git a/drivers/gpu/drm/ci/xfails/rockchip-rk3399-flakes.txt b/drivers/gpu/drm/ci/xfails/rockchip-rk3399-flakes.txt
deleted file mode 100644
index 918dd33c2092..000000000000
--- a/drivers/gpu/drm/ci/xfails/rockchip-rk3399-flakes.txt
+++ /dev/null
@@ -1,181 +0,0 @@
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/linux-rockchip/3e267d0c-fde4-4533-b001-6ab7d7c03546@collabora.com/T/#u
-# Failure Rate: 50
-# IGT Version: 1.28-gf13702b8e
-# Linux Version: 6.10.0-rc5
-kms_bw@linear-tiling-1-displays-2560x1440p
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/linux-rockchip/3e267d0c-fde4-4533-b001-6ab7d7c03546@collabora.com/T/#u
-# Failure Rate: 50
-# IGT Version: 1.28-gf13702b8e
-# Linux Version: 6.10.0-rc5
-kms_cursor_legacy@nonblocking-modeset-vs-cursor-atomic
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/linux-rockchip/3e267d0c-fde4-4533-b001-6ab7d7c03546@collabora.com/T/#u
-# Failure Rate: 50
-# IGT Version: 1.28-gf13702b8e
-# Linux Version: 6.10.0-rc5
-kms_flip@dpms-vs-vblank-race-interruptible
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/linux-rockchip/3e267d0c-fde4-4533-b001-6ab7d7c03546@collabora.com/T/#u
-# Failure Rate: 50
-# IGT Version: 1.28-gf13702b8e
-# Linux Version: 6.10.0-rc5
-kms_flip@flip-vs-absolute-wf_vblank-interruptible
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/linux-rockchip/3e267d0c-fde4-4533-b001-6ab7d7c03546@collabora.com/T/#u
-# Failure Rate: 50
-# IGT Version: 1.28-gf13702b8e
-# Linux Version: 6.10.0-rc5
-kms_flip@flip-vs-wf_vblank-interruptible
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/linux-rockchip/3e267d0c-fde4-4533-b001-6ab7d7c03546@collabora.com/T/#u
-# Failure Rate: 50
-# IGT Version: 1.28-gf13702b8e
-# Linux Version: 6.10.0-rc5
-kms_setmode@basic
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/linux-rockchip/3e267d0c-fde4-4533-b001-6ab7d7c03546@collabora.com/T/#u
-# Failure Rate: 50
-# IGT Version: 1.28-gf13702b8e
-# Linux Version: 6.10.0-rc5
-kms_bw@connected-linear-tiling-1-displays-2560x1440p
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/linux-rockchip/7505ac00-29ef-4ad9-8904-94b4c024c02b@collabora.com/T/#t
-# Failure Rate: 50
-# IGT Version: 1.28-ga73311079
-# Linux Version: 6.11.0-rc2
-kms_flip@wf_vblank-ts-check
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/linux-rockchip/7505ac00-29ef-4ad9-8904-94b4c024c02b@collabora.com/T/#t
-# Failure Rate: 50
-# IGT Version: 1.28-ga73311079
-# Linux Version: 6.11.0-rc5
-kms_flip@dpms-vs-vblank-race
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/linux-rockchip/7505ac00-29ef-4ad9-8904-94b4c024c02b@collabora.com/T/#t
-# Failure Rate: 50
-# IGT Version: 1.28-ga73311079
-# Linux Version: 6.11.0-rc5
-kms_bw@linear-tiling-2-displays-2160x1440p
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/linux-rockchip/7505ac00-29ef-4ad9-8904-94b4c024c02b@collabora.com/T/#t
-# Failure Rate: 50
-# IGT Version: 1.28-ga73311079
-# Linux Version: 6.11.0-rc5
-kms_flip@flip-vs-expired-vblank
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/f944dd08-c88c-49ae-aff0-274374550a93@collabora.com/T/#u
-# Failure Rate: 40
-# IGT Version: 1.29-g33adea9eb
-# Linux Version: 6.13.0-rc2
-kms_bw@linear-tiling-1-displays-2160x1440p
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/afa2d3bf-29f2-488d-8cc9-f30d461444b0@collabora.com/T/#u
-# Failure Rate: 80
-# IGT Version: 1.29-g33adea9eb
-# Linux Version: 6.13.0-rc2
-kms_plane_multiple@tiling-none
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/6fdaa97f-c1a5-4216-831f-dbb7c5f90498@collabora.com/T/#u
-# Failure Rate: 100
-# IGT Version: 1.29-g33adea9eb
-# Linux Version: 6.13.0-rc2
-kms_bw@linear-tiling-1-displays-1920x1080p
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/616aa015-9574-4527-9d07-d8d698bbcc3c@collabora.com/T/#u
-# Failure Rate: 100
-# IGT Version: 1.29-g33adea9eb
-# Linux Version: 6.13.0-rc2
-kms_plane@plane-position-hole-dpms
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/7a1b888f-d7db-4ed7-96cd-3975ace837fb@collabora.com/T/#u
-# Failure Rate: 100
-# IGT Version: 1.29-g33adea9eb
-# Linux Version: 6.13.0-rc2
-kms_flip@flip-vs-absolute-wf_vblank
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/f17fffb6-abc4-464e-8465-395311b01f6a@collabora.com/T/#u
-# Failure Rate: 100
-# IGT Version: 1.29-g33adea9eb
-# Linux Version: 6.13.0-rc2
-kms_flip@flip-vs-blocking-wf-vblank
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/9b590b26-1bf9-4951-b6a3-ef6c67e6a1c6@collabora.com/T/#u
-# Failure Rate: 60
-# IGT Version: 1.29-g33adea9eb
-# Linux Version: 6.13.0-rc2
-kms_bw@linear-tiling-2-displays-1920x1080p
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/059545fa-65b1-4f5c-a13e-4d2898679f51@collabora.com/T/#u
-# Failure Rate: 20
-# IGT Version: 1.29-g33adea9eb
-# Linux Version: 6.13.0-rc2
-kms_flip@modeset-vs-vblank-race-interruptible
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/eece9a80-42f3-41f4-86cc-69d8a51b976a@collabora.com/T/#u
-# Failure Rate: 20
-# IGT Version: 1.30-g04bedb923
-# Linux Version: 6.14.0-rc4
-kms_bw@connected-linear-tiling-1-displays-2160x1440p
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/63dfd5b7-8a54-44a3-9530-f8dcd77a21d1@collabora.com/T/#u
-# Failure Rate: 20
-# IGT Version: 1.30-g04bedb923
-# Linux Version: 6.14.0-rc4
-kms_bw@linear-tiling-1-displays-3840x2160p
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/7b6e2e3b-2ea2-4cd7-92a5-68d23a63e426@collabora.com/T/#u
-# Failure Rate: 60
-# IGT Version: 2.1-g26ddb59c1
-# Linux Version: 6.16.0-rc2
-kms_color@gamma
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/e29c2892-08f2-423f-af72-e4d8b207fd1c@collabora.com/T/#u
-# Failure Rate: 60
-# IGT Version: 2.1-g26ddb59c1
-# Linux Version: 6.16.0-rc2
-kms_bw@connected-linear-tiling-1-displays-3840x2160p
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/ad9ce463-c803-4502-ae89-381a6b6eb19f@collabora.com/T/#u
-# Failure Rate: 40
-# IGT Version: 2.1-g26ddb59c1
-# Linux Version: 6.16.0-rc2
-kms_color@legacy-gamma
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/59724e10-12ca-4481-b0e4-72d7b6e4dae0@collabora.com/T/#u
-# Failure Rate: 40
-# IGT Version: 2.1-g26ddb59c1
-# Linux Version: 6.16.0-rc2
-kms_flip@plain-flip-ts-check-interruptible
-
-# Board Name: rk3399-gru-kevin
-# Bug Report: https://lore.kernel.org/dri-devel/d790db5f-a1ba-47f9-9af0-d3287ef3274c@collabora.com/T/#u
-# Failure Rate: 20
-# IGT Version: 2.1-g26ddb59c1
-# Linux Version: 6.16.0-rc2
-kms_bw@linear-tiling-2-displays-3840x2160p
diff --git a/drivers/gpu/drm/ci/xfails/rockchip-rk3399-skips.txt b/drivers/gpu/drm/ci/xfails/rockchip-rk3399-skips.txt
deleted file mode 100644
index b83ec75161b2..000000000000
--- a/drivers/gpu/drm/ci/xfails/rockchip-rk3399-skips.txt
+++ /dev/null
@@ -1,26 +0,0 @@
-# Suspend to RAM seems to be broken on this machine
-.*suspend.*
-
-# Skip driver specific tests
-^amdgpu.*
-^msm.*
-nouveau_.*
-^panfrost.*
-^v3d.*
-^vc4.*
-^vmwgfx*
-
-# Skip intel specific tests
-gem_.*
-i915_.*
-tools_test.*
-kms_dp_link_training.*
-
-# Currently fails and causes coverage loss for other tests
-# since core_getversion also fails.
-core_hotunplug.*
-
-# IGT issue. is_joiner_mode() should return false for non-Intel hardware.
-# https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/162
-kms_display_modes@extended-mode-basic
-kms_display_modes@mst-extended-mode-negative
-- 
2.47.3

