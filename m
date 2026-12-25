Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798168476;
	b=qojmhySFLWYsmsZl0w98ggJ/M1t4DhwvSAq0qm/73dm4ulOba4JKr2m8OO4u14KESDaa
	 86N3Uyv3AqHqM/2B5lnmmSgVS39yF9tx5GitMW7dQrziY8usSbg6YFymNivHU4LBqM9MZ
	 7d+NPv3U5aYJdmpCfgYWG1tOao1ESsQFaUQgZoKCYqOf4UldAScnNZSgbbUvq+sqWIOaM
	 DSAeJ0taIwH7LeQx7PdrBi7gLU7F9pwavRczeuf37sDbO9bBTlGCfQFuRyWN8Q+D6Ridd
	 MrsmgGhRBshQX5OsxZNR0tklh07fjamsVqu3OD4LCkKTzyiwWefd/GYEafjUvsWKlTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798168476;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=6Z1RiY9pf5CUPjVOl9Xh56zhlR1wA9Dv2OFV37guQ94=;
	b=R/7UKgcB6/PO0E6PgDeU4SZ3B+LkWcKiHslBIjIlAJfX7H3bnJ53VXZiNqGAcmqzZsHU
	 H8anpdKt6LMQ04sFiNGA353KVp2ztaXdp/aWWZrk5EN+jdBZ7rumSMND1aAunebyn2RuA
	 W4VKrY4rZEfoXfPrjJAs4C/eV8nIJMqcb2LPbrGK5mupaoKdA4sG14TzocM9gO29bH4dR
	 jUxmL7RqmiGzXHSF2suXJspsWPuYinchWjYZlnErR0s0hzX7Lbe26LQ9o1P7cBToxCaVn
	 eqeqisyIRFJ7ZXFHxg3wdIwZAe5XGSLuUeYI2AKj6snjuzmwExvAo7BtMdZjw9xBb7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Hznk6X18;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863F7606A31A
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 03:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 863F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Hznk6X18
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=6Z
	1RiY9pf5CUPjVOl9Xh56zhlR1wA9Dv2OFV37guQ94=; b=Hznk6X18U1i2RiosbY
	LBs+Fv2r/cGb4pZNgR3KH68zn/WVeIP2+KFOeo0L3j7lj0sca/HUHx6bB60eNoLa
	nwa8BGX1jVBGdgmMK3mw3dNLnpyN0Y1YvlRSnjh7R5x4TQ4Y75ZJ1cAK06WltpWH
	dDDc7RkHidW+LRwjcQzQKVMb8=
Received: from liumingshu.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAniaCI3y1rcSMUNw--.40809S2;
	Fri, 25 Dec 2026 11:14:28 +0800 (CST)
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
Subject: [PATCH v2] virtio-net: ignore announce requests without GUEST_ANNOUNCE
Date: Fri, 25 Dec 2026 11:14:13 +0800
Message-Id: <20261225031413.95196-1-17868388227@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224154417.75606-1-17868388227@163.com>
References: <20261224154417.75606-1-17868388227@163.com>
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
X-CM-TRANSID:QCgvCgAniaCI3y1rcSMUNw--.40809S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF1DCw1DKr1DCr47ZrW8Zwb_yoW8WFW7pa
	9IyF909ryjgr47Can8JF4kWFy5uFnrtFZrCrWYgwn3uws5AF1UA3yYqrW7Wa1DAFZrCFy3
	ZF1Fqa4vva1DZ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jATmfUUUUU=
X-CM-SenderInfo: bprxmlaytymjisx6il2tof0z/xtbC6RZDK2st35YqJgAA3U

From: Mingshu Liu <26031212613@stu.xidian.edu.cn>

virtnet_config_changed_work() acts on VIRTIO_NET_S_ANNOUNCE whenever
VIRTIO_NET_F_STATUS is negotiated. It does not check whether
VIRTIO_NET_F_GUEST_ANNOUNCE was negotiated.

A device may use this status bit for announcement only after
GUEST_ANNOUNCE has been negotiated. Checking the bit unconditionally
means the device cannot use it for any other purpose.

Ignore the bit unless GUEST_ANNOUNCE was negotiated. Link status
handling is unchanged.

The issue was found while testing virtio-net feature and config
combinations.

Fixes: 586d17c5a01b ("virtio-net: send gratuitous packets when needed")
Cc: Bin Yu <byu@xidian.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
---
v2:
  - rewrite the commit log
  - describe the status bit handling instead of the observed
    feature set and status value
v1: https://lore.kernel.org/netdev/20261224154417.75606-1-17868388227@163.com/

 drivers/net/virtio_net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index 5eef2c3..0e4e9f4 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -6369,7 +6369,8 @@ static void virtnet_config_changed_work(struct work_struct *work)
 				 struct virtio_net_config, status, &v) < 0)
 		return;
 
-	if (v & VIRTIO_NET_S_ANNOUNCE) {
+	if ((v & VIRTIO_NET_S_ANNOUNCE) &&
+	    virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_ANNOUNCE)) {
 		netdev_notify_peers(vi->dev);
 		virtnet_ack_link_announce(vi);
 	}
-- 
2.34.1

