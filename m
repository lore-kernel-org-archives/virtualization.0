Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746884;
	b=t18z3EF1x0AP4BZ//Li5Mw4n8+5vzzy4rwtb0eP/GHcbOC3lLKsLhAiFc0VcFnTqAY5c
	 wci9o8YfX4l2lw1xZHEn/ntCpqHTqvPdo94pMbA1HBIP2DLvslOE1wDTfYgXLU/hyTE01
	 A4bPrZbr4gWb9+s+bQRVb5+Cf27s3se3lppEzrJIj0yw001ykTQZJA5E58EmRwXpFzbWJ
	 9MH0BE4EVUtC0ejCMJzJwmjbxmThyQWN5zpP2hdMB+pU47y7w15yNLTu2DlOVtdrJf2I4
	 Y6xhA1LxxyJLDzEHbH66ZQsnTEdac8haW/RLpck5lrcBAHEMjQvB/bCWPUfbhK84s2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Xd+lMkM4GqYlnwu8+yONpOOR0f81ctYkRXq5VR9KqNQ=;
	b=g4Kx3Q3u7GFlWbEs6wGgIij0csaC8r4bVF49CJp5H4cAWuRM1oHQ1DscoLAyyP3gwJH0
	 S3GkAuCuS41oGQ+pwttzHSW4EI1j8hrThonKrkeEkLNDizFKwgahhKuleakQNjk9XsWXh
	 Nb3TYT4KjWN+y/6zLVGmYzekDJxtmltzHOm7TkZC+IGMAdXBwlC9zh6wLYCT6rmqjOvIL
	 pNAlpoRf2krl34hmgZVF9DRq64862B5NqsfDog2eq9CRrDKtZJfF5Du5RY1sULU/GDWjW
	 JmVr/watA80uO0vF+FV87HlZlz/Cln9h80SZTXL9GmWqSWInzA5XFj8kYklU0ap7VnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LggbTvxA;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6A0606A689
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 19:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6A0606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LggbTvxA
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so72333025e9.1
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 11:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746882; x=1799351682; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xd+lMkM4GqYlnwu8+yONpOOR0f81ctYkRXq5VR9KqNQ=;
        b=LggbTvxA8c8Q0vvSR4HQGXP2zjd3QJ6v9Dv4gBc3P3baU9uRltluQcGfmtyf1K5VI8
         yy83cSRolPC5kk5lSxg50K3CNGIt701l+GRs3LaPgA99E6mjp+Vh8QcmIIKoE/TG6pe3
         /Qdl6+Qtpam0EiFFFArM8dQ8VN8WYdUrlXjnWPH1WBYvOtYB2MIkQ0xK0yLhiCrhyed1
         Wq2wJGTZJTSu8vwQF+DybrFcujdWicka0dxJEag94ST+qcN3aMYJjzL38wiflq/H9oP+
         UiNrF9b4S4GkxJXkt+u4wlYGHQj4ehtJNifrI3sAuyH6f0efJiuQ5VtQQb5W8bfrfzNx
         Wg0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746882; x=1799351682;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xd+lMkM4GqYlnwu8+yONpOOR0f81ctYkRXq5VR9KqNQ=;
        b=z0RhQkQA50dqJm2Ne+PgkDtJ4jQxY376rP9VnzzC/jtaVV53hC50SEALw6eTGsyw9K
         SXvfRAA7fAnM9h9O6YOIb94Ecj1fEKcT8eELc/lY8TTRsTs95MSbU2jrVMXJk22d1xUa
         6DQF2jMCBPfXuKUuL7YEYp9mWUhktdCdz3Os+5925oVS0qGzBLC+A+/pOS6WrudFapi0
         3K71gDdQgAcIei95I2UZkKFdYYIa92qSOFgzfaoNvY2FenYjeUn4H/Ntu3ycpUKRGbCp
         WFPMdUfWEIrp7sGJgNVNSL9GOXgX0MpK05JtaSDrycp7NIPdW9adgH3n0Wd7+NDyNu/M
         OcpA==
X-Forwarded-Encrypted: i=1; AL+hErEksbU5aW5KmrwBQwzjohTf1vbgR47/QPfxoIEbeq8DIOufpLi9VrDlLVrj/PFz5Ce9xdTIq2LrMFb3FKLRvg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHG3n5Jqjr/OFCEwN/X32aiKW0NqNOlYvsr3Xe7r6spDZcqq/D1
	+GknsosCJbMm4U+TQMTqGHF4roj2l8lv0vj0hlrY5odH+mDB7QLws+R7
X-Gm-Gg: AZFdTZcuScItEdA2NXmELmQyqlcojedfaKsGsPolEUMkT1cS5eCtSX/0+FZMysyeWt5
	cvNJo+Thau9RO5CoQrfDc8yf+OeDNLwsqo1QImN21dXn9gdsyzNMiEDldGlli6VKXmXQON9qB5v
	CQCa2KJQO1tbY6uDtUBRW3k2dwyLe7fanEXl+OPnJtEGqVGhFSsvtdZMDoZ9HYBeMk3X5i/Y/5l
	NnKD1t8gnjDQLfEBkM7fiSRxk/LSeBMLGKUU1XxDXfYCl0VdN28ia/mWpMf18BzjF/3EHK3R4b5
	OYzE95SKNPPIP1Rj7vRsy4jmclq3cVOOjvaHrLnUs+Jt9NYkOY0b0n3EH5/UISducHKUwxrnLde
	3LoHcG/iHDU6E0CcXMXQZKiJ0oFcwm0uutK9iPEQK8p5otj7lvX7dayxnCVaRf0sl2x0wudHR8c
	kQ6aBRg5SwTD5BUwfst+PGSJr/GYp3TJISqasXz1BGMWuQQwm++gcjFX6lbe2uSN7GNHs+lJmzx
	LX7aqLiXGfdYhomXrqZglITxO9pWOJhsURZ0Uv4Tlf9xrLmkdwUVbWIRp1U4B0leBsRUPPZlbEZ
	D9+AnMoCbOgY8c5AjHIYYuJfEXuqyBXbProhgza+730lrgDA
X-Received: by 2002:a05:600c:34d6:b0:4bf:4898:2f20 with SMTP id 5b1f17b1804b1-4bf4898306fmr46002865e9.0.1798746882169;
        Thu, 31 Dec 2026 11:54:42 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm62134010f8f.13.2026.12.31.11.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:54:41 -0800 (PST)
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
	Andrew Melnychenko <andrew@daynix.com>,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	Dust Li <dust.li@linux.alibaba.com>
Subject: [PATCH net v3 3/3] virtio_net: fix out-of-bounds send queue index for XDP
Date: Thu, 31 Dec 2026 22:51:54 +0300
Message-ID: <20261231195354.463712-4-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231195354.463712-1-omermetekaya0@gmail.com>
References: <20261231195354.463712-1-omermetekaya0@gmail.com>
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

Found by Sashiko. Reproduced in QEMU with 8 queue pairs, 2 CPUs and
XDP_TX: KASAN reports slab-out-of-bounds in __free_old_xmit() without this
patch. With it, XDP_TX works and KASAN is quiet.

Fixes: 97c2c69e1926 ("virtio-net: support XDP when not more queues")
Cc: stable@vger.kernel.org
Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
---
No code change in v3 and v2.
v2: https://lore.kernel.org/netdev/20261229175058.577998-1-omermetekaya0@gmail.com/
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

