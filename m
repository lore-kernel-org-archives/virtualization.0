Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593847;
	b=IS5MMBhuRznmzsGEGJ0VFLZ5e2Mg4OcMo+jrV/H9IbQHMlbnkyNCjhMXdGqVdm8AanlP
	 I6PgTp01+IvW2EKR3lrsPAPVGoquGiM8R2dJWm0OjZMWX/tb4yuC8XW0SKNS+xuVuqUTu
	 ArFHOAGKqEbNRFdL4A5GJLvcxIbPn/GFvsgUiyJRT+pw+/W7oNN+aGjti5uTc0t78VCmT
	 RfPevyIIjMynzXVtiOLlvedRf4CDKK/ehweSp5RxoLXGjYmCT+oHy4BSIqdbt7hfkO1M3
	 pf2odyvXaA+tWDy/+Lt74zSAoCx9XKErx6T7ERIomNfXAkM7ZePzN/bskGAQjw1Bu9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593847;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=mHihS4GuhBq0qz1phcr8HD665hKh53lfaR0NoTPWdj0=;
	b=Fg6ttKjBsGjgcBLtxrV26su/vIMbZ3O2292QyqqggrlQcBgNgESUY9E23iUdQeTVYbgI
	 wTfTP/uCe0qd1wul4lxQG4ZkQTaoZk2BFZqYLCahNiHlHPhxMOcAL0QlOc21x8KG7X4kS
	 HH4tn8mrpFi5s9fxSA+gXDOP531mmwXMWhg0k+XzekndnfVsyJZnd6KnH9VAb5GdfAzC6
	 r3lhbOcAtW0HacBK+F+Uy7ZM14NR7K1MEJLY8TpKXrY9YKjDgWNXL3/Xagrqci5ym2/QO
	 NAbm/6Vd45EKS5x1o4VeNUsXjLs3Sujxlf6xcBVujgf4aByYcosWC1bEZ6Fx8Ih1WoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=LO6EAYc5;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id CC7E0606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 01:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC7E0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=LO6EAYc5
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: "Michael S . Tsirkin" <mst@redhat.com>, David Hildenbrand
	<david@kernel.org>, Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, <virtualization@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH] virtio_balloon: only collect stats when a buffer is available
Date: Wed, 30 Dec 2026 09:23:17 +0800
Message-ID: <20261230012317.2255-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjkjy-exc9.internal.baidu.com (172.31.50.19) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798593836;
	bh=mHihS4GuhBq0qz1phcr8HD665hKh53lfaR0NoTPWdj0=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=LO6EAYc5IXcOVb8xjMSqt2ASVW0jWATpIvhPT/xFgu1JN5UKsQ1dVJG8/7ImuD1zh
	 4lJkT0jgY7csnZMSzZJ5xuHX7MC3uf8MrUk5zxBIBYc9JLQG1/YfszOv+iS1sDszdA
	 yklsYREukset/hQBny89hT9AU6BZCjjq8/ROzcP7e32zxvVSR3kVePlTkeQGKxVStv
	 YouZ2MEvjVPNVdIrvgl0rIDsXH43UCEIqAvKwUBg7lbZmY6rvVfZhnTltqiEfr3UZc
	 9dKqRjHaF1RlCeo0LPQeKHkhztoPpwb6/bbxnlTum307jm4A14EPipX23bxhCV0Nn/
	 djJZWuf8HCw1A==

From: Li RongQing <lirongqing@baidu.com>

stats_handle_request() snapshots vmstat and meminfo before it looks
whether the previously queued stats buffer has been completed.  If the
host asks for stats while the work item is already running, the second
invocation finds no completed buffer and returns immediately, throwing
the whole snapshot away.

That snapshot is expensive: all_vm_events() takes the global
cpus_read_lock() and sums counters over every online CPU, while
si_meminfo() and si_mem_available() walk all zones and the block
device list.  It also writes to vb->stats, which at that point is
still owned by the device.  Fetch the completed buffer first and
return early when there is none, so no work is done and the buffer is
not touched unless the driver owns it again.

Filling vb->stats before virtqueue_add_outbuf() is unchanged, so the
buffer is still filled before it is re-submitted.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 drivers/virtio/virtio_balloon.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index eb84ed9..432274d 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -476,11 +476,12 @@ static void stats_handle_request(struct virtio_balloon *vb)
 	unsigned int len, num_stats;
 	int err;
 
-	num_stats = update_balloon_stats(vb);
-
 	vq = vb->stats_vq;
 	if (!virtqueue_get_buf(vq, &len))
 		return;
+
+	num_stats = update_balloon_stats(vb);
+
 	sg_init_one(&sg, vb->stats, sizeof(vb->stats[0]) * num_stats);
 	err = virtqueue_add_outbuf(vq, &sg, 1, vb, GFP_KERNEL);
 	if (WARN_ON_ONCE(err))
-- 
2.9.4

