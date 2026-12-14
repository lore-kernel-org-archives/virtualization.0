Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251010;
	b=f7xC6r/578gG+cPKvahUHTVnUErXzLHMldq4vtDxIMXR/14LGqFcULZxelSpwhxZydQe
	 gC1Ad0f0OFU+DMPTId7tNnsk2yV6Ney6HR87MA4DxEvdl9Eraa45GbEXbN2aoVAx+bCZ1
	 hBM/9g+HKJ3Q5o0MR3shg3kCyORnIaRvv4wWrhC3kAUedJcpdE1EYtXEroytdUUcstnv/
	 Y3AG55LYKZ50UEFpR34rFCwWoZ28yvHInk8rB5zkfrPiOkhp9+xoiPmvO6xQ9q6jcRqyH
	 j1yGLEtv5zli+5pLWxRY7DeYrZxMU4DaEuK+YmggHfs0rqFeStYJjkytrcJ/LN/8ogA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8a+g0TwBj8MIgAFrH398MfHkrR0VFbEtCgSiEokul1g=;
	b=wWCRKbNZO98FZHgKOqGx3lJgzmE7Q0YLeVZzNo78iT22IlGB2JiCc9+a4dJNSFwpqYpC
	 Um8IR4gskS854tx5ZTuVS3INwnZriL0DExvXrnvgP0RK2K2PANNeZcPXfWmPCj3zz+pyO
	 d1kdXxGCbe8JR/cUVEerXoPA0nvxTjvr2zpqJt+RsIS5yfax2Dpsc8se1aCCQ6o2/fyek
	 mlyh162PYPZEifyuHxCc1uuou8Hq46cP5VzbquCNMiHHJ5u8hX1eLxVaNTflbD6wb5Kaa
	 Iq/u8A+mX8Jz11KXuxhLUs6GTOdmamn5OX8b/fYXxuxE16GGpC6vwKhyi2DrwkDa3MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tY3VLBPD;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B538606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 12:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B538606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tY3VLBPD
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso26479335e9.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 04:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251008; x=1797855808; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8a+g0TwBj8MIgAFrH398MfHkrR0VFbEtCgSiEokul1g=;
        b=tY3VLBPDbV+RIg/Sl8AElVyQVRfcOC5ufPGuVAk3c3ZjrSnHTW2JzH8ORJQeTu2I1P
         vmGjXL+ste1E6h6DPCrzJF3ure/O9Fm/rmFgDP8c4VQ4VlPGrUsBi28XasZHKegLSz1A
         8hxR3DzFxVfpNfyxxIGAYTl68ifsM3nBVukqe5ldiQAyUOv3DY8lIILFEs300xCh4iPh
         3lKOvURJypNSLJdZZYBaxVMKqmSiyARgX5IjAVbTSeiBYwBz5Rnh9tu0vPb9mnGDzA9Q
         0P+bTWQEKJI0QYJ/iUfBWFEvLtrHZqYsCZzB2VusaC/GLTMjD5LPY9IEocLPPdsjCzoN
         H51Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251008; x=1797855808;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8a+g0TwBj8MIgAFrH398MfHkrR0VFbEtCgSiEokul1g=;
        b=cEwDq4ppLFc3Vl6cC+srXxutu8ca920obJP3B44lsf0OHKsL2jhSR8xqizGIioPe5w
         igztYmzYdDodkvXKrH9+D09RyKYfm1q+7YUu1JYZfCd6yailcVPO8ftBjStOEPslSMke
         RNdSCVw7tWoUE37siZqEn3KE2p0yQrIA6zq94KCHl4p7VLv7v7l5KtIv/YB0InJtUg5M
         cK9Zbog40HjleVW0zdkNGN07w2XC+HxqpsddaRjqCbx9ozksM55A4GbPq6y5bmRcBzfH
         uqHM+ctIfpwXKiH21Gon87MD9U7jtfw3GMC0bnLviqYYPWaqLYlt1SAUVUSQPAK3ZCe+
         AG0Q==
X-Forwarded-Encrypted: i=1; AL+hErHO12QxVdOc+lwKus2s0tRs6yTHC0TQPrQvZ/nbPCWgIKRJRlXFlsq43+RK9N9NpPNNCmxcvyUXBU6vFuVXjw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+q9xL3GwOX1IcFGmoZ5HfFcru2gol7Rfu08LjLqNxKtWZ5E01C
	chRSZ7eBHOJcRe8kU9D5SV+5G+GcZPRfbUs4fdLcB3Ft5CK2AZoFPluD
X-Gm-Gg: AZFdTZddq1rRMBR2ofQ8rjzkVaJN0y4g67dcTgNMYiVeU+20xAwGI+xO7xVd3PFXZUP
	39vefuwH7Buo2ECs0hbWDcCjQBn+mpTBVLJDh9csnYbag3iu5Iqcc+oB0+nioxcrv/ZG47nYznp
	0IVBBNGGnWriMMEN8MNINBmoUFO2XXFc7cY2IjMq2aDmHlcJXhpa8AZAwA1ExV5JLRiVmCN0mLE
	mMYi0wYqWVPUkrDo5FFy+dlyMeuvsRivBuAV2kyJkrX7afpYNJrRvoN48kDE3rvjGMAyJvMzlSj
	PPeo/Eb2eMdsCZtoiegSRIH3QidCQBb44g/UlT0n4WwE9SN0FiaozI5NtbLUAwTaLYfa9YzLTXd
	rA43L45Kmrp7+qAOxWnLqSPVFXc9fRBYZ3CQG9iUZU8D2nZCIpE1JI5dD+iD+EGeYcZq5girbIC
	FzEhXV2PzOQwBRdIJEI3QW/rGWt8PtpjnJMRZEqmGn3Et1QAC6JCDhoS1xKFx8UIwip/UFhNh7M
	k/65y0y0uqZ7HpXb4BlRYDdUrjHjhyptlb8M0g0CeDrw+psOCb7NKmI6v7G3pwhn8K6WtWDmZjH
	KTLnNnaKWwv0UGymHvxAFcpIKoggO6GWuht4OI+Q3Udg+GMkQtHUukVhw2PNQmkC1yNIVMj0i0x
	2O01d06Q8mmbnlW0K+QGVnvQEtZB26rtRenFgvg==
X-Received: by 2002:a05:600c:8584:b0:4bc:3a74:5cda with SMTP id 5b1f17b1804b1-4bc3a745ef6mr65655185e9.10.1797251008136;
        Mon, 14 Dec 2026 04:23:28 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469bf6sm228872225e9.3.2026.12.14.04.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:23:27 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev
Subject: [PATCH v3] drm qxl increase qdev->release_count is missing
Date: Mon, 14 Dec 2026 13:23:05 +0100
Message-ID: <20261214122308.128822-1-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the lack of an increment in qxl_alloc_surface_release_reserved()
when the condition (surface_cmd_type == QXL_SURFACE_CMD_DESTROY &&
create_rel) is met, qdev->release_count becomes negative after Log Out
from WM.

atomic_inc has been moved to qxl_release_alloc() so that the increment
occurs in a single location. As a result, an increment also takes place
in qxl_alloc_surface_release_reserved() when the condition
(surface_cmd_type == QXL_SURFACE_CMD_DESTROY && create_rel) is met.

Fixes: 5f6c871fe919 ("drm/qxl: properly free qxl releases")
Signed-off-by: Óscar Megía López <megia.oscar@gmail.com>
---
 drivers/gpu/drm/qxl/qxl_release.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/qxl/qxl_release.c b/drivers/gpu/drm/qxl/qxl_release.c
index 06979d0e8a9f..46ffcd669b04 100644
--- a/drivers/gpu/drm/qxl/qxl_release.c
+++ b/drivers/gpu/drm/qxl/qxl_release.c
@@ -113,6 +113,7 @@ qxl_release_alloc(struct qxl_device *qdev, int type,
 		*ret = NULL;
 		return handle;
 	}
+	atomic_inc(&qdev->release_count);
 	*ret = release;
 	DRM_DEBUG_DRIVER("allocated release %d\n", handle);
 	release->id = handle;
@@ -318,7 +319,6 @@ int qxl_alloc_release_reserved(struct qxl_device *qdev, unsigned long size,
 			*rbo = NULL;
 		return idr_ret;
 	}
-	atomic_inc(&qdev->release_count);
 
 	mutex_lock(&qdev->release_mutex);
 	if (qdev->current_release_bo_offset[cur_idx] + 1 >= releases_per_bo[cur_idx]) {
-- 
2.56.1

