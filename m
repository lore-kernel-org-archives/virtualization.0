Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566684;
	b=TDUKXHa469P2DQIxD/yeOXk3ps+/AHNZNLYmNDYlU82LYF6aR4PuF2PEtbBgzJV2ud/1
	 7oxphE0jrYe4DFK/HCOHCETHTS/fMbmZgcBdEJGQUz/Ja0wqLGgo2dHtnO8fEf4HRS7uA
	 ZjGIiStq64ado7L9xF/RSgiT+L7I6HPrBzBm9Ha5QaNiv5H9X/9GgiBjj7vvuf43Te+VL
	 A1kJK2EVGj3ncamgkMDUpMpfubR/q+hWWOS1DTXvMRAMor6VGXDoeMC2dZtEMX8z14sor
	 tNAQI5F8CcB1jjsJoZuKSvbbVxKN2tcduYjgMIxSQX+OXxaq4X15a8EtJrWR5DjbAfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/h3uRwr7LAna6RsuuKS671sQIJ7c6XRkd6v0hX5tCfk=;
	b=KfRxe+X/xYY7UiMKWXur/Xmtxq+t0O18lgwBS6lunYPhD0Vk1bcLAw94GRjgLsBzfzEA
	 cPdAlI2ZtsFPDR7t3xjauNrzaP20yQsUC8NXebAd85SAQwP5F/66YoNs5riGpVbICRGqh
	 pHdHb3ZOiJsj50qIqG2koq3lSJReXhfQPikMbEK2TJiotk7f40tsWjlFvhs9bwpBDZwVm
	 0SjkdRLEsTT/ne8Mm96r5Li8yW/Db0gcjsjnxIuxOqO8FVhGG3rg5ZT2zNVhE/8OL9VxL
	 QqPB7ZQGatuVQzlaTABuw/EUulB2XwjGzHAy5t5ktAB7kBUnyWI0jVRfiZsw0dh1cSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGDlJY4Y;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B8A606A684
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 17:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B8A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xGDlJY4Y
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so3658450f8f.0
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 09:51:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566682; x=1799171482; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/h3uRwr7LAna6RsuuKS671sQIJ7c6XRkd6v0hX5tCfk=;
        b=xGDlJY4YuiewZZ2wja/5dV/SNHLUskhSHn+wFeEwZtqMF5tncVlxr2hQOtOFyQ+gCG
         cagnDrv08drzGynyPMtQyuFgK4Ok/Z82hV/L0xUykkYKKbpLVIiPg2lqvlNw0AwhBB2I
         m5v2VukAOAjgPfuxG0NDnPeUHCz9ntCBnJ79xUV+pe6FjjG0W8G7H6JsmVNQrw0u18Hr
         Ugmnz3B56908PhDizER/MLKegy8qn3DkxasYBwUp6Orf9jetLMj3x9rGwUnQRNbnMFrW
         kKoRp4axruj2ZaRx8nvpKVNxUdbwOLu+C7gDZdIuCPuFrDKCCLf9c7ywUZ6VcXoat5to
         A3yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566682; x=1799171482;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/h3uRwr7LAna6RsuuKS671sQIJ7c6XRkd6v0hX5tCfk=;
        b=Lau0dpxm670JKi0+48usbP0/ujAyGnQHqtm+H1zgqLlEU0mGRYT/xYAQG+4Jtb45sb
         Sfk3UQeHBACV4ebQppPEkzFesAWpJ61R6Fs2u/ZHP4bngARPnbIVvUYT7zExsUDtaAf7
         mm0dKPHwMfWKDw3nsxkEPk++w89yb6gPH4dS7mM64nLIml/a+UckhPM2kUwMWGFfEgye
         yLtXivJYR9WdykH/PJGCP3/cQ83JhyJqKj7DJAYMLdQ9+/GTnnhjjE9mdCJHctif+ktm
         ZIKVzolDd/iPXE8NSuhSJeV4Ck42mzrrJmv+kHeUYcpqOEJFH5xi2URjkOdokEQT6j77
         Bf2Q==
X-Forwarded-Encrypted: i=1; AL+hErG66rTK7RF0Mt5XKIAUkTJTVJPT4hslTpGZeUvwIlOwyNaHXihqLdX7ykYh1sU1orSOZ0Sg29gtiN3dJFOK6A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFyr6Nzxdo1Zxct2l4dkMLlPyADjJP3JnSNhRBBY58lWjLHJk0B
	60IedGrTnPb7CwJGLVlhxrnbqi3fi+p0y3PFZ3xuXxM4MQ+8flvW4AKFea1OH6eg
X-Gm-Gg: AZFdTZfGu6iq0doZDqRZfTqxjfAeq/zihnK0YuoJyZS/VP9WvKr52C0VGsDfhWig4Hx
	kRl2iDY5iXG+536UQdgDqPDkHf638OLCeOYGtFVgruyz2Kl4WMN/2MJyaUw5uqwblOwHykOCXhe
	Dn22AKVdWSEtLcZ208JIBzdAAXmrna5DkUEL4nrXMykQsU3yGQMBTSN5QglxY0s7dYCjPRLRove
	TQfrdVqUig6ZvwUgRWgy7d+pSL9vDhh789u98MYwox2WW3A7+E2u0xSSeAHxGdA2A27AnCYBS4m
	qlR2gAyluwmTrs3Lu7VWbZiGopstQ8xqttEe02XX0z+h3Be9FipCwrtlIf5esNBOcdmxaNSfZ6L
	pVBiG3wUXtECI15oB7VDg3tf/SwxtrFqKT/oCgH8tcbhnTcpuv3RFRBf7AsAChJljSSfEUlxhAE
	YUOohF45dP86b8tl080daP57WdZ7mmZ80eGEYZmVCu7tuEW5/AA0t9idu8kxm7W+zaNeXjixo71
	Mq6ic7kWnv9Hf4/mdMI2uyAIdBSsyMEzFYW9bx5Qt8VSvKnTSkTwPspMGSsx4t0HYXtP8GUtKza
	jB13RBOO/UNcQ2RSGJjm0CITK7QpHTEhXtl/Ro3geql2CvaO
X-Received: by 2002:a05:6000:2510:b0:4f1:6d65:c3c6 with SMTP id ffacd0b85a97d-4f16d65c7fdmr11885369f8f.50.1798566682176;
        Tue, 29 Dec 2026 09:51:22 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm13267393f8f.22.2026.12.29.09.51.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:51:21 -0800 (PST)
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
Subject: [PATCH net v2 1/2] virtio_net: do not count XDP queues without VIRTIO_NET_F_MQ
Date: Tue, 29 Dec 2026 20:47:53 +0300
Message-ID: <20261229175058.577998-2-omermetekaya0@gmail.com>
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

A device can offer VIRTIO_NET_F_RSS and several queue pairs without
VIRTIO_NET_F_MQ. virtnet_set_queues() then returns 0 without changing
curr_queue_pairs, but virtnet_xdp_set() still sets xdp_queue_pairs.

is_xdp_raw_buffer_queue() then takes regular send queues for XDP queues.
They are not cleaned from the RX NAPI and stall: attaching XDP and sending
regular traffic triggers the netdev watchdog on queue 0. The next patch
selects the XDP send queue by xdp_queue_pairs and would then also skip the
tx lock or index sq[] out of bounds.

Share the regular queues if the number of queues cannot be changed.

Pointed out by Jiaming Fan and Sashiko in review. Reproduced in QEMU with
mq=off,rss=on, 8 queue pairs and 2 CPUs under XDP_TX, XDP_REDIRECT and
regular TX load: the watchdog fires without this patch and stays quiet
with it.

Fixes: c7114b1249fa ("drivers/net/virtio_net: Added basic RSS support.")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
New in v2.

 drivers/net/virtio_net.c |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c3159..8c805c1f3f 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -6110,7 +6110,7 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 	unsigned int max_sz = PAGE_SIZE - room - ETH_HLEN;
 	struct virtnet_info *vi = netdev_priv(dev);
 	struct bpf_prog *old_prog;
-	u16 xdp_qp = 0, curr_qp;
+	u16 xdp_qp = 0, curr_qp, max_qp;
 	int i, err;
 
 	if (!virtio_has_feature(vi->vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS)
@@ -6140,10 +6140,14 @@ static int virtnet_xdp_set(struct net_device *dev, struct bpf_prog *prog,
 	if (prog)
 		xdp_qp = nr_cpu_ids;
 
+	/* virtnet_set_queues() cannot add queues without VIRTIO_NET_F_MQ */
+	max_qp = virtio_has_feature(vi->vdev, VIRTIO_NET_F_MQ) ?
+		 vi->max_queue_pairs : curr_qp;
+
 	/* XDP requires extra queues for XDP_TX */
-	if (curr_qp + xdp_qp > vi->max_queue_pairs) {
+	if (curr_qp + xdp_qp > max_qp) {
 		netdev_warn_once(dev, "XDP request %i queues but max is %i. XDP_TX and XDP_REDIRECT will operate in a slower locked tx mode.\n",
-				 curr_qp + xdp_qp, vi->max_queue_pairs);
+				 curr_qp + xdp_qp, max_qp);
 		xdp_qp = 0;
 	}
 
-- 
2.43.0
