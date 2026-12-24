Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127084;
	b=n+rY5Ow8kRX7/Lc8fj+xXaSQEbzx0YJEDehHhTkC2T5UU3jk0C07yWgb65a2TSYAbTKH
	 qOOhkXdfRMPNR5B42aib4FWhs3Nx+zgP6KDWzE0FYg7yKJ6TF5bBU9tl/+xXbWAAHLB74
	 MkjyQiIpZpMkECyzpXNBl6T0hSDq0mUn3WxvPKrZsGBfrvkJuOTqP/pQBvX1Ydf8p1xO+
	 KHZd58i/PZGuZRh7+r/hJ9XFAi1RX3Ypq0AlLpdbBYm4uijh8sZ/DX7pQAu+E1R/nxPa2
	 CxR8uRD5UMZDakU8Uqpl8aza00j+Y/wU1xDGu2wnfs0/jvT7EufNjNhuAjVwUzsXYvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127084;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=hUOZGwlo3FQM5J5pRn3SqZ8RqizcTtOHiOUzRk4Xhi4=;
	b=VdJEKZXx06paHOXUkFkoOE6ouBoA60GJPNG3Pmj6/uYxzN+st9sr+WLOWSJ2ls2+Sti/
	 UIxOeNeHwJTsYJYXfxKVbEar7hboSRh6hosLUZwcXkWf1PCCkIYwwgP15euaMaL9sR/eY
	 /5sKR/3v4LgUU9WwIaKJyZswKSJmjoL87pQ0zZu/VeUkcjVsfFChSCWWT/w5XCxntTUjc
	 MWsn53eiN0XID/JV1PdK18sVevpPugXam1HSbjg+hX04E2JhXRNhirAUThKcij3mh0ED8
	 Sk5QDpNXjnGMpGxw8glqg/cmiiR3jLVt5OCAYc7aFQt91FE2MgrTvkdxCixihzUHZMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kn39rpZ8;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D10B606A31A
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 15:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D10B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kn39rpZ8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=hU
	OZGwlo3FQM5J5pRn3SqZ8RqizcTtOHiOUzRk4Xhi4=; b=kn39rpZ8LjnM0v8Z22
	k9mlLxJDwjbvEHafyAmTsEdVrqgI22DPEkNDp+39vd1hgHZ9XUwVtqeYrFNV6gEf
	JMPZQvnZP3rToHkUyximyur7Yj8EyxA/5JCXZ7ZJVGDomAyEDHlJxbgE/Eh922CS
	a8O9BoujD5R0OfEs5IU10uLlo=
Received: from liumingshu.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3vyPfPS1rCNaYRQ--.41669S2;
	Thu, 24 Dec 2026 23:44:35 +0800 (CST)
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
Subject: [PATCH] virtio-net: ignore announce requests without GUEST_ANNOUNCE
Date: Thu, 24 Dec 2026 23:44:17 +0800
Message-Id: <20261224154417.75606-1-17868388227@163.com>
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
X-CM-TRANSID:_____wD3vyPfPS1rCNaYRQ--.41669S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAFyDurW8Ar45KF15KFyUZFb_yoW5Gw13pr
	Z0yryag34qgr4UGa4DJa4DWFy5ZF1vya9xCrWagwn8uwn8AFnrA345t3y7Way7AFZ7Jr17
	Ar1Yq3s7XayDu3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jWWlkUUUUU=
X-CM-SenderInfo: bprxmlaytymjisx6il2tof0z/xtbC6QOtlWstPeMRtgAA3t

From: Mingshu Liu <26031212613@stu.xidian.edu.cn>

virtnet_config_changed_work() treats VIRTIO_NET_S_ANNOUNCE as a request
to send gratuitous packets and to acknowledge the request on the
control virtqueue. The acknowledgment is sent through
virtnet_ack_link_announce(), which calls virtnet_send_command(). That
path hits BUG_ON(!VIRTIO_NET_F_CTRL_VQ) when the control virtqueue was
not negotiated.

The driver already rejects a device that offers
VIRTIO_NET_F_GUEST_ANNOUNCE without VIRTIO_NET_F_CTRL_VQ. It does not
check the feature before acting on the status bit. A device that
offers VIRTIO_NET_F_STATUS, does not offer GUEST_ANNOUNCE or CTRL_VQ,
and sets VIRTIO_NET_S_ANNOUNCE in config space therefore reaches
virtnet_send_command() and oopses. The same path is present on
mainline.

One observed configuration is a device with MAC, MRG_RXBUF, STATUS and
GUEST_CSUM, and with status set to 0xaa. That value has
VIRTIO_NET_S_ANNOUNCE set. On mainline the failing path is
virtnet_config_changed_work() -> virtnet_ack_link_announce() ->
virtnet_send_command() -> virtnet_send_command_reply(), which hits
BUG_ON(!VIRTIO_NET_F_CTRL_VQ).

The BUG_ON executes ud2 and oopses in the events workqueue running
virtnet_config_changed_work(). This happens while the guest is
bringing the interface up. A malicious device can therefore oops the
guest, and panic it if panic_on_oops is set. This is a denial of
service.

The virtio specification allows the device to request an announcement
only after the driver has negotiated VIRTIO_NET_F_GUEST_ANNOUNCE, and
that feature depends on VIRTIO_NET_F_CTRL_VQ. Ignore the status bit
unless GUEST_ANNOUNCE was negotiated. Link status continues to be
handled as before.

Fixes: 586d17c5a01b ("virtio-net: send gratuitous packets when needed")
Cc: Bin Yu <byu@xidian.edu.cn>
Cc: stable@vger.kernel.org
Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
---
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

