Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920510;
	b=oWJkS3v02PzIOMDvVYldZ6vEo6CsFdxXC9yWemqX4Plb3WHenBl+HXLFikrm9i3gS+m0
	 r/DHlOJzYL/Jm2swjZHBVnP+/yB2r89NFsFlNjypMlHnG3kB48BzktOf2sXK+zFvOnesF
	 1eO48tdx3CGI5jBdIp411wgw/w90eUto1pXLVwEZwhEY7AwH/5CuAo50C0WAn5fhXRrg0
	 CYpT+lfcw1cRGGD3gZvWqAzlgj1ZszpFI8twVujusRelh0XTcifzRlAzoQOp4THD52zk/
	 qKattPAUUKRYU8yFwFrjk1lrMGd1gOG0CdEmy7AZva1wnL/VjxeE6SHHdnnmpYyhwMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920510;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Skv7skSHBXqxE/UtQuv4tmDyuGvrfVsSwwaWzvrFB1g=;
	b=pMTBSn4kYTmRqTXl8/FhruWOJXMoUk4gqA2TFTpsvZuf7JhQc8OpqwYlLqtjTDxuEn0c
	 GJpIgqtsLZCB1PyT/3wffFh3D/8N4PjoCECzLBxvdQpjUkKlO1HCstmwuAAlaQFjAHcF0
	 AfMH7kejgDmHxZx1CuD/1k61/uUxatOlhMJzsU9vHc14g31QSXWS6UF0i9OYAS9ODR/kp
	 iPTXXY1dNM+tL9ytX726re9X4zUAuTJ2Z9BJDt1cDLWuU5MAORyi/HWDhI88cXyNqV9Ip
	 XZbzDCvEvtLewnJxWNa2krdnJlL256IphKYDvZoXWzsP4bnLxBfMuzwrPNUuOl9BgCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=nTVLjtfU;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A070606A323
	for <virtualization@lists.linux.dev>; Sun, 29 Nov 2026 02:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A070606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=nTVLjtfU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=nTVLjtfUMyAEudh4SZnfzGgDip6FXbk1UryZ47XWJ+G+2vCfVk3p+nHCLShAFKNDU0WPmIVe/VwTq
	 XDf672vxihctl0/B6UwHJy/cEiKG86zac0x9U33CZvG0HRNBlCfbvyh6KgTboSSSQFUPQZ24kIuzll
	 oaTAEywjtCETINHg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b0b92719eb-0f684;
	Sun, 29 Nov 2026 10:48:19 +0800 (CST)
X-RM-TRANSID:2ee86b0b92719eb-0f684
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr06-12006 (RichMail) with SMTP id 2ee66b0b925a6a4-c4830;
	Sun, 29 Nov 2026 10:48:19 +0800 (CST)
X-RM-TRANSID:2ee66b0b925a6a4-c4830
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Martin Karsten <mkarsten@uwaterloo.ca>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: update RX queue kobjects during device unregistration
Date: Sat, 28 Nov 2026 18:47:54 -0800
Message-ID: <20261129024754.9593-1-yanhaishuang@cmss.chinamobile.com>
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

When unregister_netdevice_many_notify() sets NETREG_UNREGISTERING and
calls dev_xdp_uninstall(), a driver that shrinks real_num_rx_queues
(such as virtio_net) hits netif_set_real_num_rx_queues(). Because it
only checks NETREG_REGISTERED, it skips net_rx_queue_update_kobjects()
while still lowering dev->real_num_rx_queues. remove_queue_kobjects()
then leaks the extra RX queue kobjects and their netdev references,
hanging unregister with "waiting for eth0 to become free. Usage count
= 2".

Update RX queue kobjects under NETREG_UNREGISTERING too, matching
netif_set_real_num_tx_queues() from
commit 5c56580b74e5 ("net: Adjust TX queue kobjects if number of queues
changes during unregister").

Found and verified by unbinding virtio_net with XDP attached in an
x86_64 KVM guest (KASAN + NET_DEV_REFCNT_TRACKER).

Fixes: bd0b2e7fe611 ("net: xdp: make the stack take care of the tear down")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
The root cause was analyzed with the help of an AI coding assistant.

Tested on x86_64 KVM (net e1055cbfd6eb, KASAN + NET_DEV_REFCNT_TRACKER):
- before: unbinding virtio_net with XDP hangs ("Usage count = 2");
- after: unbind with/without XDP and with AF_XDP socket on XDP queue
  all succeed cleanly; W=1 net/core/dev.o clean;
- not tested: other drivers, CONFIG_SYSFS=n, non-x86_64.

 net/core/dev.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index cd0796a1dbf..09047ae78da 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -3341,7 +3341,8 @@ int netif_set_real_num_rx_queues(struct net_device *dev, unsigned int rxq)
 	if (rxq < 1 || rxq > dev->num_rx_queues)
 		return -EINVAL;
 
-	if (dev->reg_state == NETREG_REGISTERED) {
+	if (dev->reg_state == NETREG_REGISTERED ||
+	    dev->reg_state == NETREG_UNREGISTERING) {
 		netdev_assert_locked_ops_compat(dev);
 
 		rc = net_rx_queue_update_kobjects(dev, dev->real_num_rx_queues,

base-commit: e1055cbfd6eb578417f3ce983cf44462e8465267
-- 
2.43.0



