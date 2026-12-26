Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255658;
	b=rbJ/+AbUJ61rn1LdjhAfzxuiLVGlwUVUiE3iogeNw+tu8LS2BPcj6tI+pOjJa867t3+P
	 V5ds34dY80NJwxnnCrIHfIz7Qnyo+unhf/siVaHujMATrB1VugN/Sh4SE3mnF6EaOtJ+o
	 Wjp94DRT8MABVpIZAMzJz/Diaji3hsiM46q7wf9KDpw+7RmHBLr5MCLGBrSpzPoO4KBfx
	 47KDo1IGavQMcF7QsweveE5RiiZV4CoM1/22VY4dBhm+TPXqh9mvbE2KLPktOHGXS4WA1
	 XtokWHQqW/8uz/OEYIaICJouG7rElKdwDcErnkT8ThRfpPEn8f1ODt1UmgYnt0wzbVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255658;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=sViaaXeGyRiEzbufAPQ6iSh4PPT79RzzsUuXSurPvqY=;
	b=JLUvxO08yQbupL5L0AFc3rX33DkT3gUNhf0SP3l1lAV1UcWBmHtFJcynE/sjszbb7lEN
	 RXowuwMwVPjyHGU+RMdQbwn1GRXwxLdv1WULA/rlzvEALUGInzPYyK0FIreO4JPLiAQkF
	 L9GMxtcalyko9Zbq5BKmzfVTb6b6bDqsnd0CN4ZHpN1cKLQZvjmeV1Fm7WFMIZmgLQknY
	 xym0Ms+cY3+GCMe1vSaX31CagV6MG1ISlAKladlIYRW62yaZFWAdPXQl7PC0TP8H1+zuR
	 6L3yL5lqyTs6ZkT4R60bRaVOAKEHzpLoRpfm5yV+9X4SDrHTDCLM+0drGz7Vr/0xiRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LxqiCWMQ;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E620B606A31A
	for <virtualization@lists.linux.dev>; Sat, 26 Dec 2026 03:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E620B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LxqiCWMQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sV
	iaaXeGyRiEzbufAPQ6iSh4PPT79RzzsUuXSurPvqY=; b=LxqiCWMQOjldBIOhQA
	+DJws8yFMJ4OrZ5dYKY8M5vwMoIQdPO874lG6q3jVPgEo1I2xpY3csjGhy/uSYsx
	xAjatD4X0JCaahjqOCakohgWpwWyZ3ynykmuK4SxzRErfgiISm6zMcX0541DYi/u
	9f0KP9QYOjTbkk99tG3ebs5D8=
Received: from liumingshu.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD331cRNC9riK4aSg--.36506S2;
	Sat, 26 Dec 2026 11:27:23 +0800 (CST)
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
Subject: [PATCH net v3] virtio-net: ignore announce requests without GUEST_ANNOUNCE
Date: Sat, 26 Dec 2026 11:27:09 +0800
Message-Id: <20261226032709.7310-1-17868388227@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225031413.95196-1-17868388227@163.com>
References: <20261225031413.95196-1-17868388227@163.com>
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
X-CM-TRANSID:_____wD331cRNC9riK4aSg--.36506S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AF1DCw1DKr1DCr47ZrW8Zwb_yoW8CF4xpa
	9FyFyUuryjgr4UGa1DJanruFy5uFsrtFZrC3yYqw1fuws8AF1UA34jqrWjga1qyFZrCFy3
	ZF1Fqas2va1DZ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jWq2tUUUUU=
X-CM-SenderInfo: bprxmlaytymjisx6il2tof0z/xtbC6hy6omsvNBxxTwAA38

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
Acked-by: Michael S. Tsirkin <mst@redhat.com>
---
v3:
  - target the net tree with [PATCH net]
  - add Acked-by from Michael S. Tsirkin
v2: https://lore.kernel.org/netdev/20261225031413.95196-1-17868388227@163.com/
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

