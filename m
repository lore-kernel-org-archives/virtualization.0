Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563654;
	b=Lry+FUaaBCL4kA7oJ9FlLwismkNjGVBfzx+BW3np2jStG3s0vIRkwIm3fE05hbBAt91R
	 ZbvyWBhDA7fn+IgmaSqy4QPYyBYpFDG1Z0/XkWRoyvxL1Xv78ADZkrzhO8jIyE1QNzQjM
	 77Rr1v/PTzsBCxGzEjqVkesnxY5PBvuJQO3a7mRE1lyX8L0LYeQ3oCRfkRMKDEa6npKCz
	 vzyfTBB0M6F3N73l/O1RT8F6KBcmwZoCm09TRG6TjF9pA5n6df13DJBde38rgkwgbdWOE
	 5GIIjFs5ld2V7xFwHcMYdBQL6etw8DajJAe2ehxJGn5z4+J7O/oiMMmqrRXXFzMuWfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563654;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CLvIfYJLjcAVzB4z+/2IcJX0FRj8rzg+NCVrmAFPys4=;
	b=APJ7e39kciv7jesjy1VQ7WOW8eJ2CUDUZ9bza7A0hUIimOwycuwYZ7APm+ywzb9ZT2OS
	 RAaknDKsVSSw9DvhRAnv9XuIzRrKtISbZ93Hon8li9iaUByimPCSKsbJ5/gVHQRlXk9Xq
	 bJOu9WgnZKLq4urx8r3rPg1jOFBU8eRkwANdT1K3hYRjMjTszGKea4mLZI5X4AKSfNPBU
	 ENegnp/rz2wXP4sSDpNgH1jbyBOX6Y4ni4O+IZHyTTNfoorhtfgBj0Cd1PFV9B4nJESQ8
	 hzUhvL/+Uxhq14GcgDBSezUwOc/r6STXA2AMSJxawGJvATTm+5ozAHxGx2nIMMuHkyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=oMkC5LF3;
	arc=none smtp.remote-ip=111.22.67.135
Received: from cmccmta2.chinamobile.com (cmccmta2.chinamobile.com [111.22.67.135])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69CDA606A322
	for <virtualization@lists.linux.dev>; Sun,  6 Dec 2026 13:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69CDA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=oMkC5LF3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=oMkC5LF3DPWanNuY5OnEiFnDSi4VpU1ugsVzdBdEin+F/3dSbcZMVKzb2C40WK6jZVkOua8bbcJ70
	 6wvaive6f0HsHZ9iS+3X4Sh8d6Fgt8QEN+lffiPrJy47Z5Lj0HM1Tyg6DG9n2fS3Wk4bhmAXmNCvQ7
	 WrOoR4PZUg7jrIUE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app03-12003 (RichMail) with SMTP id 2ee36b1562bcca8-7d739;
	Sun, 06 Dec 2026 21:27:24 +0800 (CST)
X-RM-TRANSID:2ee36b1562bcca8-7d739
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from  (unknown[104.224.130.48])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b1562909ac-d7257;
	Sun, 06 Dec 2026 21:27:24 +0800 (CST)
X-RM-TRANSID:2ee46b1562909ac-d7257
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
Subject: [PATCH net 1/2] vhost_net: drop TX packets that tun cannot allocate
Date: Sun,  6 Dec 2026 05:26:35 -0800
Message-ID: <20261206132636.17250-2-yanhaishuang@cmss.chinamobile.com>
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

handle_tx_copy() and handle_tx_zerocopy() put the descriptor back and
re-enable polling when sendmsg() fails with -ENOMEM or -ENOBUFS. The
socket stays writable, so the worker retries the same descriptor at once.
If the failure persists, e.g. an 8MB frame that tun_alloc_skb() always
rejects with -ENOBUFS, the queue is stuck and the worker uses a full CPU.

Retry only on -EAGAIN, where the socket wakes us up when there is room,
and drop the packet otherwise.

Found while testing large GSO packets. Tested by queueing an 8MB frame
followed by a small one on /dev/vhost-net, with and without
experimental_zcopytx.

Fixes: dc9c9e72ff3b ("vhost_net: avoid tx queue stuck when sendmsg fails")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
 drivers/vhost/net.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 10ed2d55ff072..30ed1c8150c9a 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -848,7 +848,11 @@ static void handle_tx_copy(struct vhost_net *net, struct socket *sock)
 
 		err = sock->ops->sendmsg(sock, &msg, len);
 		if (unlikely(err < 0)) {
-			if (err == -EAGAIN || err == -ENOMEM || err == -ENOBUFS) {
+			/* Only a full sndbuf (-EAGAIN) gets a write_space
+			 * wakeup. Retrying anything else spins on the same
+			 * descriptor, so drop the packet instead.
+			 */
+			if (err == -EAGAIN) {
 				vhost_discard_vq_desc(vq, 1, ndesc);
 				vhost_net_enable_vq(net, vq);
 				break;
@@ -950,7 +954,8 @@ static void handle_tx_zerocopy(struct vhost_net *net, struct socket *sock)
 
 		err = sock->ops->sendmsg(sock, &msg, len);
 		if (unlikely(err < 0)) {
-			bool retry = err == -EAGAIN || err == -ENOMEM || err == -ENOBUFS;
+			/* See handle_tx_copy(). */
+			bool retry = err == -EAGAIN;
 
 			if (zcopy_used) {
 				if (vq->heads[ubuf->desc].len == VHOST_DMA_IN_PROGRESS)
-- 
2.43.0



