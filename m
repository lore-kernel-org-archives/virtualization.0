Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885660;
	b=KqxG8n9QyhdYrqXovLoIVvv3xuEx++OsMNR8zhB/WnuSXF23RzZv/UKY7zHMVO4MofSt
	 LbhmATamdjHcSSl+WuRwsTGSJbqM10xG+f4LPnaQtRp+2mCpdA6vF4xUwWFt/jBCwtH7s
	 jwZJe0CHr8DokoBfUR57kvflKBkUWmDNUrQLqtmfCLLw7+re2W1C8jNMK0rm/WzqaSrTP
	 E2J7jxTCV+mjjSkfwKYqsHdyb/20ZIE9SVBVc0OM2m/3UhvnGdxfKhLTsFNmH9NybLvfL
	 v4w3aN4oYI+lgWT1g7KrQzhEOdK7ZlLqXCG6c7jv/DmrnNGlQDSNncZCiBYaSTIlz2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Y17iU/Zb8MHtK0MJkV141TSLU7qEcYZlDje2lN8Moak=;
	b=Oj+WP3O1GaS55GEkJozpn7S7hb7eTcIVO4rakSO3Vz+I3ZMgkYVICfu9/okveGjpY+1g
	 aGRaaEOGx5u0rkoCi5mBl7u0rcS8rttSEPgaG7/ljj7wBQZR7hQTf4EAAAROJrP2i+8uT
	 tfEjSjPI5+ARd2e2/SDPy1eToCCVoAQyUKBMxRCDE1J3EOa5GfYKa+XRXT8nZVpiS3BqD
	 Kz4j3sl9ktFrnl7BWDfyILZ39oEy5euq+dA9bCUxfEMmxSTowxWhJ0r+W3NaApQSsOR1S
	 Yj9BafplNDncPmwOz2xGFB0I1qGoIP6x3GUz2tz4W9Sz73qmz840HeEK5VSVlYb//Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iibQzSy/";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C61606A31A
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 20:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iibQzSy/
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso1402945e9.3
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 12:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797885658; x=1798490458; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y17iU/Zb8MHtK0MJkV141TSLU7qEcYZlDje2lN8Moak=;
        b=iibQzSy/Gfp9oX2bDp/QCMqKpfr5090U/9G6zc3dJQwiNXYf+2d/BFEJ0vfktygBV5
         HtCfJBuD/OOy4xRqnucLQwIvev2BY5+Ho4b895bafRrLOHuLqi1T+yHNZ9ZG5BCanzbV
         BMzoVaWORoZwCspRgHeYCDFfGaassH72Vds7e0ZKgUpeNWO27vVCynTLQ7lPWggRXL4U
         jit/ha2jo5san+s3+R8Nr1zzIrJXWO7PQJGMf3twMlfSqkVJkjoWOckCEoIo5KAkbriY
         ujTJhFIkMpA7rT344/L041mlbIO8o+HIUaAxSEgZy6JV3f60+LlboJ9WXnpooXvu8Q3s
         0//w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885658; x=1798490458;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y17iU/Zb8MHtK0MJkV141TSLU7qEcYZlDje2lN8Moak=;
        b=GZdnl1cek4mjhylNGNGMW1fuaJhCi2atyv6cdesPOpSEbQuwmQAxzYNgOH95tECTt/
         bVcKKcVXZEGewlFWsL1y5D7OCz4OqbgOtIMgo1XyFtzJyJUpROTfEXzB1nHIN1gcC8+z
         VCy3Yj200aX1CO2Mm08NMK4Ze23ru3PPpERAdx9dgEHQK1TUbzyQoyuCSFhfIYaLrJcd
         P6hnaSYppoo2N1bCVEf3i0FFDmYhTS7ifbGyaO1KhGg5uoqhPP8Kz2/GDv+C7hIvpFvg
         VrdZSCAQ8mDmNXIUaYXAXOLxfa3pwGSGbC24EavKeETqVSiZjngt6IuzcO0HeuBpt1ya
         TTPg==
X-Forwarded-Encrypted: i=1; AL+hErFKVQJXhX48m4LaWgL6Cu6e5+t0JvQL6/vKiijNRB9jKim9gGQSneU/jjirI+QwyVI04kez+Uu39wbriG/IKQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEmJR6QCnM2UFWu5EQc/MkKD91y+HaeX5/rxTU+ya5tqnELrvN0
	M5EyfHIncbg3laA+djdUT16e6ecFSEMKTfAhVsfg+b/qEd1z2syz+GMK
X-Gm-Gg: AZFdTZeoUT9qi25sAWburqGmM+NmAgqXSWomethgvUiQC8dyEhSyhGKq3YDAiSWANx/
	H8a6QKohgiKVz+ndchTVQUJOJqvzJ9ebe2AbjA75NGiYBLfvvTbuCtKlWMPHI5+qEaZ4SjaB/1Y
	c/3r1/nCzxo0Xif1Ofjcp96MG1c/qkTdO6VwcYT0Rx47pG3gk6zHsayuddeCpfxalD3RWB/yMOm
	ZB9DI1v1vshDZbVOIetLEqDdqkMiqGnZB5AJbkBmQNNOdrWJJINprVfu0jf4eArUInegzmD1nT/
	WS3iFySaLp93flYLeIxOnUjIR/Ddf5XmsJuzFofeb4qiZFsx1kaj+to+2Oqz+l7obJ6+eMCrWmI
	a2q4+bt1ej5w1h9RIwH0dPu5NAFU/Z0jzl5yGTL87mhFzunxK7sM2cAnCPLOFoP9bkr/CNyKh7T
	FtmvKYBm6cD5I3p+zrvM013BKvK8VAqjZ2O2anQnQ+72ADtvrbJ24EHQg9rzNmjRop2PiGPvStJ
	Qio4rb2Q9mNmP4yYvHtlox6z9CEPtSDrd02r2TldwSZK2CiJc3V06OiBZraxxCelBDv+freGeyJ
	0SeC3QxYtCCoxY+QAkLfgSaJYQyUfTjoUetzKe9oQbMC1TVaVrIV3JzK5iZx4TZ0o2HO8GACN+m
	NtYpcXjqU9xJ3swUR50ZZ6tZPF043Ah+eqMwZ0A==
X-Received: by 2002:a05:600c:c171:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdb258b2a6mr119522445e9.26.1797885658048;
        Mon, 21 Dec 2026 12:40:58 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm184512185e9.0.2026.12.21.12.40.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:40:56 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2 1/1] drm/qxl: fix lost release ring notification in garbage collection
Date: Mon, 21 Dec 2026 21:40:39 +0100
Message-ID: <20261221204041.2476024-2-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221204041.2476024-1-megia.oscar@gmail.com>
References: <20261221204041.2476024-1-megia.oscar@gmail.com>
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

After further investigation, I have discovered the root cause of the
stall, which manifests as the following error:

    [TTM] Buffer eviction failed

I observed that upon exiting qxl_garbage_collect()
—just before the error occurs— the state is as follows:

[   45.461983] qxl_garbage_collect gc end prod=3685 cons=3685
               notify_on_prod=3686
[   45.483887] qxl_garbage_collect gc end prod=3688 cons=3688
               notify_on_prod=3689
[   45.519273] qxl_garbage_collect gc end prod=3692 cons=3691
               notify_on_prod=3692
[   61.996800] [TTM] Buffer eviction failed

This indicates that the host has pushed new data after notify_on_prod
was assigned. However, this new data will not trigger
a notification, thereby breaking the notification chain.

If this occurs, the process must be repeated.

Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
Cc: stable@vger.kernel.org
Signed-off-by: Óscar Megía López <megia.oscar@gmail.com>
---
 drivers/gpu/drm/qxl/qxl_cmd.c | 64 ++++++++++++++++++++---------------
 1 file changed, 37 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/qxl/qxl_cmd.c b/drivers/gpu/drm/qxl/qxl_cmd.c
index 0be2c4334b74..75d04d204257 100644
--- a/drivers/gpu/drm/qxl/qxl_cmd.c
+++ b/drivers/gpu/drm/qxl/qxl_cmd.c
@@ -217,35 +217,45 @@ int qxl_garbage_collect(struct qxl_device *qdev)
 	int i = 0;
 	union qxl_release_info *info;
 
-	while (qxl_ring_pop(qdev->release_ring, &id)) {
-		DRM_DEBUG_DRIVER("popped %lld\n", id);
-		while (id) {
-			release = qxl_release_from_id_locked(qdev, id);
-			if (release == NULL)
-				break;
-
-			info = qxl_release_map(qdev, release);
-			next_id = info->next;
-			qxl_release_unmap(qdev, release, info);
-
-			DRM_DEBUG_DRIVER("popped %lld, next %lld\n", id,
-					 next_id);
-
-			switch (release->type) {
-			case QXL_RELEASE_DRAWABLE:
-			case QXL_RELEASE_SURFACE_CMD:
-			case QXL_RELEASE_CURSOR_CMD:
-				break;
-			default:
-				DRM_ERROR("unexpected release type\n");
-				break;
+	do {
+		while (qxl_ring_pop(qdev->release_ring, &id)) {
+			DRM_DEBUG_DRIVER("popped %lld\n", id);
+			while (id) {
+				release = qxl_release_from_id_locked(qdev, id);
+				if (release == NULL)
+					break;
+
+				info = qxl_release_map(qdev, release);
+				next_id = info->next;
+				qxl_release_unmap(qdev, release, info);
+
+				DRM_DEBUG_DRIVER("popped %lld, next %lld\n", id,
+								 next_id);
+
+				switch (release->type) {
+				case QXL_RELEASE_DRAWABLE:
+				case QXL_RELEASE_SURFACE_CMD:
+				case QXL_RELEASE_CURSOR_CMD:
+					break;
+				default:
+					DRM_ERROR("unexpected release type\n");
+					break;
+				}
+				id = next_id;
+
+				qxl_release_free(qdev, release);
+				++i;
 			}
-			id = next_id;
-
-			qxl_release_free(qdev, release);
-			++i;
 		}
-	}
+
+		/*
+		 * Order prior stores (such as ring consumption/state updates) before
+		 * re-checking release_ring_hdr prod/cons in the loop condition,
+		 * pairing with the host's ring producer writes.
+		 */
+		mb();
+	} while (READ_ONCE(qdev->ram_header->release_ring_hdr.prod) !=
+			 READ_ONCE(qdev->ram_header->release_ring_hdr.cons));
 
 	wake_up_all(&qdev->release_event);
 	DRM_DEBUG_DRIVER("%d\n", i);
-- 
2.56.1

