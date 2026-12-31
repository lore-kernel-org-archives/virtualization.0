Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713921;
	b=w5RIsf47OXcF6n+kxgghJGyfVTX2SVc30pWKOxAv9psqmTiry+D8Hp2CLgWSInB+6UBF
	 ldSOtLXlBlKZ8ynf/IDg7ETm8jqmsR3fXIXP5twYpkI1DimZMEgMohCvL8+Z09IekKRYm
	 WPnLCxMFrxKzgMrnY2neCq9irwqhtOhYGrChA+YYPiWLQyUnB2prJuFqKhC6ZT0PQiazV
	 P5eCLmVD7cAhLH0rcjdSNBj3VYKIDJfKIbpjpRFF2tWTHRVgf06o03/X/7waFhYb2agcb
	 oOLNbhedYH6+3WIT9rOvXYHnXi0G+X8gaCCZ8mXFJ2l4X0WbceL13cb0M3K4idlrgfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FJSp5VZXQrXqLmq/r5WP45+0gYr6IotWylddWWXecRY=;
	b=2dEoTAuyRRAhtcjb2NluH990hJd48eunRG8hreXSc6WgRV8F4JlOWCxxqHZ9dW9D2G/H
	 0tz4jfYOj1XVhJeAuNDyTFtkKbJdmvGHakbkLmgpABO7qReaRzfV7iqblHKKqh9sGJGg5
	 I8uOOYKyTsbFnWY5VKTkGn+oC1mxzmCdsiCBeZCByt0cYyDjEkVP/6HqMFNHQXVld9rD1
	 5EvW6Xk5PPcJAdC65ACZ8Y37UAxBw15aA50IqyXihJrR6nXMBYj0O8jojumvnkv8TajWy
	 3XfPGVySIlj7K8+u+AHfxrGD5MTe0gDCiL8dy4IrhRRyGGDb8pMwdMgV5y46xPoySnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bdnzg4KK;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E826A606A31F
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 10:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E826A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bdnzg4KK
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so6316302f8f.3
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 02:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713919; x=1799318719; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJSp5VZXQrXqLmq/r5WP45+0gYr6IotWylddWWXecRY=;
        b=Bdnzg4KKymumsC+dNAhxqKjqVZx90Sy6WjRIlB+IQMYE2wJw3v8M5k/T+Bjv5JOUrw
         SA8RRg9GYPFPxZ8SW875hrYmrZqY45d2IYYb58K6QLQcIM2pEL/Jo1hzd5Q1/WieiIm1
         I0j32fbg6NRXXEp5J5jXCA5VmO5IDweLSPgXse5Y7RQE9jTNdJNYzjVoZFRTJDK9+uBR
         s/9A5eSFapy1CtcAYsw510/7+TEamQA8ahT5wo6LZhJpB8XoHcXq5yqW/OFbcFom6zHZ
         sIaCvXEahfCafuBbTrvWmbGb16rC0J7nXneHsOT1EVp+Ua76ia+9g+WzQU24pVIV9Qvq
         Qm7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713919; x=1799318719;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FJSp5VZXQrXqLmq/r5WP45+0gYr6IotWylddWWXecRY=;
        b=M6dHpkcx1qAUISV/5g++bemXSnZ/HQqCW8+/EMogifZOTkucC69oshYtvFNZu41GQY
         3LuhqdijCpMXfH8UvkaeSe8W8XbefLjfj47cCRXWOHmS2/AtL5DNCcXdCZkyPLs+qXbN
         V4ndlVoEOZ/dCI+e7c7ADegk1iJkmr8rGXWrUW2WzgVlltq85/9YmEo11YSGQ2b57Nbl
         THcgLNNo9tG55vebXAXPsLBvRsL9xK2mCoOC2oiuACefo+hHDkpI6lhgA4iyA8bCTOZR
         DYYQl8XGYU9CN6pBfoVo16LHfWe1/Wi1yQChScWSWaVAXKbNNuWi0EAx7ZUVW4abyqxq
         qm9w==
X-Forwarded-Encrypted: i=1; AL+hErFHAN7VWECc/XqhxXZFLUaV9XGZPx/wOTLtqwdb5Sbubo0Yvmt1okVrCxwUpDNr57FRf4A10noJbfGa/TlQwQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEEM1alCjfjJoYmtTr9tLwApRKX56Nc1aRukMSEtVL7p7HQ6XRI
	OtkdhuiVjjHYPdjKaijdwci+p1fBY3CfAO6DucbYRqh+2e1hwXnE2Msl
X-Gm-Gg: AZFdTZfl2cVXeGCfWQYhnWzimARNC1/8sV6BtCOO7cTr8qTBMkF0iq82qw0RlX/lXQ9
	X4yjFSACw2OOkHO8yBOfAaFBe4sk5qIf549g5dzksHt6WlmygUe3cHtCPMVf7/gSuUNzDpJs8NF
	e+iHcjdr1N9OdlCPj+IRaEvAevLxN8kZiaN4YUh2pkw0KtuWsMMwjYTuyTnW5zyei7ZHrK8Tem/
	KnphaE6PZ7nE7rzk/bC+XrHnME5OMhzPtqODHejatt8gWMojAuwU+r6n9nLExVsCp0WukF7LE56
	Eg77I2PbL5yNAIqIl5FWzH6VOzKI23jnW4S4570ydAoy5+kIuQgLdXCeWuQzD39A9tgUrbUFiUW
	XSGamIffNN+RM5mvte8XazgcmEAkbFgsmjXM4L7UWa1/3uE/jXi2WHNDvLzppZY7VfNkkiDJvV8
	YbFm6Wj/p9vFYIo553aAo4V5GOGJZhZwL+IitNAxiTIp4sHD7SoRIBYQw8YG+359h2/+v0yo4Xa
	i24nn/HCpG8f7nYx9vNUggT4s80k8fZSSYafpaI5cAA7DI7txJYg3O9hbSHggshttM0YV7LTF4y
	gr4Wr4VPmRfSCc0XDfLwx6rJWICNvcIjCU6mfHRmzuhcpN9g
X-Received: by 2002:a05:6000:26ca:b0:4ef:f30f:28df with SMTP id ffacd0b85a97d-4f00def293dmr48561607f8f.56.1798713919068;
        Thu, 31 Dec 2026 02:45:19 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm62187706f8f.47.2026.12.31.02.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:45:18 -0800 (PST)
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
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [PATCH net] virtio_net: fix use-after-free between XDP xmit and tx ring reset
Date: Thu, 31 Dec 2026 12:40:41 +0300
Message-ID: <20261231104504.299749-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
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

A tx ring resize or an AF_XDP bind frees and reallocates the vring.
sq->reset only keeps virtnet_poll_cleantx() away from it, so
virtnet_xdp_xmit() and the XDP_TX kick in virtnet_poll() can still use
the old vring.

Check sq->reset in both places. Dedicated XDP queues do not take the tx
lock, so also wait for a grace period before resetting one of them.

Found by Sashiko. Reproduced in QEMU by running
"ethtool -G" in a loop under XDP_REDIRECT load: KASAN reports
use-after-free in vring_read_split_used_idx() without this patch. With
it, 250 resize iterations complete without a report.

With dedicated XDP queues (8 queue pairs, 2 CPUs), KASAN also reports
use-after-free from virtnet_xdp_xmit() without this patch. With it, three
120 second runs with more than 370 resizes each complete without a report.
The AF_XDP bind path was not tested.

Fixes: ebcce4926365 ("virtio_net: support tx queue resize")
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
How to test: KASAN, loop "ethtool -G" under XDP_REDIRECT load, also with dedicated XDP queues.

 drivers/net/virtio_net.c | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index ac87a87574ef..65516e5d4052 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -1627,6 +1627,12 @@ static int __virtnet_xdp_xmit_one(struct virtnet_info *vi,
 		__netif_tx_unlock(txq);                                 \
 }
 
+static bool virtnet_sq_in_reset(struct send_queue *sq)
+{
+	/* Pairs with smp_store_release() in virtnet_tx_resume() */
+	return smp_load_acquire(&sq->reset);
+}
+
 static int virtnet_xdp_xmit(struct net_device *dev,
 			    int n, struct xdp_frame **frames, u32 flags)
 {
@@ -1654,6 +1660,11 @@ static int virtnet_xdp_xmit(struct net_device *dev,
 		goto out;
 	}
 
+	if (unlikely(virtnet_sq_in_reset(sq))) {
+		ret = -ENETDOWN;
+		goto out;
+	}
+
 	/* Free up any pending old buffers before queueing new ones. */
 	virtnet_free_old_xmit(sq, netdev_get_tx_queue(dev, sq - vi->sq),
 			      false, &stats);
@@ -3082,7 +3093,9 @@ static int virtnet_poll(struct napi_struct *napi, int budget)
 
 	if (xdp_xmit & VIRTIO_XDP_TX) {
 		sq = virtnet_xdp_get_sq(vi);
-		if (virtqueue_kick_prepare(sq->vq) && virtqueue_notify(sq->vq)) {
+		if (!virtnet_sq_in_reset(sq) &&
+		    virtqueue_kick_prepare(sq->vq) &&
+		    virtqueue_notify(sq->vq)) {
 			u64_stats_update_begin(&sq->stats.syncp);
 			u64_stats_inc(&sq->stats.kicks);
 			u64_stats_update_end(&sq->stats.syncp);
@@ -3546,8 +3559,8 @@ static void virtnet_tx_pause(struct virtnet_info *vi, struct send_queue *sq)
 	 */
 	__netif_tx_lock_bh(txq);
 
-	/* Prevent rx poll from accessing sq. */
-	sq->reset = true;
+	/* Prevent rx poll and XDP xmit from accessing sq. */
+	WRITE_ONCE(sq->reset, true);
 
 	/* Prevent the upper layer from trying to send packets. */
 	netif_stop_subqueue(vi->dev, qindex);
@@ -3556,6 +3569,9 @@ static void virtnet_tx_pause(struct virtnet_info *vi, struct send_queue *sq)
 	u64_stats_update_end(&sq->stats.syncp);
 
 	__netif_tx_unlock_bh(txq);
+
+	if (is_xdp_raw_buffer_queue(vi, qindex))
+		synchronize_net();
 }
 
 static void virtnet_tx_resume(struct virtnet_info *vi, struct send_queue *sq)
@@ -3569,7 +3585,8 @@ static void virtnet_tx_resume(struct virtnet_info *vi, struct send_queue *sq)
 	txq = netdev_get_tx_queue(vi->dev, qindex);
 
 	__netif_tx_lock_bh(txq);
-	sq->reset = false;
+	/* Pairs with smp_load_acquire() in virtnet_sq_in_reset() */
+	smp_store_release(&sq->reset, false);
 	virtnet_tx_wake_queue(vi, sq);
 	__netif_tx_unlock_bh(txq);
 
-- 
2.43.0

