Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868316;
	b=elsFz49rTLB98rPq1VIStEMGLnnbOI3L50Ec+obou+jrrng8ACxL0Gop3KrgCtB9PPPY
	 RDIrE62I/fYMGSwazw0q1Mgo9s3snPD7EzCiX6fi9LzWYzwsQu9n/pqFDjfK6Re7XXECc
	 SoMobRCaD+WKAchRRjhwiq0ulZNYsst+pyhtHm/JYLpetEcNxgzQijwG6yvBYShSDzdut
	 To+7lFUk7cg1PvZTfrtQT0fsaDBYAa5+G61XUnTu3it6FVYqQSMX4bfH748UJpnBSCs74
	 08rw4IGB0VmlhglowSsRLHlBCJMOUhcfNmsiuZ64iyKfTSA18fenLVUjK81hSnyBkhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PcOnmUvX8QxJvAuqiap9TAMo3Momo09sFpWaBdjQ9Pw=;
	b=4bsYyMIaIJh2doR4KKZ6+FYp7pINsj4Y8qx+/5KrtBElmWdzLJuWEBavEjceTG4xYdar
	 vJaAOJNy0fu1B3Wwf8C8wciGcatYjgAbeEG+fUJhWz+1Dahz88a/riTiCiG15Bx48jQML
	 3PUKs/riAeF6tNi4FFGm1OhXkGaihyTdjD9W7JWeJjkbeFDye/ZvJY6wjAr024rLRF5QI
	 vnQddGUXnRyzP4sOYmlU0lBzgKCZNMpogd0pJgcGOV4ceRUcJH1I5IfOeo/N8fg/GwnVS
	 IElW5aplll/BaZPyXHUzDtbDXmxWIB57fz9uk7S7+YxrwlgwTubPU//iXCEZdLJ+w0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xK7hNw6E;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA85606A687
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 15:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA85606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xK7hNw6E
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71e0105c82aso2256611eaf.0
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 07:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868315; x=1798473115; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PcOnmUvX8QxJvAuqiap9TAMo3Momo09sFpWaBdjQ9Pw=;
        b=xK7hNw6EBAOkI0Zpp3kPdIAZL1uuio2GNfvR4oftbdsXl+/6SjxzmyfHHqEGOdTfWq
         0PRcbuVVBXfNDOPS9DKNFr1KoXWbX6bJPo+uo/xuc2In8OBB06NLlC+aKtdvXOZpyk74
         vM8j1JUSCvAOMou39wkXXxHrxWwDJirHQV8kQrj7r5wJUQyDqJJCXtOZUIraZbr4MGr/
         a9FMAkZSSt0Rten5cwAxN+6v+47Ov06IkEKHRRpXY0TXBuzDXVwqYF2wcP2Y0hgW35Cd
         6MQYLyoriRJfQumeMkPmCpjDbALGaNHU+3iRNH7F+/h74mOCXjq+YSdlXVXB9c1+fUah
         wMDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868315; x=1798473115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PcOnmUvX8QxJvAuqiap9TAMo3Momo09sFpWaBdjQ9Pw=;
        b=G1lXtUTdbgiy93ptqky9rJlvDZDlWFdRF2tlw/5UH151lt2A8xTM+TAelBR1RkADTe
         3fgoQQKf3C4/LodMeB5Jt3NHDVecsqC0cFzg6M+k7xmMq7EfxgSbuT5Y28nGbXFKxv3K
         MyVcFhXRRgbEeWQ6gcvNHSRES3Jp0MPj6iAbpGo3CYY1cPk4suc/4XS1sVGGdD/8mvgA
         P/YJQzMyXw5TSQSZ7vIufXUdZGIeLjCQ9tknibvPwj4INIQZE4AubtOyMkjUsuoHMxrs
         X/YPYKn46ArWaeVm7rx7UqYut6NMcUNmyE0sqcAZeT94zK8z3yUcXJHfr+uirxybvjvV
         H6cQ==
X-Forwarded-Encrypted: i=1; AL+hErECyZ05CQ8sQTlGKKNzmhtI3gX5+Uc4CzqXA/y5LPV5BL3nZ/o2s1Urdl+KAjfQD+UhVi0bkTIbo3IdY2zKxQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGvP8mu1F3udvDYl9DJOCdD0g8Vr/MECX5rQPi4OS3dA6I8iu6k
	5ygI8rqYYowvdWvA60ftK9t3T386XTL/fzlV7eyKPpUVBV0HMntZmbEU
X-Gm-Gg: AZFdTZe5ntbfyLGTvLyF2d1o5nU9Nv2V6ViyF2bafd7cDG+dACBSJb4qSbnlCAq1Idd
	vqkDAMHtUUHVZlMsWbItyDlV167LpTWkequQIk8/1aZQcZiO2zGCM2D+ty0qD0UFv4WF8hTfS/C
	llOlJu9i7OhSZkJMRtjZ5dnArx/HIVOvTQ651UeV6Vhl6WNYAVFhhl9Ioiie4aajxWYGFnR39Ft
	NRNruBI6WOTTlLfjSSBOk2jpSeLnvlqtU85Sqc3eJaDb0/tciHOreEsZ0g8kHAThe8w7xk+gMcK
	OayjgF3vbeiLInwN+F1AGiFLFCoMjaoEWckghaTGczo3z5+yzNWWa7JtTLwKhXy6x1/Gk2xopu2
	8andxXxIKRoNKlwl1RJqJ+ioWEqUoHQHOyVF7WwLSFAvDMcF/UGjnBxbg1Xq9Ifh1MW+0R1uxXO
	BH08nVUKaHYSsIXBpXLZMKXr/7R8xu8dWhtQ9dl+sYd+Av3ru06yMZ7yDcVfsNOL1VciYEDeiJs
	ZcLrqLejC/SXre0ooHPCbVn3odZLuutvR8Cgi7sKJcrlreEnTDpYNnPRgg3aUmJDHypz8eGpAd1
	410C/nc35hZBvJL076JvgpAfPS/izJ7UfodV+cCUbydh4OORqnncxPSgBMNH/qoUVlf+aoqGzK/
	XgmkLEVQLauyA7giI5uWsKCBzpndzbV3dw2ku3BomSQ8I2A8heQ/3R2HZgUaGD8IQnMn6vzdbG9
	dFGCJoKUhaInbM
X-Received: by 2002:a05:6820:209:b0:72f:5928:e2f5 with SMTP id 006d021491bc7-72f59291bffmr5168410eaf.11.1797868315019;
        Mon, 21 Dec 2026 07:51:55 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866537172e9sm7129126a34.2.2026.12.21.07.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:51:54 -0800 (PST)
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
Subject: [PATCH 1/2] crypto: virtio - Disable the data queue done work on remove
Date: Mon, 21 Dec 2026 15:48:42 +0000
Message-ID: <20261221155142.705582-5-oss.patchbox@gmail.com>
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

virtcrypto_remove() cancels each data queue's done_work before it resets
the device. A data queue interrupt that comes in between queues the work
again, and the work then runs on the queues that virtcrypto_del_vqs() has
freed.

Use disable_work_sync() so that the callback cannot queue it again.

Fixes: 67cc511e8d43 ("crypto: virtio - Wait for tasklet to complete on device remove")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter. Before this patch, unbinding
the driver gives, 3 of 3 times:

  BUG: KASAN: slab-use-after-free in virtcrypto_done_work+0x1ba/0x1c0
  Read of size 8 at addr ffff888004b44000 by task swapper/1/0
  Freed by task 168:
   kfree+0x129/0x3c0
   virtcrypto_remove+0x2e2/0x470
   virtio_dev_remove+0xb1/0x1e0
   device_release_driver_internal+0x32d/0x520
   unbind_store+0xdb/0xf0

With it, the callback no longer queues the work, 6 of 6 runs are clean,
and binding the device again works.

 drivers/crypto/virtio/virtio_crypto_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/virtio/virtio_crypto_core.c b/drivers/crypto/virtio/virtio_crypto_core.c
index ee83bf6568f0..65a941eef956 100644
--- a/drivers/crypto/virtio/virtio_crypto_core.c
+++ b/drivers/crypto/virtio/virtio_crypto_core.c
@@ -500,7 +500,7 @@ static void virtcrypto_remove(struct virtio_device *vdev)
 	if (virtcrypto_dev_started(vcrypto))
 		virtcrypto_dev_stop(vcrypto);
 	for (i = 0; i < vcrypto->max_data_queues; i++)
-		cancel_work_sync(&vcrypto->data_vq[i].done_work);
+		disable_work_sync(&vcrypto->data_vq[i].done_work);
 	virtio_reset_device(vdev);
 	virtcrypto_free_unused_reqs(vcrypto);
 	virtcrypto_clear_crypto_engines(vcrypto);
-- 
2.56.1

