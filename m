Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563662;
	b=mOb/bGohalx93VXPyIxcRARuUA5n55y9QpTpwaQNZjmR9Fz9Po3OU5Lvlcgp2wWjs+W9
	 OnlsB/26GfcUiSaWpZNPJPRONrXAt2MY8qzVchyyjRYX3Z76ixw7e4mvIICofwx6iar+a
	 QE8y10+azE1ditDm4RzyPj2oZaSqkm9ljpzPNIFz79/UbvfZN4TOgGfWsGwjrjrrV+v4F
	 HQJ01G+DoGyALN6xmG5bgMsNSMhSJlhKSLiaG7h/ELVxoZ50cH+kv5DCYtPCaVvzpHQSF
	 pJyeyJM+O/K7iiTq5qvFsPzeHhi1mu02DbqFUTfDJQc2HXT64OBl2zuH9GLsPD0paPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563662;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OlC8E+jCSbLTkb8xBarMXd4JCEOa1cL91Qem/fYVtOs=;
	b=dgCqSZtu+yu+YNd6+WKr8CFwjuR/kseY/Fr8beBDp4rXB+h+23ErTcZTLlN516xHSHZJ
	 VC6tYuRUVIY1Wrp2AmQKQ4301n/ucqQYa2NnINDOKt5vIc9I+UDoRdRsEf2F4eMasMKa1
	 mZ0BsnF2FTPcUu1VRt7spKOpX1IEX4YpUkON2pjhIhjQWTW6aS7U2lvWczwVeYaCOw4Cq
	 4fCfeZK13p77d9Tqv21MeVb0s/Y8GaQVPPZYnmHzANaS8I55qSuCtNgX7Elgf/C2lVuek
	 XHQpBT58EuF3x/BMaml/8CRmcAuq3It6XcEm5eJti2zaFtCi3nVtZ+EKOtOcrOJb+Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=IZndtGgS;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D86C606A332
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 13:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D86C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=IZndtGgS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=IZndtGgS7I4I/Vv6ufiIJQiE+iG/IM5xc2AL+7/1P9YoYDQ9m7W9k7bIurFiDnFIemV2dysXPBTlG
	 qGy72EkGnDC+UHHd7T63FsuOLydERIpUyD6Gm8E/X6vUiXC8yPGQoXYSWv+RmpX5ylSADCdviJCzrw
	 qrvfGgl5YuOSiSlE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b1562c9e52-b7300;
	Sun, 06 Dec 2026 21:27:38 +0800 (CST)
X-RM-TRANSID:2ee96b1562c9e52-b7300
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b1562909ac-d7268;
	Sun, 06 Dec 2026 21:27:38 +0800 (CST)
X-RM-TRANSID:2ee46b1562909ac-d7268
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>
Cc: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/2] vhost_net: drop TX packets with a bad header in the XDP batch path
Date: Sun,  6 Dec 2026 05:26:36 -0800
Message-ID: <20261206132636.17250-3-yanhaishuang@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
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

When vhost_net_build_xdp() fails with anything but -ENOSPC,
handle_tx_copy() puts the descriptor back and the worker retries the
same packet at once. For -EINVAL (csum_start beyond the packet) this
never ends: one bad packet stops the queue and the worker uses a full
CPU.

Drop the packet on -EINVAL and -EFAULT, as the non-batched path does.
On -ENOMEM nothing has been copied yet, so send it as a single packet.

Found by code review. Tested by queueing a bad packet followed by a good
one on /dev/vhost-net for each error (-EINVAL, -EFAULT, injected
-ENOMEM): before, the queue is stuck; after, both packets complete.

Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/vhost/net.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 30ed1c8150c9a..107ee354ef90b 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -824,11 +824,11 @@ static void handle_tx_copy(struct vhost_net *net, struct socket *sock)
 			err = vhost_net_build_xdp(nvq, &msg.msg_iter);
 			if (!err) {
 				goto done;
-			} else if (unlikely(err != -ENOSPC)) {
+			} else if (unlikely(err != -ENOSPC && err != -ENOMEM)) {
+				/* Bad packet, retrying can't help: drop it. */
 				vhost_tx_batch(net, nvq, sock, &msg);
-				vhost_discard_vq_desc(vq, 1, ndesc);
-				vhost_net_enable_vq(net, vq);
-				break;
+				pr_debug("Fail to build XDP buff: err %d", err);
+				goto done;
 			}
 
 			if (nvq->batched_xdp) {
-- 
2.43.0



