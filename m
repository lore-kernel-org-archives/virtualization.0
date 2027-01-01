Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816265;
	b=RsxoL8guhhsVBsc5fEt+qz9it9Pic2xgqBT1zxAZGLD9v6AtZS68IKt3dOgylNJjwgfn
	 2WV+hneOit1qgrYp2TDoqlySoJaHnHHQfbfNhP5sZOhf3peqQZkEljeJShFjQH0i7USSV
	 9NyuJYXxBBV7LrhBjN5kHoRCYONna3JQpsPz99FIvVSH2lO3adLpW0dD3RPSMRDyLMBWn
	 WR+ynmNpKJnSkzGYeXGxX6KJ7+H1JerY/RDBC1DnAkzFnalTUZOSDcOpuIjHGFSKj4hhj
	 S/flFHi725aHU5Oi4Ib7lCdWkkb1y/Hmbkd3tCmfwNtxCmXQXy7u+SDq6Prm2JDgXRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VNKbycTQbsxltkt3AZrjlBeemEdBpVMivEQcrZXtlBs=;
	b=JfrKMZQtEZdBv+eaWb/wXD4WphrR/K3w22E2YkoP1//c7fHyfiyr8XT5LVN3BgH5HGll
	 s9ScjzTkS+aYfK34ugguXvQpLK8zl2J7r2wEchV5epyZrTGw7VcuJ75eurBtjI13Dv7On
	 Wtzi8seAGfyYPXOP5YeoXqCXUcwFhAV4POju8z9OplhVPDSt4NR5hF23M0y2Z5WJtHf25
	 ZukOIgUJ+UrWKkYANdTlV/q9Z4If807lWJTjlrCHOggs8WoLT6as5jQjABMMX9fkDmv3k
	 Le+2JnhrmGmrLqJASoEtf74x7Gv/JYOJjiL4MiTw34oLsJ126bpUrXIswx7IRosRo2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8goLAlH;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35368606A686
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 15:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35368606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8goLAlH
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5a9c790146so194395966b.2
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 07:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798816263; x=1799421063; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VNKbycTQbsxltkt3AZrjlBeemEdBpVMivEQcrZXtlBs=;
        b=i8goLAlHOZAOebJjqhNrUbjZm5x6n8olztw+bJbmDBnyg5xJ9Lg7S3qjde+hRAvhSN
         tvJlkv1Z+pjd0TgjfaTHhf4hWIeuJJEgRsqE5VObI2DcxWTV5qNKUCLWc2JHVdp+MVg8
         4WuNjT2LllttnVSOglTIMgQb2+LjvNAhHoDBOiZLHTtVN3lyzwhdcVEKP38q086EKyK7
         cN13M9I66L6rEsgaLh03//DjdXkKL95bCWVy2+6zkibSS5HgbvBLRX6/B2HDYGLtcqqn
         5Xf0CfBBQ56YpkXHf1oWzMXrCXjhAHJdRvfcwSjMExlMtRGjrE5OJJvI/9wDNhDidRVU
         3c/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816263; x=1799421063;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VNKbycTQbsxltkt3AZrjlBeemEdBpVMivEQcrZXtlBs=;
        b=Dt11bMrmMZvCgEYoGgMssV0KJ01SFk0WMQ3NxgP4u2TI33IcTm4ii9V9an7mh8IBgr
         FcRWaGsex1ym0/OLs7oH+nkCDPhLS9KCkEpP6KL0QUNIH6AKvInt52vGFOu3t90CXc40
         aT6XBFXjFnL4VORsX3VcIOen+PN+Wwp3IQJ5ZEl2KR7jWv/XsCoJ79JcJwHUJQFNb1FT
         HJlbGfdLVg/HQcJXyVN1I0hcld2RnUUi460vRibTSfBBOMy1fehQkePIURdnvZjTSvLF
         EIWwbJy/l9mh43rtIoQVu/cWeXB3fHPtcR15fMVarXHLKSDGt/7SFoHLembqSX2iHutM
         0HAg==
X-Forwarded-Encrypted: i=1; AL+hErG0Vz+mGVpp3nEVGxd+PLerknHy3qfWOovWV/4Qf9O9PZTaUXCuoHxkc66WoV4PKbAJqelCBGhDc3w/mVDW1A==@lists.linux.dev
X-Gm-Message-State: AB4q+uF8LnhHObU/Gx2FT79oxw4OyUh9GRMcnWvsVooaMgsvKJ/Dv2gt
	VUzk+j4/ytA4mfiosHrN7TmGjaF060iW7lmqAs3dwMY0EYMFY9ZqqXm+
X-Gm-Gg: AZFdTZddDh6Y1JWUyZJo+bhazKVOgFEfIO+BNPDHY5mrzEUaKuCCJIC6bVXRmJPb8hJ
	opv8QNwW6JAUiIe0bDacKq024p5R4mlAkJqHx1kWMPI2Bh68vGJa48lIziqy9g8x4ey6Nb9N5/S
	YaYpAx9DFDfu3AXBLtoBfaG+P9578uBTJKKkJkZZBPlN8K+N36c83HN23ZaVfcH9/ZZB7VD6PsJ
	YxUuNEq63MVf0M+1wzzombz8J+0AJmSNA168sOIy1mySzGDbIw/X+nOBaKX7XUjOpvFY7fu4Zw4
	A9FEWnKA4DIRC29Jh+UXoLs1srfA0z4ljWo5iFroD921MCwSi1gPptG1oo3SB2al4/ApjyUzLEW
	UFmm1UUFyoi7XM9sGMdRZ4iV9B7A01kTd3wN+1Sz/h5zQ6PDQcuv5/nMiPzNKJgtro4wQHnYYdn
	Qc692NbUgnF3JrgNTwsirZY9GFcHeh/K0NbZ7bZHsmJVr+jpycc+pLN4Seds3ngwti+kygpOsJt
	o1Om7RyNT5H6RxkBOshxhCuo4qzFwZgZF8RkXzyBjEWTB2eusg5O+7m/oWv7eqedeq2thV23Fyw
	7kIAHbYrRvHsURd1ijK5PuW/vNxQrocEC8+SHqQNFDrty7hZ
X-Received: by 2002:a17:907:1a8a:b0:c55:61d3:379 with SMTP id a640c23a62f3a-c59ea81c4f5mr1907291366b.30.1798816263184;
        Fri, 01 Jan 2027 07:11:03 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a531e87e5sm553937666b.4.2027.01.01.07.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:11:02 -0800 (PST)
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
Cc: stable@vger.kernel.org,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org
Subject: [PATCH net v2] virtio_net: fix use-after-free between XDP xmit and tx ring reset
Date: Fri,  1 Jan 2027 18:06:29 +0300
Message-ID: <20270101151045.568829-1-omermetekaya0@gmail.com>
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

Found by Sashiko. Reproduced in QEMU by running "ethtool -G" in a loop
under XDP_REDIRECT load: KASAN reports use-after-free in
vring_read_split_used_idx() without this patch. With it, 250 resize
iterations complete without a report.

With dedicated XDP queues (8 queue pairs, 2 CPUs), KASAN also reports
use-after-free from virtnet_xdp_xmit() without this patch. With it, three
120 second runs with more than 370 resizes each complete without a report.
XDP_TX from an AF_XDP zero copy queue also survives 12000 resizes and does
not leak memory.

Fixes: ebcce4926365 ("virtio_net: support tx queue resize")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
Changes in v2:
- Return 0 instead of an error during the reset. With an error,
  virtnet_xdp_handler() does not free the frame, which leaks a page for
  every XDP_TX on an AF_XDP zero copy queue
v1: https://lore.kernel.org/netdev/20261231104504.299749-1-omermetekaya0@gmail.com/

 drivers/net/virtio_net.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c3159..3dff743cdd 100644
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
@@ -1654,6 +1660,12 @@ static int virtnet_xdp_xmit(struct net_device *dev,
 		goto out;
 	}
 
+	/* Not an error, so that virtnet_xdp_handler() frees the frame */
+	if (unlikely(virtnet_sq_in_reset(sq))) {
+		ret = 0;
+		goto out;
+	}
+
 	/* Free up any pending old buffers before queueing new ones. */
 	virtnet_free_old_xmit(sq, netdev_get_tx_queue(dev, sq - vi->sq),
 			      false, &stats);
@@ -3081,7 +3093,9 @@ static int virtnet_poll(struct napi_struct *napi, int budget)
 
 	if (xdp_xmit & VIRTIO_XDP_TX) {
 		sq = virtnet_xdp_get_sq(vi);
-		if (virtqueue_kick_prepare(sq->vq) && virtqueue_notify(sq->vq)) {
+		if (!virtnet_sq_in_reset(sq) &&
+		    virtqueue_kick_prepare(sq->vq) &&
+		    virtqueue_notify(sq->vq)) {
 			u64_stats_update_begin(&sq->stats.syncp);
 			u64_stats_inc(&sq->stats.kicks);
 			u64_stats_update_end(&sq->stats.syncp);
@@ -3545,8 +3559,8 @@ static void virtnet_tx_pause(struct virtnet_info *vi, struct send_queue *sq)
 	 */
 	__netif_tx_lock_bh(txq);
 
-	/* Prevent rx poll from accessing sq. */
-	sq->reset = true;
+	/* Prevent rx poll and XDP xmit from accessing sq. */
+	WRITE_ONCE(sq->reset, true);
 
 	/* Prevent the upper layer from trying to send packets. */
 	netif_stop_subqueue(vi->dev, qindex);
@@ -3555,6 +3569,9 @@ static void virtnet_tx_pause(struct virtnet_info *vi, struct send_queue *sq)
 	u64_stats_update_end(&sq->stats.syncp);
 
 	__netif_tx_unlock_bh(txq);
+
+	if (is_xdp_raw_buffer_queue(vi, qindex))
+		synchronize_net();
 }
 
 static void virtnet_tx_resume(struct virtnet_info *vi, struct send_queue *sq)
@@ -3568,7 +3585,8 @@ static void virtnet_tx_resume(struct virtnet_info *vi, struct send_queue *sq)
 	txq = netdev_get_tx_queue(vi->dev, qindex);
 
 	__netif_tx_lock_bh(txq);
-	sq->reset = false;
+	/* Pairs with smp_load_acquire() in virtnet_sq_in_reset() */
+	smp_store_release(&sq->reset, false);
 	virtnet_tx_wake_queue(vi, sq);
 	__netif_tx_unlock_bh(txq);
 
-- 
2.43.0

