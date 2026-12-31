Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734363;
	b=eTF/erjstsQUD81YsBftrCv54T/n+tcHsc3F6TX4zwWQredeQdvqcg8vydBh4a8J3Ku5
	 F0zoUT4PdqOX6vq/nSQ05ZTo6xjgLPFnWjYJLz5KQQRnzsbYxov6Iph1sbSAY52ky8xLJ
	 qJ34J3zSRESPNQAWdo1NOPq0O+K3sG1PV0iOoZy19ERTiELTtY5uCmogInmP2HfmcB05C
	 U9EMioNSlRBQeT4N8ZgnSXB/6ghyuJg/rMfvzjKQEzVT0M9a8/kCwQ8rFk2nkcR5PO3cI
	 RQdciSwdjOuHGHhrLvwfB7VlQ44I1+cYIQlP5trcR+r/u39V0oVGCTnuvXUXBTf646w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734363;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=VjQTDvxFda3pT9wD7aFqBl8uO97Ci825bgbcbIdmLTM=;
	b=jiFwWir/+OZoI6pADCGN0o/IZIpoa8bYjag1I8lG/E2je8ohry4k7eALNzpqq5sMn1v6
	 7DbFO0YGRRbLKA6grE8jiEUGm8Wya40c33mqYKFjoMs2DTPrfXSf5sG4beb5+1WZK6X/S
	 naAthnjsiUAymKAT2apcGVV9tLCs5JVf31lJ9o8SPtE2yFIchXBIzuaFUdrdD3uNbag7E
	 z8FQxB1QEWEBQwjFXGHsZhj31k5RSROkbPt6iIqI4Kf9kdMUn7+b6/VDMVs9A14pmmt09
	 SFueZ2r7xKcL0w4Ilwzdae2T+i2N5JBwKQDZx6Yqn0URyEp8Mhkbk1ivaWwgK67JdBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nTOfL2zj;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA299606A31F
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 16:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA299606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nTOfL2zj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Vj
	QTDvxFda3pT9wD7aFqBl8uO97Ci825bgbcbIdmLTM=; b=nTOfL2zj7Q4PXytGJS
	vgWY5HTpKBl92Md2pBTIVQ4OQrUqyb4QQuCcjy9NjvdzJP7Wo5vu5HxWQLQcK1/5
	gksqfFdzPCzdM3Q59/PnshxMd76axLhvPQEx/r2EkmgpNKo36PThJ+AEgIZD1JzU
	vB3ljmYvrMIMwOhYMmLBkr1gA=
Received: from liumingshu.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3f0f+gTZrqJKGTw--.47528S2;
	Fri, 01 Jan 2027 00:25:56 +0800 (CST)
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
Subject: [PATCH net v2] virtio-net: disable DEVICE_STATS and CTRL_GUEST_OFFLOADS without CTRL_VQ
Date: Fri,  1 Jan 2027 00:25:29 +0800
Message-Id: <20261231162529.116793-1-17868388227@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228065653.506891-1-17868388227@163.com>
References: <20261228065653.506891-1-17868388227@163.com>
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
X-CM-TRANSID:_____wD3f0f+gTZrqJKGTw--.47528S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF1kAr4xCF1fuF4xCr17ZFb_yoW8Ww4UpF
	WUCFyjgayUGw17uan5WFs7uFy5Z3Z3Za9rCFyYvwnruwn8JF1DtryFya98GFnrAFy8WF47
	WF1ktrWjgryUur7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U6pBhUUUUU=
X-CM-SenderInfo: bprxmlaytymjisx6il2tof0z/xtbC6hUO9Ws2ghV0bAAA3W

From: Mingshu Liu <26031212613@stu.xidian.edu.cn>

virtnet_validate_features() requires CTRL_VQ for features that use
the control virtqueue. VIRTIO_NET_F_DEVICE_STATS and
VIRTIO_NET_F_CTRL_GUEST_OFFLOADS are missing from that list, so
their control commands can hit BUG_ON(!VIRTIO_NET_F_CTRL_VQ).

These combinations are out of spec. Do not fail probe. Clear the
two features and keep the error print so the device can still
bind.

The issue was found while testing virtio-net feature combinations.

Fixes: 3f93522ffab2 ("virtio-net: switch off offloads on demand if possible on XDP set")
Fixes: 941168f8b40e ("virtio_net: support device stats")
Cc: stable@vger.kernel.org
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
---
v2: disable the two features instead of failing probe (Michael
    Tsirkin).

 drivers/net/virtio_net.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -6739,6 +6739,15 @@ static bool virtnet_validate_features(struct virtio_device *vdev)
 		return false;
 	}
 
+	if (!virtio_has_feature(vdev, VIRTIO_NET_F_CTRL_VQ)) {
+		if (VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_DEVICE_STATS,
+				    "VIRTIO_NET_F_CTRL_VQ"))
+			__virtio_clear_bit(vdev, VIRTIO_NET_F_DEVICE_STATS);
+		if (VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS,
+				    "VIRTIO_NET_F_CTRL_VQ"))
+			__virtio_clear_bit(vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS);
+	}
+
 	return true;
 }
 
-- 
2.34.1

