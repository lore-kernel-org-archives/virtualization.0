Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707273;
	b=Sls9OfnWaA/jmctG0lNG0yi04ZNlIH3KtIpay2d7Cj0soWJSVlNmVzSvff+xx+jcD4pq
	 MVmPBYS93WOsQHRq95Z2DtOi4bcmEvZyByHDO8il0eNRke05t1FlHXcFE3nuvsPdhy9Z+
	 w72hU5UUif+YH02LtKRIP+xvtGSZ1oZt/eJFvsFOCGgmRpq43LfKDpXEZoEg0XnGyF7Lu
	 xftU2/a8gAehH1qA+UIfSQnQsWT0pG0Wrh3df84NFLEYukSDWMidzEtxQLddOQ0RHlSp2
	 Rq8KgkHbBRJl2qLIBYbLILRnveFIWWO717xjCHcs82K1E3bp+hmot5Bm2avRPNe3n3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707273;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Bn5mIqd10GpEx8mw91K9XKoRloC9KrCM7oCTCYrqTOc=;
	b=uLU5n5ny2U/swEZ57lBlBjs5fWgi8mDZ/xOokY/f/MBdhf+b//x4FN4ocm+w/VAhTqxf
	 3+s1kTh5B8qAUgGP+WV8E2hrqi3sxoxtQm6v9OmFzqULnMDoSl1tSeHQhj8oXnwC13GgO
	 dPpaR00vVAwmy8uJm3h5ifVqEz89DaDhajc7zIHdUAFd4ho2gZCyXpKhMi4mwyCJBEbHv
	 PMJMk+Fvq3jEcrKt7Xf8BiYDeiOyv5XCfpNU3c8qXnPH4feGG7BizCld/KR3pVnq9XYFu
	 fBggIS/pUnINYW7j+Lcfm3iEZ7DEsdF2bJtLGPBM+FhAIhV6u4pz7Kg371zCMVXC+8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ec2E2YgB;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BB2606A31F
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 08:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BB2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ec2E2YgB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Bn
	5mIqd10GpEx8mw91K9XKoRloC9KrCM7oCTCYrqTOc=; b=Ec2E2YgBBJEjYpWkqn
	RsGJAXMiyfwB2p+FxhiP/CuqdzYaFE2pX9QmNZzNCKUx2AhmxZctKV/J4IGmuZvJ
	cAxk74E5c+jYRXNjbymlpRlyhQF2FAX6tehI6IHcxG3vTN/SoazIGeovPKMeW2O2
	WTAB15L0EhHs+5fFkg69qwE58=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAHC5UxGDZrHg_UOw--.63872S2;
	Thu, 31 Dec 2026 16:54:10 +0800 (CST)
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
Subject: [PATCH net v2] net: dim: clear dev->irq_moder and free after unregister_netdev
Date: Thu, 31 Dec 2026 16:54:08 +0800
Message-ID: <20261231085408.2924370-1-zihengw03@163.com>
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
X-CM-TRANSID:QCgvCgAHC5UxGDZrHg_UOw--.63872S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCw4fur4kCF43Kw48uF47XFb_yoWrAF4kpa
	n8Gan5Jr48J3s0gFZ7GFy8JFy2q3y8G3WfuryUW347uFZIyrZYyryjvrW2qasFvrs5Aw4U
	Kr4rCws7Xa4q9F7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jbzV8UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hN6yms2GDMrXwAA3P

net_dim_free_irq_moder() frees dev->irq_moder without clearing it.
net_dim_init_irq_moder() also leaves the pointer dangling on -ENOMEM.

virtnet_remove() calls virtnet_free_irq_moder() before
unregister_netdev(). After RTNL drops and before virtnet_close() runs,
an RX DIM worker or ethtool coalesce request can read the freed
dev->irq_moder or a NULL rx_profile, causing a use-after-free.

Clear dev->irq_moder on both paths and document that callers must hold
RTNL on an unregistered netdev. Move virtnet_free_irq_moder() after
unregister_netdev() so ethtool access stops and RX DIM workers finish
before moder is freed.

Found by LLM-assisted static analysis; this issue has not been triggered
as a runtime crash. Tested in QEMU on virtio-net-pci with concurrent
ethtool coalesce updates and PCI unbind/bind (KASAN and PROVE_LOCKING
enabled, 0 warnings); not tested on physical hardware.

Fixes: f750dfe825b9 ("ethtool: provide customized dim profile management")
Fixes: dcb67f6a9ead ("virtio-net: support dim profile fine-tuning")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2:
 - Use plain dev->irq_moder = NULL and kfree(moder) instead of
   WRITE_ONCE() and kfree_rcu_mightsleep(), since dev->irq_moder is not
   RCU-protected (Sashiko AI review).
 - Document the RTNL and unregistered-netdev preconditions in
   include/linux/dim.h and lib/dim/net_dim.c.
 - Clarify static discovery and runtime testing status in the commit
   message (netdev-bot+sinfo).

v1: https://lore.kernel.org/r/20261230064942.2565771-1-zihengw03@163.com
 drivers/net/virtio_net.c |  4 ++--
 include/linux/dim.h      |  3 +++
 lib/dim/net_dim.c        | 17 ++++++++++-------
 3 files changed, 15 insertions(+), 9 deletions(-)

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
diff --git a/include/linux/dim.h b/include/linux/dim.h
index 06543fd40fcc..c96900ebc440 100644
--- a/include/linux/dim.h
+++ b/include/linux/dim.h
@@ -253,6 +253,9 @@ int net_dim_init_irq_moder(struct net_device *dev, u8 profile_flags,
 /**
  * net_dim_free_irq_moder - free fields for irq moderation
  * @dev: target network device
+ *
+ * Must be called under RTNL lock after unregister_netdev() or on a
+ * probe error path before register_netdev().
  */
 void net_dim_free_irq_moder(struct net_device *dev);
 
diff --git a/lib/dim/net_dim.c b/lib/dim/net_dim.c
index d8d4f6553559..29105081a954 100644
--- a/lib/dim/net_dim.c
+++ b/lib/dim/net_dim.c
@@ -140,28 +140,31 @@ int net_dim_init_irq_moder(struct net_device *dev, u8 profile_flags,
 free_rxp:
 	kfree(rxp);
 free_moder:
+	dev->irq_moder = NULL;
 	kfree(moder);
 	return -ENOMEM;
 }
 EXPORT_SYMBOL(net_dim_init_irq_moder);
 
-/* RTNL lock is held. */
+/* RTNL lock is held; @dev must not be registered. */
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
+	dev->irq_moder = NULL;
 
 	kfree_rcu(rxp, rcu);
 	kfree_rcu(txp, rcu);
-	kfree(dev->irq_moder);
+	kfree(moder);
 }
 EXPORT_SYMBOL(net_dim_free_irq_moder);
 

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

