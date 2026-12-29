Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566690;
	b=UVHp7n5Zue2h/pan3+QG20rGTO7P8AG7fd/g3B0k0V8+zW7iYE562+UbLuLtlQ88jVDi
	 FFFqcXaHkSzlmcK+IKbYked32cjk2r/B9KNw6uqA+lSWwzMCq2dsdTZaPRAZVa+2SxzDk
	 CRZskuJZGrOYUp2TKrm3/NYsHJGzq+PXpUv+2LP49GEQk5gldg9DxPnY3Ga7Jkxaegoux
	 3hjfCTWWRQ96oLx4uEJhQDk1yWxr48dxr1P2ot0C34BlXQ3OLvC1ZuWHZ7nJRU4abxUb3
	 1hGcqgEq4VsNQI6gLoLx4yBzFRLEqPcPZz+3ZblndHDJkJZ3AxyMJ/wMEAwAOtkGxMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=g88JeKb9xmNo+2o9g95DoCUpgNQG/hCL+LGfUv2P+yM=;
	b=AtBxg4y+YgzE8rtNHfiL0OhZa38vUJRgSRXLik3XgzLPAebp8hCSryt0G+f/OFduzcuS
	 SB4wzv6z7HFN2ppqW78cgF1ZL15freN+1/ZsvyT2o3t7i66GIy0KjjDKvUeD04arwlZpG
	 WMHJsnuIC5XGGr5EQ6JJj+E36eHQ7qtvId+34CiKqAKdjPJGFzudBkKoGQdcKUDyxC7L7
	 AgoqgyMgil5qFOoUjsXEIOWT55HTfbZoBdruhmTyh71KJ78/AjXPay7sUUQfk9NeepzuU
	 oa0ecdgyFXEpz8G1Gjvxl2xshIgH4RJ0qiDVvaY5CydBNujHBBMwb2yZsN/ubjMaN0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tA889LYx;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA1F4606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 17:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA1F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tA889LYx
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so2958257f8f.3
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 09:51:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566688; x=1799171488; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g88JeKb9xmNo+2o9g95DoCUpgNQG/hCL+LGfUv2P+yM=;
        b=tA889LYxO76jFSUGrIZrLJADXuaXoGMqdkVqnDeDmBgDu8x7sVtKU+GH3vksZcRv1z
         36VG+jt+1MOx4d87REG6VUMZ57GwSPw/j7gtZcPnQws2g+C8Pv9WbPuZAEcTb6Y2s9kO
         SU0gSXwie4ZHaH0cHpSRGI2L7YbWgFX38Pv9ksa/fUvKnUckGaT551Ub7vNfpWaO3RK2
         xwILVFq06MU357bfjiDbJcSlWELmmV10HlnxtfTvzzSmje3fiY22StA6TRE91Jj9vOfG
         +4Iw3zgbJn7OCbXWqEN0yXly5S5TmuldqCss8GT5N9tyT1lYTsIGhSz8kTcX77nKQzlL
         aN4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566688; x=1799171488;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g88JeKb9xmNo+2o9g95DoCUpgNQG/hCL+LGfUv2P+yM=;
        b=L5eW34n40GyZ6cL6gUBaIkAtGM3t9+G96i+rlr7Ms2g65rycWrMKjbJIeGBVRTiq0x
         xfMuIU+OMXfQFMoYo0Q/DlgEaVHppOkPkjuu35IUiE9H/OeGT386Na3SZ5WCjCE5h8Yl
         80uHkaDkPAw0LxM4tR495bMEzledpSX298KvjJ2UGqmbfQjRKZtIJkXD+98t80AV5ngy
         NVjaQEsjtNtph5qhwpdFmWOS9z743tjKka3uTWEp9v3XlAsR4NkE5tdONOiy4iTivK67
         hDDI8tuErSvgNDUxF0x6/Rcpd+NJb7fs0M43y7AEB9Xf91KC1VNbVTtEIzVZ++Q0E4Ls
         Uq1g==
X-Forwarded-Encrypted: i=1; AL+hErFiT9UNJKobjBufEZzd+vLNp49DEA2C3K2gV6sWFMRFRZg7aongOwEN11sfbHtRxkvguewL2s/55xqt1N6qIA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGkqZQr4iznDIyQ5JA5/lNiQ4ssjINITLqXfVqV1z7qubODVsdE
	UwHhyM5HCnV6o2FV0v7hAk7m2qHPEG6Ts9dy0B9d2ijfsmiqL+JKX4qu
X-Gm-Gg: AZFdTZcI/x5o8myURMEdrQSY4EHOm3UR1z47Zwh0EWPbBtNSn+kg+CpMdv47XGLayaQ
	i3fxA4BnEDtHhmp1FPQ48I4nT6E1r8kdBcV6I0XxuU7J943PeToGWJQBaQ9kbO80wLEE9NtSOuh
	749CwNG9UdiYeR618zo5cyBcDNyvF/lW0dNUFe6l/HjAywNvj2fJjE1NH4q6ZUmPmAVHnNN9CL/
	aC9qs65hqdObHfr9vxb+fiSBuEdRh9j5vu09PkjwKE84/hgpAmKxqyctHJs25Qhqs5XXUBzXlNR
	jEx4W8j88BGHroKO9qkpJMwEAybDWs3j51q5vjeqJ1EJ7HKyV31C4+rLSnEBd5lzdK3dNQSsLtl
	tuhnQmSalQ9V0/g9V+qnPX5U9OEGORU+eKIE0e0NdZ5xx2SuBstZVKRQhwZnRuBUw7A8L3n4nDQ
	mkIWXObqpa5uwH+4oj2IaEnz7s3Nn2Ey0EeYFGdLyU5D0RPBDOUj64wst5aw/NXiq65YJ5e+OJn
	X9Ymg6tAx9IfpQgkvawOhw/KJeKFuL16tXvNJZLoyF1allWq2gm0qdaCX+hcCUiV2nn5ENAF4mS
	FFy7vK5w9RbeSxq5N8MJOSGSAPNgObjCyy+4G0LWaq1HaCPO
X-Received: by 2002:a05:6000:4387:b0:4f1:6ddc:e1dd with SMTP id ffacd0b85a97d-4f16ddce514mr9095213f8f.11.1798566688065;
        Tue, 29 Dec 2026 09:51:28 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm13267393f8f.22.2026.12.29.09.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:51:27 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v2 2/2] virtio_net: fix out-of-bounds send queue index for XDP
Date: Tue, 29 Dec 2026 20:47:54 +0300
Message-ID: <20261229175058.577998-3-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229175058.577998-1-omermetekaya0@gmail.com>
References: <20261229175058.577998-1-omermetekaya0@gmail.com>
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

When there are not enough queues for XDP, xdp_queue_pairs is 0 and XDP
has to share the regular send queues. virtnet_xdp_get_sq() instead
checks curr_queue_pairs > nr_cpu_ids, which can also be true in that
case. It then picks sq[curr_queue_pairs + cpu], past the end of the
array, and does so without the tx lock.

Test xdp_queue_pairs, which says whether dedicated queues exist.

Found by Sashiko. Reproduced in QEMU with 8 queue
pairs, 2 CPUs and XDP_TX: KASAN reports slab-out-of-bounds in
__free_old_xmit() without this patch. With it, XDP_TX works and KASAN is
quiet.

Fixes: 97c2c69e1926 ("virtio-net: support XDP when not more queues")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
No code change in v2.
v1: https://lore.kernel.org/netdev/20261228145343.299794-1-omermetekaya0@gmail.com/

 drivers/net/virtio_net.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 2b58b7e4f059..ac87a87574ef 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1589,7 +1589,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	return 0;
 }
 
-/* when vi->curr_queue_pairs > nr_cpu_ids, the txq/sq is only used for xdp tx on
+/* when vi->xdp_queue_pairs is not zero, the txq/sq is only used for xdp tx on
  * the current cpu, so it does not need to be locked.
  *
  * Here we use marco instead of inline functions because we have to deal with
@@ -1603,7 +1603,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	typeof(vi) v = (vi);                                            \
 	unsigned int qp;                                                \
 									\
-	if (v->curr_queue_pairs > nr_cpu_ids) {                         \
+	if (v->xdp_queue_pairs) {                                       \
 		qp = v->curr_queue_pairs - v->xdp_queue_pairs;          \
 		qp += cpu;                                              \
 		txq = netdev_get_tx_queue(v->dev, qp);                  \
@@ -1621,7 +1621,7 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 	typeof(vi) v = (vi);                                            \
 									\
 	txq = netdev_get_tx_queue(v->dev, (q) - v->sq);                 \
-	if (v->curr_queue_pairs > nr_cpu_ids)                           \
+	if (v->xdp_queue_pairs)                                         \
 		__netif_tx_release(txq);                                \
 	else                                                            \
 		__netif_tx_unlock(txq);                                 \
-- 
2.43.0

