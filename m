Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881173;
	b=0X5KVKsBDhe2YMqESeW8232OQ9UMe03QaVqTmMefnPu2GEyKZ2VL6vf+TpS/REv2YPiM
	 F75VXyU5+vUaEhdQfO7oLiqooQ2YeN891cB1xfvVG2NJnAFetDULfjXkBIDJtt26xLsHV
	 Ri4KCwwMocUy+19NSfo7O9aoDhSyCl5KYrdJJL/clZuY2WnC8AIpQIF+IoGq1luNMQWwi
	 harO1ezXc0ZQ99hb1qHg7M5zzLbEWSwEvz9Ie+vm/T6pSfJv48v8glQwuMCfZaJ5PW7fM
	 2LvcY47YQxzPM7DSRopUwSgWHXji44taH/Va9E7l7x1zSotBQe/Tm0Re8fDx9PhOWWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=reU/xt2gNgDJ4A6TvO7NSdWfLMswQ90NAsyozUYvt70=;
	b=bsBmPPjv6zyKtBrry9Y87tm5jQ+sQ7FWfKLSMhr0pmf0V1Ai9g4dQJPtgn80kyCienXY
	 f9emNDsXy5GT9NCJg6YVRIEYpfdL8ToaQwvQeITcsXRPP5DoHONIZpvvmVgkaUiVWtVZ3
	 bsyM93fcXKbwM1vcHV5VQNgoaQCU5Zxsu/V1PCOyClAM4o2g/hl6eshRtV6Xxz+613c9O
	 rR0KJ+SJU8wVnnlVkp+i3+Z5CsbolkxoncJ+56ItSYjt1X9ZhcjQz8Z0efKJKiA7oaPgl
	 DaFlsjjUBlMe0MqhqezuB400xyUFjQTkHJl1AMlFSieDjEsIBgel9b3G5d+ED45QUXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkqYYgHB;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F5B606A333
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 19:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1F5B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YkqYYgHB
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-49d05d51553so619225e9.2
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 11:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881171; x=1798485971; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=reU/xt2gNgDJ4A6TvO7NSdWfLMswQ90NAsyozUYvt70=;
        b=YkqYYgHBAAkIgVyoOvh/ImVEIM7yEgslZUGGQhX+Dn5GXNKyxNTtB7fWTxJoqwTASM
         fEG6GsjTPhsThtp8nKoNYocHvWDY6ZfUvTPsE8tIardnJ4x+RoA+U+arGkH5SpJHSEXz
         3VXVHURHCf8QKVCvuW5MFvGG1NdmJuv+TxOTSsNzuFavSL9dx9eBaL/mOIfF6dF225ow
         PoZUEaK5NVlzEBX6gA3OyjO1qtRfROaVKC2OeRQ5ZqvQ+CCuG6Ta6Phon842EJ2Bjjcn
         8SVPpfUfED+O5YYN4i0ik+oxbz1nXDII+1RlnlxyJnOtW7IM3PF+KcH7Ausu5+IanFIH
         XPZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881171; x=1798485971;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reU/xt2gNgDJ4A6TvO7NSdWfLMswQ90NAsyozUYvt70=;
        b=xYeuKcGJOqG5saXP7RkUEZiG0b/t0lvFWQjr6lWluON4TH/hplPPR3YHioO5C6CSbN
         G4ru+hlS3s/clVT8HHujVqzoOmeZw3Ob6R9/6pKeEzrDcwuW1RV6eQ462AWrVtLSnwlw
         hY2KXzQ/BiciJvIPK0vpTT88x3TCzZQIEr+afj9HEdSBrWtCQgqQaHFsSSoywWU0KxPN
         e6/bL1hLU99kLld8BNhqKlI4KjjLiintrSlwMxLcbhOQQ8oj19n+wg4uhgwz8ssNPJ42
         UVkXGNxQlpTcgjThe1liBUhtgcgRo58moGywij/pNWBYJVBGAkyOOcjZE57wRXqKygdW
         aUWg==
X-Forwarded-Encrypted: i=1; AL+hErGLo3KYq8e7Exgu4MGLGKQI8Thh7ounI+Uzxr73xh86kgXzCSaMKbxG+xW20rNjjFMuzPrPzmYSSSKSWqAAJA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE9hAWo5C1YPyankEjh6nISvAShX/FBAlFArHENnPX54EcVVvFo
	gClT7nJTT0Vmj+nx6hfdPR4FZ7STg25A1Hu/Al1BpbsweMG801kQON9pE2/7WMkA
X-Gm-Gg: AZFdTZelWqHkGFL8H5jOp1DWHNrnW8cYh1eFvHJmuuB6H+OODTUl+Q7Cz4atbdu/h6B
	+F4pb8o3qHKucIPuzTr0ROYcxmsUz4Yfp8OuOFSi8hURA1xapD0+5uAZCcMzH6IfvR0W/1BI2WP
	CoG4KR2lys9XBLZYDcPKQfeQYvG95j3LVSKMsAEjZuFTEMhVG6x6a58TSf0tYmw971APJpY6l9v
	7GFElUmnkEZXH9eg/0yCLZlYFh1D1BKBTGZylyZibn3fi72bP3hnvyXA9QWVxiJn+f8vj7RpXF1
	g/KOg9mCBbJU/0r3q3OB6xym9AqrwXYscArFV8h2A6ZxFwNcFqtehGgr1U/fhzDYx0m4q7Y4com
	+et96xzG068Z2Aa22h9Tp6mkbuhZpsrzSB9/Bz+QUt7EoqdzZiS/EVLxGqFC0LqXA61alpvd1tm
	5qAoqVk3WHbPdXaFftOBCBh88LOIK1AiEdZP9DIT2XqGwURBv9JIz1FywMFTreUuWVPMgzA5Dr1
	mlhFArKlmtjpCeRY95Z5fPaoA4OcUTdMRaZgn7U2uFFOUu/aaNng5dGby5gsAc3IisURZcYgxAj
	GM3C0LlCE/wN3RTvmduVQRIHhd5cxTk0TJQEJdOFxCE/dZAduzOuFsxhAghQrRFCA3lNKGZrqdC
	hK3GBQfQn6zB79yec9RkyUPGYHk36hhbDaSWNDQ==
X-Received: by 2002:a05:600c:8b66:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdb2533710mr134277985e9.7.1797881171117;
        Mon, 21 Dec 2026 11:26:11 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm16381354f8f.28.2026.12.21.11.26.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:26:09 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/1] drm/qxl: fix lost release ring notification in garbage collection
Date: Mon, 21 Dec 2026 20:25:46 +0100
Message-ID: <20261221192552.2467945-2-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221192552.2467945-1-megia.oscar@gmail.com>
References: <20261221192552.2467945-1-megia.oscar@gmail.com>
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

Fixes: 3628e0383dd3 ("Reapply "drm/qxl: simplify qxl_fence_wait"")
Cc: stable@vger.kernel.org # v6.9.0+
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

