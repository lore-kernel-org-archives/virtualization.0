Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573405;
	b=3XVoy+Yk5aJwFcL2uMc/c/b2w5EHeIqJ6JITh7w6lLeDMdwf/1dA0fGXpSu1K4VLkar9
	 C6xfIgDp2OmlvKMdqYf3F0DpNqNgWlmijPEu98lUKDr5qrnrc2HIVr8WzfQ2OnsMDTcHe
	 8i+dVTthAl29o4TRCEBbP1fMORUkfGlmOJjR9PvmC2A3DnkqbBEEyxwK77PQof5vwxjI3
	 cv6jH95Iz52UJZ9+H+mZiTMFDC2lmKOWpeLU8C9giyQWKaE1J/V30XbZlIXHhpD4cLrHg
	 0Jh/lADBJjepyM6Za+khIa4hwwyfdrDujB3hzU26gNVKhHPfJA41KQxWNJ+3MtdyhPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Oc+UQq5uBf/7HNxX/MAMkojUQEnELRXfWYX5hUZaSZ0=;
	b=0zWoA2pHv6AUQumvRYLzsn5LUJELYj2ldh3+zKGcEBSZpfbgOJq+sXvKV6jw9l9+7gXy
	 BqVJTsz8rfFk2T8JF6ufUhXbJM2R/yHZIic5vQ+0W7J8nX81hTxtq9Dc/aYwnt4jpfaXV
	 dEzxOX5SNiHpz7nEnT2IZqbFWcpi4RmWxS0BNyDuNEL9SYppElPwHDN5QrQFbYi9KKEj2
	 PWJ48yJFgM4qTWiXJ5AT3xFp/TCwjg8us05rNqY2kQOED90VcmIugkWk+cqgjOK3r5TvG
	 4QUiSc8KK6cC6OUJXKHVmHVT1l5MPbufb6DRpZNAK6n5SMB34ma1F89YEpLLzC2LWlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vq5M3VHg;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB98606A686
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 19:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB98606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vq5M3VHg
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d03109f4cso1395665eec.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 11:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573404; x=1799178204; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oc+UQq5uBf/7HNxX/MAMkojUQEnELRXfWYX5hUZaSZ0=;
        b=vq5M3VHgWBvBV7zJ2mLzOFaMbNriQzdckRnBzRRw1QgIkHqWussv/IemFcj4vL1Gch
         QnSNbXt413IbJGury373lL6mZd5430cR1S73IHNopRm6+rRu+WOjy78gMIEWOhtfvMUc
         sQ0dHXo/3Z41cWBFdaiQ2we2cVxo0bhb7jWrr0+060HMYq+LNGwFZEN8yEP9OFUZc1fT
         Rh4xWPT1nnQJhnsJoBFr13EDkGXAcLPpYnmEeAcLQ5FGsN35uH42h69s/Oh1rvxIzLYW
         qk6xt5fUUp56k3DU8Pp1OyylSNCI4fvMAKxX9URUsMHP5BRptnPR6B5z1cz7Nc+sd7n5
         0uKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573404; x=1799178204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oc+UQq5uBf/7HNxX/MAMkojUQEnELRXfWYX5hUZaSZ0=;
        b=eNy4uDG8rVv3bTXQ/aABL9fwDdhzECzfA/F/4FiCDOZQxlhwl0ILJEg81VH8w6goZU
         FxghsiV0tWw87DCpfZ63+B1aTOUKH3v/bu5OcHtUJ6t7mI9/qlMxSmvQxFrY7GuG/fKH
         TweEEMIH9bLRmromCMiCdOri1rR6AHIglxcrPgfwcjNYkY42EnDoxkfunMhmSJLTPah+
         bqrDLatmiWp/sdqZavCCM0X4D1qKv1R4ViyYvaxd+ZgbH7UhWqJ3UFs3c/nKrd3suz1V
         wuRLJKO6vtknp8r1ylX6w6ACj82lRCSYdNWnARqPW1N39+WJ04tPxw2DV1LzvIgFZ6O4
         Riyw==
X-Forwarded-Encrypted: i=1; AL+hErFw3uIOrAeJ3B0YwOb2JXtDz/1Q+Ul87UEwTRpm7OS0VPT2FDbKrDnLM/E7kroKW2B/MU/7G+oGXdyRdfDAdg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHwXjH8vg1erBoyVpXXXWrPFzfkAC5yfky9/QO4+uxrY0LuJMHF
	HjQQPw6MDkN9wBXMMkFp7R37inPuJVc40TTeYpjxXwzN6B6HyKURy0l8
X-Gm-Gg: AZFdTZda/cat+fd8ZtUuZHifvroz/sWUe6o90VCWpheYtkjzvdG5kHB94qXtwVH1ZJq
	s19ENllGAAkVTWNj5eqkc3c/8m86PVxZ6XPV6JPz3HX24+egqixZ2W/vubLSOAxiRSLccDYKjnV
	d8r/ExQidqoFkA5JUvDr/xDd4F1En2fQHCcxo970P73nCEzG2ckQIs/+TACTkF4NsgSnZSvENO/
	b4DoMp9t16GnhVFL3LZ3xphOcdatb1iFqva7BMPXltYLdkYwO3NWSyoHloBrSJdP3PQIdzAcIwH
	pv/ya3Ifoux6jQtta8qLdYw1GE/j206/khU2HuatH6INopESO+syrYqmQm5DtsxmiAQxPNLEMkn
	4WhUH/zzcYMmC9mrEDY9o4/dEBYyA/N/AriBRDix0iBUC7cbogpT8BvOIZOmM5RjT5BsmCMq+GL
	UqxT5yjH8trzz7AYePHSSVRjXy1hn9WIvK8UdNwOceHBfeglIr1805TYb8ZugIAYmhkC25dOQts
	hWkXBE4G2HL13pnqVJrxwbwpwi63FQZAIk77bL/IMcgU27GGN107vjoGgtta1esjGkqXCrP6Qt3
	0+WU4BU66gmz6zEYhZpTMJCGeuk/rFQikniBZhV7OmZzwEghitb0zw/pwZMzRVYfxmW2B60pEJT
	Advt/z2vXnj3l
X-Received: by 2002:a05:7300:d709:b0:386:b089:3520 with SMTP id 5a478bee46e88-38b182e03c7mr32934476eec.19.1798573403751;
        Tue, 29 Dec 2026 11:43:23 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm38169039eec.18.2026.12.29.11.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:43:23 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 3/4] drm/atomic-helper: release the suspended state on shutdown
Date: Wed, 30 Dec 2026 01:12:58 +0530
Message-ID: <20261229194259.3341229-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229194259.3341229-1-wahidzk0091@gmail.com>
References: <20261229194259.3341229-1-wahidzk0091@gmail.com>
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

drm_mode_config_helper_suspend() keeps a duplicate of the modeset state in
dev->mode_config.suspend_state until drm_mode_config_helper_resume() uses
it. The state holds a reference on the drm_device. A driver whose device
fails to resume does not get that far, so unbinding it leaves the
reference in place and the drm_device is never released. virtio-gpu does
this when it cannot set up its virtqueues again.

Drop the state in drm_atomic_helper_shutdown(), which drivers call when
they are unbound.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_atomic_helper.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_atomic_helper.c
index ccfe3840d50..e0bffd56e79 100644
--- a/drivers/gpu/drm/drm_atomic_helper.c
+++ b/drivers/gpu/drm/drm_atomic_helper.c
@@ -3694,6 +3694,15 @@ void drm_atomic_helper_shutdown(struct drm_device *dev)
 			ret);
 
 	DRM_MODESET_LOCK_ALL_END(dev, ctx, ret);
+
+	/*
+	 * A device which is removed without having been resumed still has the
+	 * state saved by suspend, which holds a reference on it.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
 }
 EXPORT_SYMBOL(drm_atomic_helper_shutdown);
 
-- 
2.56.1

