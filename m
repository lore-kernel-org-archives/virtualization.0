Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441036;
	b=NhOF2AVPt3rKzzARfosrmGpTcZt8cEMCwaX8Yoth02xz41i6NqhCeG6jQ760k1atKJQd
	 G9pqt/ltbL6HQAAAWz+tmdCi/059QScUp/XiBDvNCHqWdoAaR1OiRfrfN7lOw4ynZMpQ3
	 V1BNAqmzelCmFlHMCGeIpv0xyFAylofWosD/UO9iSDEICWn8TFlfl4ed4b5RMwpEbbJLW
	 yjcNMj0RJSTmST5ji2jTpaVBYU7iNOHIVC0Ix9WTsanYbdJp2d+FKMriqjQgB3WkLapmJ
	 8FR0M9wBeYh2897wi05Vv33kaMkjFwhWhMwWGQCF5HIsIcVmBF8UgxNjkDY/S9cw4ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441036;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=aS1FoCX2YAb7zeJBQs6a3G/jklw2zSNNt4dv//K39A8=;
	b=szCAGvKb4EXMKY+zfBEwvQFJFRL9CdnbodjumecSeySgav07mp5noCqYAJA4UuJ7BoCR
	 sbKdy2wGUe8ERCbBs0sBWFFz/wo+pb599qQKPsGJ7YyrRSjmjbts5SPzOLoaPINLwR2V2
	 IZOe3yZaHiabQ1fOde8E8gdH2fSw6hAxh6E0+gLRAGkxR8BXZ9wnStkzi7G0Bx444jA2E
	 V8SRikRjeQM6n870Gwc2jTVBIky2LoFn3f1GwKINwrSgOhBrClRHYgDjPU+jV0ET4ikdk
	 37ZOhZkJmadQvJM+KLcomT5azeFY/NI0I2p2vdfqFQ3tZhm+c0978z+2+LlJD2m7lCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EzLzcf9k;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01119606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 06:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01119606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EzLzcf9k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=aS
	1FoCX2YAb7zeJBQs6a3G/jklw2zSNNt4dv//K39A8=; b=EzLzcf9kKb/pO/7Zqh
	zcdFK+CLboS//EWCgmtEYUXLqQyIrZ4du1HkMeGvm2kFkDt0PmnPz/klXoMdouMg
	IVhps5Gh5guNKN31SCb6+YwAi3aCbT3B47//gOFAusnxhg2DQ+rCaRAwuPAVvYsp
	a2uLpVJW3NJBV7elu2+6Cenio=
Received: from liumingshu.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDHzJU4CDJrNjWtQw--.37149S2;
	Mon, 28 Dec 2026 14:57:09 +0800 (CST)
From: Mingshu Liu <17868388227@163.com>
To: mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev
Cc: xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	byu@xidian.edu.cn,
	Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: [PATCH net] virtio-net: require CTRL_VQ for DEVICE_STATS and CTRL_GUEST_OFFLOADS
Date: Mon, 28 Dec 2026 14:56:53 +0800
Message-Id: <20261228065653.506891-1-17868388227@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wDHzJU4CDJrNjWtQw--.37149S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF1DAF1rCr1UZr1ruFyUZFb_yoW8Ar13pF
	WYya4jga4UGr18u3W5AF4kua45Z3ZrZa9F9FyYv3Zruwn8Zr1DJ3yFya95GF9FyFy0grWx
	GFyvyrWUJ34UurJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UyUDAUUUUU=
X-CM-SenderInfo: bprxmlaytymjisx6il2tof0z/xtbC6gV6YmsyCEVdXgAA3g

From: Mingshu Liu <26031212613@stu.xidian.edu.cn>

virtnet_validate_features() requires VIRTIO_NET_F_CTRL_VQ when a
feature that uses the control virtqueue is offered. The check does
not include VIRTIO_NET_F_DEVICE_STATS or
VIRTIO_NET_F_CTRL_GUEST_OFFLOADS.

Both features send control virtqueue commands. Without CTRL_VQ,
those commands hit BUG_ON(!VIRTIO_NET_F_CTRL_VQ).

Reject devices that offer either feature without CTRL_VQ.

The issue was found while testing virtio-net feature combinations.

Fixes: 3f93522ffab2 ("virtio-net: switch off offloads on demand if possible on XDP set")
Fixes: 941168f8b40e ("virtio_net: support device stats")
Cc: stable@vger.kernel.org
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
---
 drivers/net/virtio_net.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -6739,7 +6739,11 @@ static bool virtnet_validate_features(struct virtio_device *vdev)
 	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_HASH_REPORT,
 			     "VIRTIO_NET_F_CTRL_VQ") ||
 	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_NOTF_COAL,
 			     "VIRTIO_NET_F_CTRL_VQ") ||
 	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_VQ_NOTF_COAL,
-			     "VIRTIO_NET_F_CTRL_VQ"))) {
+			     "VIRTIO_NET_F_CTRL_VQ") ||
+	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_DEVICE_STATS,
+			     "VIRTIO_NET_F_CTRL_VQ") ||
+	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS,
+			     "VIRTIO_NET_F_CTRL_VQ"))) {
 		return false;
 	}
 
-- 
2.34.1

