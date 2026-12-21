Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868317;
	b=lVnBqYiwVVc1XYHcbW05FMtZKfx5FeQMA5FaaDhsRrl/FZIwsAg6f1p4c400AOWgkr9x
	 h7nhstqvZinIUbyk7NIRz74gNg2P8FR23kB0aVsoxn7pfc7TZcads9LKcIYoqc8i198kt
	 IUUJXzDrQNdF10hjyEJh6nVD55wJ2CO0Qumd5oXlRbbeAefnjnZrdZ5+NLCVKOpXVkMy8
	 dzk0dIF3VkZb9yS5bfTzUmjUXA6nkCYNUVpScUJv+9fletRXqSmmgOwYMnfZj7gyD4zuO
	 wB1Mxr6TL7RldC+9GcLnkrFzg53E9v7jWk8Qz4WXuxb1VLYyGFX7hlEhRKWZqf+M/zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hTpgfV9NSbOdxglUF/rYwHk0N2Yy0854L7yCJOQ6DUc=;
	b=wl79h+3rCE9yESEUNShD1KwTIO7NqRs4PdKpgT5wVKTJA0DH0gqD4NlhAjVGPqw4PgAA
	 YGc3B4rcVb0tDYCjtK5tr6PaHX5odHYtyxLdAcF5AUXSzq5xkbsaEH7kjC2nOkrwtCUQd
	 HjpP/H/vo5gGiRQb8G57R6pG5xMg9wSSze0LvthC9axUF6AZoMBAVwaWna782X3+Cuwhd
	 2Rd1CkqXNbKxMCxpOm5mfKeG5Al6rGDK3aUjVKDsVEpkpGOzTUgpL+s96BRcMSenGepeP
	 pR0JbkZAGlw5JkiLilwD3Po9uSUPI2oBaDsKTdzO35ZaUu1cttCYfm1n78YaGRErVCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFfNj9CD;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77FA4606A687
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 15:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77FA4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFfNj9CD
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86672d0af34so290391a34.3
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 07:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868316; x=1798473116; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hTpgfV9NSbOdxglUF/rYwHk0N2Yy0854L7yCJOQ6DUc=;
        b=qFfNj9CDhC6J1sJEG+Jrrx1SnddY92SML3wmrQAKhoGoMZbqfVQygm7Y/IqrmZM2Ds
         cfY/kOYiptIU2y+CgBrJrRyuUh7A5hTWGs36ihccJnpzcehimmKKXO47VT4YiCIQOsDo
         WY5a1aVWBRf+t0SZv5ilJuuqyhK5+Irao4ro0TfKtn12yyYfaWA30ujyU+xoFBAKOFrJ
         34PlJn5jmW66SFM4xhlFvkyT+6kbUIo0YCpGRBR0mBJrO+EJP8Sz/FYAzKbyfRvXjOJw
         /vAXtj+NWf3OJaaVRc1nyLk9fDVmL/nMegw+pFIatl2YTP0VcZcICnKbjDM974mA5kuq
         2zwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868316; x=1798473116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hTpgfV9NSbOdxglUF/rYwHk0N2Yy0854L7yCJOQ6DUc=;
        b=1jKFbaSptwafMTeT7ePVPW8eEUjRzxmX5hqYMl2lyNZ3a3t9CGJhkF1SjZEyKYuQ45
         UFcHHvCmFa9DsaoLk91L9Y29AZwnZaq7Rwd1irSwAubGzvx0JswMCVNHL/A8GubEkLlN
         4idlRPb76GXmlQI0bdGK+yZX3xuqcJtp4ClkoqkRYmr8dWCnK15TYlx1co427Zsht29T
         LZfuI1F/fptsFrH15DoueW9EYi8gLtSE0K9hZYvhtKkhJmpRAVWNScmnPf6QoPsk4hNY
         T/ZhqmSRVuOgdaNBBMKA4qXcSKJfYmvrnr7T9bkdf/4c9vC/XOGVaLHvUh3jZrQTfsVc
         eaRg==
X-Forwarded-Encrypted: i=1; AL+hErGhgEtzNjdJZPC78SCM6aaOTsYQR97OpCsSDjAHsyC3XeudoRB+8f1F+gKmTi5s/wxW8oP7Uoi8gcyCTBoMfw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEs2cxJ2L6Smn933BMtm5SmisjUKiCUIupZSEU/LcCC0MBVBnPk
	4gaL+QXfgLlBdcyxZ9Obyp+kt/1ooVD6vVK3hs3CEIBRkPlAyGb65thm
X-Gm-Gg: AZFdTZflF/1uyvA8BqsTs+XZPGoPC6Ca6yC/8A9e+teN7PWyHWJgxwwmSbpuER/kuzw
	lWiFD+YkvUeDUCM1jXvw81vVtNmlWWxUCJI6tDg3smEFgjhl3G2OY0OAZi58u4ID08/UNjrVTij
	+mHHwnQvVCI4l+bHnhwqPIpxasVbtDx+//AIgnUXaxjRQ3BFSZSnXiLGh7KTUYaHNTbQNKIMhWL
	NteWtNkxTmeAjg+DIqIhKjNllj4uWldaF8Y4zxh4K0OlyBhIC/kbpvKoBlPldNeNvk/OItELNsy
	BBcrhAvLaBJk2zWL+YJAyESJFzAS9w+yIvB1SbrvJDRu3DT0LLkSCN+kdJtvmNQdJO/if/TWbOZ
	yZWGCXlxxiJEOTdD44Cgmq6T25uhkuk+j1azNuy1wTDr4AOi6vz1znUrM9cQ4ZFqe+SYyTB3/y2
	hh4HBVe32Rfs93ZZCRywz4VvD3CkTOcLn74amza/3RsJRLyz1V3abtfco/+yl5n7GU3sFliead0
	QqKI33kGka1b50pOVBS0GvbiGn2fMJAZQ1H9NPaTB90ZP3LPLxONHa/jjWn/5atFUNZZSkOAZoq
	Mc1eBW8MWOCZN65uZ2hPAn6q8MKQ0cVRuKkNg+QTmvUh6AivAPLfMvFQyxOvyyCIoj201Ssomvs
	6oX+NERPZJSckqzPomUi340hSlqE0xi60HpNXw+0RkS71hAxl0RODiKerQjo0zpkTItU/1iT02I
	xPCYyP5kEfFRV0KwZ28xP5E75bYfGK3LbcbA==
X-Received: by 2002:a05:6830:3495:b0:821:94d2:83cd with SMTP id 46e09a7af769-8664e5a31cemr6318705a34.9.1797868316398;
        Mon, 21 Dec 2026 07:51:56 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866537172e9sm7129126a34.2.2026.12.21.07.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:51:56 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Gonglei <arei.gonglei@huawei.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	wangyangxin <wangyangxin1@huawei.com>,
	virtualization@lists.linux.dev,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/2] crypto: virtio - Disable the data queue done work on freeze
Date: Mon, 21 Dec 2026 15:48:43 +0000
Message-ID: <20261221155142.705582-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155142.705582-4-oss.patchbox@gmail.com>
References: <20261221155142.705582-4-oss.patchbox@gmail.com>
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

virtcrypto_freeze() resets the device and frees the data queues, but
never stops their done_work. A data queue interrupt that comes in
before the reset can leave the work queued, and it then runs on the
freed queues.

Disable the done works before the reset, as remove() does. restore()
allocates the data queues again, so their works start out enabled.

Fixes: fed93fb62e05 ("crypto: virtio - Handle dataq logic with tasklet")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter. Before this patch, hibernation
with pm_test=devices gives, 3 of 3 times:

  BUG: KASAN: slab-use-after-free in virtcrypto_done_work+0x1ba/0x1c0
  Read of size 8 at addr ffff8880050e4a80 by task swapper/1/0
  Freed by task 170:
   kfree+0x129/0x3c0
   virtcrypto_freeze+0x226/0x370
   virtio_device_freeze+0x12f/0x1a0
   virtio_pci_freeze+0x30/0x70
   pci_pm_freeze+0x116/0x300

With it, the callback no longer queues the work, 6 of 6 runs are clean,
and the device is bound again after the thaw.

 drivers/crypto/virtio/virtio_crypto_core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/crypto/virtio/virtio_crypto_core.c b/drivers/crypto/virtio/virtio_crypto_core.c
index 65a941eef956..915b2b44ba55 100644
--- a/drivers/crypto/virtio/virtio_crypto_core.c
+++ b/drivers/crypto/virtio/virtio_crypto_core.c
@@ -520,8 +520,11 @@ static void virtcrypto_config_changed(struct virtio_device *vdev)
 static int virtcrypto_freeze(struct virtio_device *vdev)
 {
 	struct virtio_crypto *vcrypto = vdev->priv;
+	int i;
 
 	flush_work(&vcrypto->config_work);
+	for (i = 0; i < vcrypto->max_data_queues; i++)
+		disable_work_sync(&vcrypto->data_vq[i].done_work);
 	virtio_reset_device(vdev);
 	virtcrypto_free_unused_reqs(vcrypto);
 	if (virtcrypto_dev_started(vcrypto))
-- 
2.56.1

