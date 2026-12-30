Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613413;
	b=TKiDIVeyy/P9zXcvh1V+dNkMMpjnjcyjAN2kcpOYpEuEGKxEOu40kjhpA2/KOnMEcnge
	 uaKuXy9iYWtPQViDEISg/VDO3IIZFdvnU+RGpgUWQkFtO9qXYfarx9RoRWAxIl3KUSUMd
	 ZVeSvoKUS34pSQw1PXwPYwsTqLAU7eek0bGQWbtMq6J3l2+WrDHgACzVM4kxMz10EBz6d
	 wxVqlQBq1bRZiSkxWn73P4tVym7itcI4UJw1H2KBgbyVVeLhU4W4cTsE3Yb/KDafObD1w
	 1OWSt24rSnKlrHJSmG1SkSGLtIrKk49IMCCUkauLAuZflC2tc3Q5bWrZcYaF/vEN8aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613413;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XtVtoS3/4rpkxa5Kz/E71MVgNfd2yXsVpf/3DtTPkPU=;
	b=Db5bdk8cvvWOulzOEqgyl7aMNXcqcmnuu2o3WCnH5FGRg82ot6TfhEEDwV0LpduKWG1p
	 LwApSS1qbeOvmHGz0blLkkMBr5HSHOvyuJgZYVCnJNBqlG7SddjpW/ZvoNJEaEAkFmQxC
	 XffcTBW0t0Jb6i2yAA0KJKrt0PEmvYa0IUdD721Ueip5edThPLEIc2aQhwd0WC5HeAVx9
	 4QOPKPk6tXj6uGnMhbQxy3QbNrB/cXSxQRm9X1HgK8f30f9CrIGdHmXnYD+Belg+bEJUB
	 UKfazJ6Va+35s10WM8NZZbYyF8MdG5Y9qGaYbZgctRbtwhLlf8W9o6fZ/kCcIps92Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OrxfECI4;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0AC606A31F
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 06:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OrxfECI4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Xt
	VtoS3/4rpkxa5Kz/E71MVgNfd2yXsVpf/3DtTPkPU=; b=OrxfECI4dRc0uA43MW
	Mx7hMv9QFeyaVUK2/flutE0t6rTdYZ6ALNILDzNqTvKsCtwZn7JMSzYFZDff0gA2
	wBlSOnD8E+pACWzSEFpan9TSOBfQiECuOOcsFoye5Esv22SzqZlfKy5yHb7fCZg2
	TJwSffyXjBYXFgf9q8GBwKiIg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wBXNhKHqTRrPhJKSQ--.62691S2;
	Wed, 30 Dec 2026 14:49:44 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Tal Gilboa <talgi@nvidia.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev
Subject: [PATCH net] net: dim: clear dev->irq_moder and free after unregister_netdev
Date: Wed, 30 Dec 2026 14:49:42 +0800
Message-ID: <20261230064942.2565771-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wBXNhKHqTRrPhJKSQ--.62691S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCw4furyUKFWDZw1xJr17trb_yoW5CryUpF
	W5Gan8tr1kJr90gFZ7GFykJFy2qrWkG3WxuryUW343WFZIyrZ0vryjvry2q34avrs5Ar4U
	Kr48Aw4IqFyq9F7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbAwsUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Ql0xGs0qYkhsAAA36

net_dim_free_irq_moder() frees dev->irq_moder without clearing it.
net_dim_init_irq_moder() also leaves the pointer dangling on -ENOMEM.

virtnet_remove() calls virtnet_free_irq_moder() before
unregister_netdev(). After RTNL drops and before virtnet_close() runs,
an RX DIM worker or ethtool coalesce request can read the freed
dev->irq_moder or a NULL rx_profile, causing a use-after-free.

Clear dev->irq_moder on both paths and free moder via
kfree_rcu_mightsleep() under RTNL. Move virtnet_free_irq_moder() after
unregister_netdev() so ethtool access stops and RX DIM workers finish
before the struct goes away.

Found by LLM-assisted static analysis. Tested in QEMU on virtio-net-pci
with ethtool coalesce updates racing unbind/bind (KASAN and
PROVE_LOCKING, 0 warnings). Not tested on real hardware.

Fixes: f750dfe825b9 ("ethtool: provide customized dim profile management")
Fixes: dcb67f6a9ead ("virtio-net: support dim profile fine-tuning")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/net/virtio_net.c |  4 ++--
 lib/dim/net_dim.c        | 15 +++++++++------
 2 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index ed20e76fbc4c..f042f40f0932 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -7216,10 +7216,10 @@ static void virtnet_remove(struct virtio_device *vdev)
 	flush_work(&vi->config_work);
 	disable_rx_mode_work(vi);
 
-	virtnet_free_irq_moder(vi);
-
 	unregister_netdev(vi->dev);
 
+	virtnet_free_irq_moder(vi);
+
 	net_failover_destroy(vi->failover);
 
 	remove_vq_common(vi);
diff --git a/lib/dim/net_dim.c b/lib/dim/net_dim.c
index d8d4f6553559..3ac4ab825901 100644
--- a/lib/dim/net_dim.c
+++ b/lib/dim/net_dim.c
@@ -140,6 +140,7 @@ int net_dim_init_irq_moder(struct net_device *dev, u8 profile_flags,
 free_rxp:
 	kfree(rxp);
 free_moder:
+	dev->irq_moder = NULL;
 	kfree(moder);
 	return -ENOMEM;
 }
@@ -148,20 +149,22 @@ EXPORT_SYMBOL(net_dim_init_irq_moder);
 /* RTNL lock is held. */
 void net_dim_free_irq_moder(struct net_device *dev)
 {
+	struct dim_irq_moder *moder = dev->irq_moder;
 	struct dim_cq_moder *rxp, *txp;
 
-	if (!dev->irq_moder)
+	if (!moder)
 		return;
 
-	rxp = rtnl_dereference(dev->irq_moder->rx_profile);
-	txp = rtnl_dereference(dev->irq_moder->tx_profile);
+	rxp = rtnl_dereference(moder->rx_profile);
+	txp = rtnl_dereference(moder->tx_profile);
 
-	rcu_assign_pointer(dev->irq_moder->rx_profile, NULL);
-	rcu_assign_pointer(dev->irq_moder->tx_profile, NULL);
+	rcu_assign_pointer(moder->rx_profile, NULL);
+	rcu_assign_pointer(moder->tx_profile, NULL);
+	WRITE_ONCE(dev->irq_moder, NULL);
 
 	kfree_rcu(rxp, rcu);
 	kfree_rcu(txp, rcu);
-	kfree(dev->irq_moder);
+	kfree_rcu_mightsleep(moder);
 }
 EXPORT_SYMBOL(net_dim_free_irq_moder);
 

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

