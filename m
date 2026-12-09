Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803146;
	b=XyWINALfALqhRUZqV0CABR2ovdPhHlDWeBDSiqDHI7buXDwLYi6z9G/caSk6CkloqHRm
	 YAI3tkD3HDMF4g6/j2PNhh+FrDPDtxNmUCTQqZZRwgLqzmePQFEBbJavT04ItHpjnjf1L
	 I5WshtwG4qhaacPvhN6xL0DfDy/LPYwsyPHxtK5pnsSLBcTi1Yhpwffjgc1si6UFxvJal
	 xglycAiS3nU+D2g8rwQM0dM0etn2dJ4knnrQYE9OdDT3NwRB5jl1y0PD2gG+5NGV8urgS
	 8X2vO9cSfiGLxXPWu342wOZr1eA2TQfKyhzUvMvuLwpMzWJuxIg2/sauEK/2deN7jXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803146;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I+WitbiQhLnipCkgAX1/Ur7+NNRGIJMfCuzu33RMkI8=;
	b=XMa9imXwTwNurMbctBPf2yepG14xrBnpt6oNRLtTq4t2hcIsdK4hyjfELD90p+Xy7Adw
	 jj9X6wqsw8XLrqXwL6o3dEJTy3GI/DOsmOhvwKb6VTFi1IlP/P2hEmiBi9IkOGk4i4YEJ
	 pz8AMP191S/7sJd2tc656L0GFD0WG3Rf45A1jfoY+cGtBOIIEJgvSwTJxva2qPxQIgb/0
	 B0ixVd7/6gqccGwWekSjpviTbsA10w6+Iys2tkOZ4sOnCHJ3k0A+s9zeFB/XIE1j8NaMx
	 gfmwKbw6mngoXDvqfdTujnI9nLRcnNLzVo0a2Cn81vpZOjkQZKDexjdhgRvPrQQY/cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=r++D3dqv;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E31D606A32D
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 07:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E31D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=r++D3dqv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=r++D3dqvtETfPG4WtvEbZsMPjcoSgS+Ia49mSqBQ0UDmNKEXRatxyIlCxwVVtJ5Bk/15u7zcetDUT
	 0Fh9hXUGOrpeRQdZmgjMJVm92F1Dm38nSHpWg9w5q7hiK3XdeSl077Z/T87WUr8/kISev3cHCE0cl2
	 5bJO14NJKRENSQb8=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b190a3f670-6fa5f;
	Wed, 09 Dec 2026 15:58:55 +0800 (CST)
X-RM-TRANSID:2ee86b190a3f670-6fa5f
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b190a2fe0a-4df5d;
	Wed, 09 Dec 2026 15:58:55 +0800 (CST)
X-RM-TRANSID:2ee96b190a2fe0a-4df5d
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX packets like sendmsg()
Date: Tue,  8 Dec 2026 23:58:38 -0800
Message-ID: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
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

With unlimited sndbuf, handle_tx_copy() batches packets as XDP buffers.
A packet that vhost_net_build_xdp() rejects with -EINVAL or -EFAULT,
e.g. one with a bad virtio-net header, is then retried forever and the
TX queue stalls, while on the sendmsg() path tun rejects the same packet
and vhost drops it.

Drop it in the batch path too. -ENOMEM still falls back to the single
packet path.

Found by code review. Tested with a bad packet followed by a good one on
/dev/vhost-net: the queue stalled before, both packets complete after.

Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")
Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
v2:
- Drop patch 1, the oversized frame is now rejected in tun [1].
- Reword (Michael, Jiaming), add the missing \n (Jiaming), remove the
  vhost_tx_batch() call before the drop (Sashiko).

v1: https://lore.kernel.org/netdev/20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com/
[1] https://lore.kernel.org/netdev/20261208064041.21819-2-zhaogongyi@bytedance.com/

The issue was found with the help of an AI coding assistant.

 drivers/vhost/net.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 4b325e771645..438a0ef11a75 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -824,11 +824,10 @@ static void handle_tx_copy(struct vhost_net *net, struct socket *sock)
 			err = vhost_net_build_xdp(nvq, &msg.msg_iter);
 			if (!err) {
 				goto done;
-			} else if (unlikely(err != -ENOSPC)) {
-				vhost_tx_batch(net, nvq, sock, &msg);
-				vhost_discard_vq_desc(vq, 1, ndesc);
-				vhost_net_enable_vq(net, vq);
-				break;
+			} else if (unlikely(err != -ENOSPC && err != -ENOMEM)) {
+				/* Bad packet: drop it, as sendmsg() would. */
+				pr_debug("Fail to build XDP buff: err %d\n", err);
+				goto done;
 			}
 
 			if (nvq->batched_xdp) {

base-commit: d7125270506fc835861b11c289d2202fea9fc777
-- 
2.43.0



