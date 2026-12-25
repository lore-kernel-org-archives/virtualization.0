Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185352;
	b=VsGq37syanSqQO5kACDmlSn4gDRN0Is4IvHRmroEd9bU/PGjmS3lH2/luTvfwpkeveQm
	 jj3QLmUTJXKyZDz5qpRGGWq473+6LIZZpPe7cScw+xTfV7AnjGHPJUBAsk5XWaWbEUgAk
	 2lR78buFdzfo3QzQkuAIU1rQEvvRLRfDU6GeWpliR84d4LveNnSq/LRIRQoAiTbhnPxgl
	 s/9lBbPoz+l6raSaKQiB+Dhyzirm3CtF+uQWVEZ6yp5s9y4JQ5u74xYhJPL85/qIdxkHd
	 3IN7U3K4Dx2X+SpwhpPPHAsMzauGp+KUS2GChiB3TiuPIUQEgBcsYHgfu15obYxBhIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7rW7E5wRVVaxE0yKLWIDz7FjzQIqnmyLCepvpQ+5gd0=;
	b=OX/XNfXpTriULAHxndQ9J0nF0SoyqnQC8SMKILJfD2nV+ORmUa4nWDXYQ6UVKNEWWveD
	 EWxhhijy6fzZnfZeqeECwygoFpgrxrDUOfR7FxhSOVj4UXZ1Wh/Yis3ATMgAezME46B+Q
	 nSpD+f+Fz3jAjV9yvyivEoxYE0CWnI56Vl0Z6YSq2gwKlHSjf1IhdXl3HDlb4QOkiBR4t
	 W52gvoh1/vZWaFx31+BmrKcubDL+GjMX1i4YXGGMTz1k7ZqjjlSz/Gv5MUU5FETOBxTT2
	 qZhFOe30L0GTXMT5tyFDuCZidBL1haFZvfK0yF8GAX2rPCTSANBDjWwtTfyv1xK3OoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=W5JBe+yn;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EAC606A31F
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 07:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=W5JBe+yn
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-51ac98da823so2807262fac.0
        for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 23:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798185350; x=1798790150; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7rW7E5wRVVaxE0yKLWIDz7FjzQIqnmyLCepvpQ+5gd0=;
        b=W5JBe+ynBac2ZUoBnC/Ep2ThRbR+S1Pt571mlZLENBy1z1tVtDeeoejr1SYm2pZoFx
         qWtNjQhD/OaDaneu3BUcTVBjdnxHMduiwjl+dk1irmlTE2k6+OvXFyR6SLnN74J6ALLf
         TyFP75XuMpA4KC3u1JQ8ffH8p5/zIxlYKu4Os=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185350; x=1798790150;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7rW7E5wRVVaxE0yKLWIDz7FjzQIqnmyLCepvpQ+5gd0=;
        b=upZKTSZJvkLscZTcwL4IbD9zsRe51CoXc00AQtIOXyQFJa3y6MRligbiTLDL7HsQjZ
         Ip+Pq3RUdIxX33Z3WZgacR8XFUqtWEVP3s8Wab5TcqQZ/0PH/N+SoFFm0+xNIlK8AXlt
         n6xbA1RivYsPCx962a8/DkCuOTgzGqzl7bRMVeeqlXC+v3wdfjVIPprXW3IIJNLcIggH
         wVIjL/vpDl5Vr+6tQXyqYBiQzb0s1TvIren+n0Ks3x5VJ+3Ls+2xwuUspTNt0o2xiFBJ
         rkaVM7LATY/MKM4D7UIrNNeB68pZGwZ+8Sql7vPjlAT92JQQY7yf61qhiTtx67p2akum
         kD3A==
X-Forwarded-Encrypted: i=1; AL+hErHF0HDDY2OpWe/wgh+IbwgRaPF5ZKdhEayqWfUEj93sTqs1RGgosibWe1d7hdueigW8d4nyDDNCz0J92U1TAw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHRwqAKLUKgihSknfBZn13u2wloG09JD3q4Leih/8S2KZbMRxmg
	TNTVH8jgF4KiWxx+ua5VUi6X8FNMxd3tk2rrQbFszKuIces05FHFBE1iTDOJYCwXkQ==
X-Gm-Gg: AZFdTZf8yRbl8oAa/fznNDCXOr5MnkMu88uXNteHGyTkiEBOTzUfEzPTg99wt4et+JQ
	UaCkrmuSdrEsZSIpiyb4kN+AuJJxndhh98sJMFbZG3yiM5pamMKMIl79UBx4Uj9boGNwnKFWMzM
	ZXpVBbuJbEQL5NLeoG0ZVlTQkfseBK7ntEgxa/8C67ciMqII7QiJJVFZQ5PTQaYH3jA8hUuOzMN
	zMdWSz04DXoIx/urYkr4CRB/NieKOok8P5p4Ko2mHSQBiwUVkDXu8RIiEZHMTh5N6HXKKTYAmeD
	PF+X/iqbBR5BPV+NNSs/GW3yFSkrTqdRn9SVGI+i5n1FzvOGNY74nuwlw56jG+59nywFlPewGlY
	grRzng9SrOT/u16MXf9JzOikA1ZVs9JxdAnoJOZ+hd05L0XUHl9FJ9CHmzTMJq5ahxc0ZcaA8xR
	XStLAIuHlTxtQUc5iK2k536K7nsHq3PS0dd7YwD1STx3ZUDE/H+zwHNAGgqj9aizxBD2WBLsEO0
	8ZmlYp9I9sYv9mR7aKPcrCOtCKLUAwL4iuEDXhRbrhFCQR7SejoDLrhI1tkz32Tqsbf2hVtrcYe
	Y4WkeJTqQhN2zDRi4lc4TwtYDwrNsilVPE9jp0w8pzCQ1q4wkqtNd3M9UmK+36G4GMEiWvJ4V2v
	Af6we3BPOeiCH+2Y=
X-Received: by 2002:a05:6871:42cf:b0:4a7:232c:2b67 with SMTP id 586e51a60fabf-519818dbbf8mr8440092fac.22.1798185349977;
        Thu, 24 Dec 2026 23:55:49 -0800 (PST)
Received: from localhost (139.118.171.34.bc.googleusercontent.com. [34.171.118.139])
        by smtp.gmail.com with UTF8SMTPSA id 586e51a60fabf-5142ce364c3sm14045816fac.14.2026.12.24.23.55.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 23:55:49 -0800 (PST)
From: Junichi Uekawa <uekawa@chromium.org>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Michael Tokarev <mjt@tls.msk.ru>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junichi Uekawa <uekawa@chromium.org>
Subject: [PATCH v2] uapi: virtio_ids: fix comment description for VIRTIO_ID_9P
Date: Fri, 25 Dec 2026 16:55:30 +0900
Message-ID: <20261225075530.3333996-1-uekawa@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

virtio-9p is a file sharing protocol (Plan 9 filesystem transport), not a
console protocol. The "console" comments for VIRTIO_ID_9P and
VIRTIO_TRANS_ID_9P appear to be copy-and-paste artifacts from
VIRTIO_ID_CONSOLE and have caused confusion in downstream databases
such as pci.ids.

Update both comments to describe virtio 9p as a file sharing protocol.

Fixes: 3ca4f5ca7305 ("virtio: add virtio IDs file")
Fixes: d61914ea6ada ("virtio: update virtio id table, add transitional ids")
Signed-off-by: Junichi Uekawa <uekawa@chromium.org>
---

Notes:
    Changes since v1 (https://lore.kernel.org/r/20250527041123.840063-1-dancer@debian.org):
    - Use "virtio 9p file sharing protocol" wording suggested by Michael Tokarev
    - Also update VIRTIO_TRANS_ID_9P and add its Fixes tag
    - Add uapi: virtio_ids: subject prefix and resend with authenticated sender

 include/uapi/linux/virtio_ids.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
index f9056af0c622..5f44c4013ec5 100644
--- a/include/uapi/linux/virtio_ids.h
+++ b/include/uapi/linux/virtio_ids.h
@@ -37,7 +37,7 @@
 #define VIRTIO_ID_IOMEM			6 /* virtio ioMemory */
 #define VIRTIO_ID_RPMSG			7 /* virtio remote processor messaging */
 #define VIRTIO_ID_SCSI			8 /* virtio scsi */
-#define VIRTIO_ID_9P			9 /* 9p virtio console */
+#define VIRTIO_ID_9P			9 /* virtio 9p file sharing protocol */
 #define VIRTIO_ID_MAC80211_WLAN		10 /* virtio WLAN MAC */
 #define VIRTIO_ID_RPROC_SERIAL		11 /* virtio remoteproc serial link */
 #define VIRTIO_ID_CAIF			12 /* Virtio caif */
@@ -81,6 +81,6 @@
 #define VIRTIO_TRANS_ID_CONSOLE		0x1003 /* transitional virtio console */
 #define VIRTIO_TRANS_ID_SCSI		0x1004 /* transitional virtio SCSI */
 #define VIRTIO_TRANS_ID_RNG		0x1005 /* transitional virtio rng */
-#define VIRTIO_TRANS_ID_9P		0x1009 /* transitional virtio 9p console */
+#define VIRTIO_TRANS_ID_9P		0x1009 /* transitional virtio 9p file sharing protocol */
 
 #endif /* _LINUX_VIRTIO_IDS_H */

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.98.0.rc2.307.g244b56dba8-goog

