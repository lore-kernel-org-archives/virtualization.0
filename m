Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084429;
	b=X1gUiPUG8I6j/nqjPAC5EnpTfAp2Y1qJYxkgKTKAOFaL/um2jQ4XdhbapUOetDK8W8YT
	 mv8mJSpRPtM8fM0xeZPhuRV69T2iyfEqtZOiEITDfQ0Sd5FcGbzg0/bADdxw/R+6PO/LF
	 75YW/6+NCuE8H4y6+BnwZNzflHZ54bnLVqUw+GAtRM/UkAr1UZzJ94LEd5YbCvbVgC5x7
	 yhUFa0IMzFKmZfcVEXW8ONDuS2YVEr9hIMwf30qov0SIR6k/XAa8xBGZVcs/u9UrMgYmI
	 tmxoLgzyUBJj9ZniNHXyxOSh+fywekcR9X8xv/x0yMQWYkb6t2Tj6u2TUi83+DbszGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084429;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A3U69c6FHx+piED4/hVW4881RjW6GDgMCF6ZfcJaDFs=;
	b=CvmrSuRA55HrdpRGk+2qnqug4Hp4cm2Ekx59UEuGf4VbrG6g06R5zAICZdeUhPh7IjLV
	 RD8QT2IhdF3KbIGLSV8JFDaLpSvFX029x2VE2VnzZXk9z998+vZtIOjpl/Lv8nPVkRzPj
	 Tmryy8H68CUmR7Jm/PGWwwcWRg//r3X6Cy6hk8Yn1SL8P/KUU54k1DJXUxdNGYbvkMKYT
	 zM5zq+Nq8woOIN1YnnGdgqrFuuqFifEcPwqmpPrSZUDxEDbOozxSdRJVVf8k8i4epWFVg
	 ir6QOwiOaK9OlDOZ4BjcDQPfZmmPX9IAbmXrqQ6qd9TbQsd0DwXy+pFfFsqwj2vaxVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Cimxwwhb;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 424B6606A32C
	for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 14:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 424B6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=Cimxwwhb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=Cimxwwhb25qEoLlcPIpt909anqBIn2VfFhZS9aIVqfFfxdfVtrGbz4XxE+11Ri9P/tEVCqWzetY7M
	 biQauesbsgrvFOU8+m2hv26WrHi0DcAdLEL0JBWgJANDf2pAjGhG8amXmSBiCeiVZUvOpP0r32Z0MH
	 QfToErIWq+/TaQUc=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b1d5501acd-8dfd6;
	Sat, 12 Dec 2026 22:06:57 +0800 (CST)
X-RM-TRANSID:2ee86b1d5501acd-8dfd6
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b1d54f1c17-de731;
	Sat, 12 Dec 2026 22:06:57 +0800 (CST)
X-RM-TRANSID:2ee96b1d54f1c17-de731
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2 2/3] virtio_net: restore the VLAN filter table on resume
Date: Sat, 12 Dec 2026 06:06:40 -0800
Message-ID: <20261212140643.47640-3-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com>
References: <20261212140643.47640-1-yanhaishuang@cmss.chinamobile.com>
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

Suspend resets the device, which empties its VLAN filter table, and
virtnet_restore() doesn't add the VLAN IDs again, so the device drops
tagged packets once promiscuous mode is off.

Push the 802.1Q VLAN IDs again with vlan_get_rx_ctag_filter_info().
It needs the device present, so attach it before dropping RTNL; this
also stops a VLAN deleted right after resume from staying in the table.

Found by code review and reproduced in QEMU: after an s2idle cycle, ARP
on VLAN 100 got no reply. With the fix all are answered, also with eth0
down during suspend and with S3 and hibernation, and an 802.1ad VLAN is
not added. The virtio_net selftest passes.

Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to support S4")
Cc: stable@vger.kernel.org
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/net/virtio_net.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index cb336f9cc5b3..fea8ce256eed 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5826,16 +5826,23 @@ static int virtnet_restore_up(struct virtio_device *vdev)
 
 	virtnet_send_mac_address(vi, vi->dev->dev_addr);
 
-	if (netif_running(vi->dev))
+	if (netif_running(vi->dev)) {
 		err = virtnet_open(vi->dev);
-	rtnl_unlock();
-	if (err)
-		goto err_destroy_pools;
+		if (err) {
+			rtnl_unlock();
+			goto err_destroy_pools;
+		}
+	}
 
 	netif_tx_lock_bh(vi->dev);
 	netif_device_attach(vi->dev);
 	netif_tx_unlock_bh(vi->dev);
 
+	/* Needs netif_device_present(), so do it after attaching */
+	if (vlan_get_rx_ctag_filter_info(vi->dev))
+		netdev_warn(vi->dev, "Failed to restore VLAN filters\n");
+	rtnl_unlock();
+
 	enable_rx_mode_work(vi);
 	return 0;
 
-- 
2.43.0



