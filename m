Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005405;
	b=o1mD/qywTDj1YOHypn7xP7vO5n4wsEPZBfcCdPC7U+GStPIaHhnD67Xi9l8R2rxlGFmU
	 twaw8kaGDFCqvtRduxAMwkJnOZRu4CPksOzWr54IeZBWaYoHGReGWENHSYnTO/uljDwtl
	 dmIJFz+nS2RSyDbPgZJb6C/bszj30h8NVnvKI1galT/r01oICgZ5lv5LcIWILb8XH2m6A
	 Wje4j9DwMZWXwVMDwnCLKIjhptfL8eQ3X+OSz13AhZ7R5dAEXPl6gdsZc+DRyjqnzGdwc
	 cf0WTMQGdZlgmYcbvYjRKjbHblyQkmAfqkE2R++XmH2hIPLiedAgBGgryrW49CJ6t1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bh2QthhyyN0xfU0neEosovCGjKY5tQKqQktKl+x6ahQ=;
	b=3on71IdSOLpGcaYGwYw+Tins7JfKA/qHcfZEk7xJ+CZlzGPrChvHBxnsZ6pyJlE5ZWuL
	 48jLO5THhQQ5Jlj/fu85PF7N++yh0be7YCyueUbfIYeBPw+ylIPTbJSE5/NM2am13QDMT
	 lAvi5cRRrNlV40w6NR9NyNTIrHIXqFbDb9u6o5UOQsig46RH8MR+Rxuv3KqzfZ1wXjglP
	 pxCxihSgYym2G9tlHD/k5R1Inwc+TDwDoqrq4FpMosdgGaP42+RB+pkqA2yLSMS4I199q
	 kA3jZVIifxDZhApAJ6CVxAr3oNnB6Sg17EZATZQG+Kl8d+xgofGY8uDJqplt/xEEXqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obYMMILY;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02CA606A333
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 05:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C02CA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=obYMMILY
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so12282115e9.3
        for <virtualization@lists.linux.dev>; Tue, 22 Dec 2026 21:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005403; x=1798610203; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bh2QthhyyN0xfU0neEosovCGjKY5tQKqQktKl+x6ahQ=;
        b=obYMMILYdA4isnkQm8jSVnOf1A7uztGK749m68AKlq1Fi8fKS7R0OP+2GSJWBNYOWM
         MZJlAyUX4vkrGur2t5U4ePeVx9i4WfyVwNOBgj8P1EJIJbbkgbK25HzFbcpw/CucWbdk
         BG/ZlqMjIi8OBB/XDra+WMzWlASvlT0OL/I8Km9NcTQd9arSwZvKHwed809+vmI/wNJT
         56Nnjdc0ZcMOYAsqG4nMBTkSjAwNd+x0o45st0EuTNExCzYEOp+c353v/rxQFvjru1+s
         JBLnCuYTRz27ggzmuatWYAIt6zw85I8tvaZ6KK3SjkwCmUqqmPvPjmFkWNuJ4r7qG4gL
         Keow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005403; x=1798610203;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bh2QthhyyN0xfU0neEosovCGjKY5tQKqQktKl+x6ahQ=;
        b=r8AkLotay/38FIslbEZ72VVzfNcgE3d2vts7pkZFMunOCTbev6fJbPEZsrWq0J0j2z
         vK2euBesyNLAEunk4ANf65NWOHO2bQbkKbeQfqBu0AlLaM5nHFrTGW/adC4zMhNyyapP
         X+I1MxXSPwahnosCWc5KjFaO+j3BakAplRz/V0sL8FR0WEbmxw47lPsd+2uubqx5Lvrc
         ePDQHS2kqohPb9Lbjbqc3wyL4k2IbWcQnbFzB2S+lfPT5iJb8Qf7SbQJg0g6jMKos9Gu
         O+w8X5GVE9Z6dY6F8IuZIsTwnSvpF8lXGZGB4gfTUi6LvcwUfrgEwi5a3Ki0sYS/ZbIJ
         o15A==
X-Forwarded-Encrypted: i=1; AL+hErHFGvFzMe8AwJw2lRRf32huna7VzjNUH9mX58Ub9/+GqyxYw7djPNT3dgQZDk9D4Oe9wmIBdp40RPUHw1a+9A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFPS47+loRkuWk9fPTJCqnxs8XepbCju9ip8FxbHA7o+0VqpjXx
	IlOGv9/vsnDy3UQfRoydlCV5tYkB3ytOrsayR+B4/RAZNxVTnIpMMI49
X-Gm-Gg: AZFdTZcy5u7oBlPdhvCvmCUTgxaYOMmFfzx5IlntQYPmaLJuD0KyhMSfKF+FFdrk33I
	dnwIrBQkCq//ggTCEVcd9xxcK4kl9gXe5rkZ2ALCEx5wFARElXRWrikuOMUGQRyznxR0MJGUudu
	bg/X4t8mzE9S46tscqwDPyc8rKiPckUH6cGM23WHURTcNRKag256WON/uqoYmiJR4fOIGM3DwcB
	FwJIK4V74cLjPQY1EOS7g5OJj9wVWI6rz4jrhA4n8YLxMnrZK6ExJaMyfd5PPLKXt+zXGoUu/Fp
	9TpR2WOCd8Km1wBlV/ZpTE4T/J7Pqha9gc7jwu+MYaqdZa2QhFFz7YGRj92jgJcekKngT8J7b+s
	qZjK7OTM+z4GM2IBikUmw4Trgvj0vkJuChXv9qS63iwz/L1oGysFlm2e8sq9bgDLLqEbm5K5Qoq
	wK+IDdllasvTaoT2L+CWoWKuFGu9bgXT3C1ZpRS58YwNhFbTzIEiMEzuyQIRrlZwXifV5j96oAL
	JeID06XnTkz5VgSWwRqfDx1PyYhF5e/zoIwxNMynpLVB51izRhZCDOOeTaixliT7BpF+gQvnvWM
	c8sY8wIWeE4sfcbnkAbd/Ew3jKSAyV/yKRDUdf0aZSfe5pf7h9EdV3DH3p2UUZ/cF7wweIP+FC0
	SYPkeg00QjPPIHk909V+oAmgF2MzCxfOohnDR5A==
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a349 with SMTP id 5b1f17b1804b1-4bdcf895608mr73710825e9.7.1798005403110;
        Tue, 22 Dec 2026 21:56:43 -0800 (PST)
Received: from torre-GIGABYTE-B550-AORUS-ELITE-V2 (212.pool95-21-2.static.orange.es. [95.21.2.212])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm161535605e9.4.2026.12.22.21.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:56:42 -0800 (PST)
From: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>
To: Dave Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>
Cc: =?UTF-8?q?=C3=93scar=20Meg=C3=ADa=20L=C3=B3pez?= <megia.oscar@gmail.com>,
	virtualization@lists.linux.dev,
	spice-devel@lists.freedesktop.org,
	linux-kernel-mentees@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v3] drm/qxl: fix lost release ring notification in garbage collection
Date: Wed, 23 Dec 2026 06:55:54 +0100
Message-ID: <20261223055621.431448-2-megia.oscar@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223055621.431448-1-megia.oscar@gmail.com>
References: <20261223055621.431448-1-megia.oscar@gmail.com>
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

After assigning notify_on_prod, a memory barrier must be inserted
(the order is critical), followed by a re-check to ensure that
prod has not changed; this guarantees that notify_on_prod holds
the correct value.

Fixes: f64122c1f6ad ("drm: add new QXL driver. (v1.4)")
Cc: stable@vger.kernel.org
Signed-off-by: Óscar Megía López <megia.oscar@gmail.com>
---
v1: Check if prod updated on qxl_garbage_collect().

v2: Updated Fixes and Cc.

 drivers/gpu/drm/qxl/qxl_cmd.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/qxl/qxl_cmd.c b/drivers/gpu/drm/qxl/qxl_cmd.c
index 0be2c4334b74..514dbfc06505 100644
--- a/drivers/gpu/drm/qxl/qxl_cmd.c
+++ b/drivers/gpu/drm/qxl/qxl_cmd.c
@@ -160,10 +160,20 @@ static bool qxl_ring_pop(struct qxl_ring *ring,
 	spin_lock_irqsave(&ring->lock, flags);
 	if (header->cons == header->prod) {
 		header->notify_on_prod = header->cons + 1;
+
+		/*
+		 * Order the store of notify_on_prod before the re-read of prod
+		 * below, or a release pushed in between is lost for good.
+		 */
+		mb();
+		if (header->cons != header->prod)
+			goto clear;
+
 		spin_unlock_irqrestore(&ring->lock, flags);
 		return false;
 	}
 
+clear:
 	idx = header->cons & (ring->n_elements - 1);
 	ring_elt = ring->ring->elements + idx * ring->element_size;
 
-- 
2.56.1

