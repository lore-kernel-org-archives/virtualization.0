Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810799;
	b=fFYVitfIqzlGE1q5HdEMc0vAmbjginASO73b1bm9XpzmfOYAHccipC0JUvY++4yB9kTu
	 ZjSFr1HtjfFgbs9LUh7RhTtP+T9ZEPIdK2Kl3pFIXJL2aAJlk9faOULHv0Ap3DbJEKb2/
	 9snFO68k+ln/oNH5+7BiX1785g26y0c7Jlw/6JNtQC2A3qp0E3mvd635peYhMr9q/+vi1
	 +RHiyOXvA0JxdMVuaPWyKMjfH2UrnWZykSUCPUBaLruufyddTZwkYZHq32H0Q7oniLTCN
	 k0XjqceIxRv29DzY985MOWoofsIWpAAoEHn7mhrnOsQ/eQAxGc5kPMUREzkJQZ6gYyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6RBL1CqLoEQoqTLJph0OospU3UndQMl4f+FrbuR/dd0=;
	b=aoHJLKd2sw8bZX/q0hi6T+hlPWTu/1xCuPihOlZRCItmbtP1ACjIBcb8aMvTo2Bpbmtn
	 rjgocp+peum9V9gkLjR2Ad8qdTIW0SCnWyO9MFrceXvoVHCUIkGRX8pZTL9uF+J8nQV/1
	 CD79Wev1uiThOeoPmXlyAgBliYCRj6ccF5mgrpAMCgb9qRLpJC3VfjbFkjn01ZZLnAW0+
	 16X3BLOUyp7AySG1b8iqH5BKml5hThn6MERhCqC5qzg+7ObCZ2Q8AlOY07A71XtBoGABo
	 XS+3OkWUigaCguSRTE6OKd8BHTD2+OJ+eMLFiCKWsiM3++sXL95MmKa/v4VdIMZTqKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="h3qpp/wM";
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2E93606A683
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 13:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2E93606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3qpp/wM
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f775b08c86so47824155ad.0
        for <virtualization@lists.linux.dev>; Fri, 01 Jan 2027 05:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810798; x=1799415598; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6RBL1CqLoEQoqTLJph0OospU3UndQMl4f+FrbuR/dd0=;
        b=h3qpp/wMLd+qISVWbiIE55NrVVzCEBywXQqcV9XGGDM7TwADlOH3dQpi1TiMb8r0DD
         yv48ttin0xAabk3ecSvq+vWEafD2r+cjDboBCybVh8DbQ58BKhv+610gLzemKGIcumu1
         anP6AuoU2ZK+UxXnFdwW/ULfy5/TPlqCWXbhUPoAN5yP16K3gtW/S/gZ8vXboa5vOTqo
         /ifii0g+n4PEuUmeV2QyWMJ6zJ3Hs9k+oHGdgy4tqbqmxvIvw2djmMapyZtICcEVpHmL
         cLgKXxmK+xJ8qTJAoNbgkpv+HkDcVf12MC6VqRNH3Mq7LkfFl+p8h/JpYgAYLCmlXwbz
         gJHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810798; x=1799415598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6RBL1CqLoEQoqTLJph0OospU3UndQMl4f+FrbuR/dd0=;
        b=2c95lMQZpxvjwMKGRsBzn47nZZ+Bc7ItQqDa2LOYnJW6qPU87gkVbs7RZLREPnGsAb
         vfxCVVzlo6EIwPFlZwBKi2tLAkCnfrlu9UF8sLCS8Kt2VTZYBVSzXYRUoI0WUSARe90I
         okllFxE5hGXcbwtcls8n5dS+4R9zNNWG5vYLxwETVSWTpEwUmkR5Sa4xLNR+Jsyn3nrl
         t/54rUWDCdfnggdFFZuNzkgfDGT/I2kfj065SBKTXSU2+IlQ0CG4rEo14AA2i8TiBTAp
         T8xtGmnYzidPvSN2J+fOXfSuYFPz149fYpzr+6KHdPYZseSI/XP90NKTpOZLJoiKXA8l
         qCQQ==
X-Forwarded-Encrypted: i=1; AL+hErGhTFmWNYMFZ/Mu4/frT5LH4Xuh2Jom4q4ylS6YVMj46zrbyLA5qqSwNQla6zL2ApMAPjYfW2+2TU5vRaJ3YQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEYfBTD7fLNSEZcHYTqgG5lRsQ+1yin1zNFhZA+n5lwnMMMIe8q
	JnnXDlneZsqSFNkt//gQBG8tTiH38Rq+3ctNDycQ6FTYucb1MvGSHrIj
X-Gm-Gg: AZFdTZdpOICZ3gDEGt0ng2lWNU0CkQeEuWvHUie/gBgpC9WeffXqfEIJsClrli1eJQF
	hIiCZ62vZufA+ayGtDitLYWknZwlHXI9MHUxHyYxqQhQxb8iaqT51CmlQOLxezeiSDX6kdqO/fm
	llAEWFws6jNL5JZUWIRfcJNHN6zdkCWCdfQ5pZjN4FdCti8RuBqmVHbJm2fSSqefU9N8P2GXGFc
	l7NXzvDlNP0S1RKmtXso4oJ4HJHojyMcttpueuyhZiVUNGVMZgrUlP12PYWt0pKjwrHI7YFclwu
	rS8/EapjZQjWmH5tgkDncU6TKdulHOucGt9ikNWHy13MMjzFgfX461EKTP3O7sdBpl0JbHPxae4
	ZD5IaL4wdmXANFWPNPnEup98k1RVG0lx48v7bniwjhJEUDKzcZm4tKH+p2IA3FCty9LhYbZY2Lm
	msFPXkY/rHd2cW+XzRs/o+4MB/GjnBokpdwSKR5APKslEs18L2syhwY/BUspNgbKCHcLY6e6gWE
	CM6YpOGDdhPrQMQnjJSYLHjrxPs4y0mu1E6RL5SHVK4/7lSFm7BEU9B+FQZ/enJkvuvf8eHoOhN
	r+YFJEo9lAXeRIUisa6qzKYA77R5k6lAu3ngZ1ULmwmpcG8=
X-Received: by 2002:a17:903:2284:b0:2f7:3736:6c7b with SMTP id d9443c01a7336-2f772110c91mr242515675ad.7.1798810798105;
        Fri, 01 Jan 2027 05:39:58 -0800 (PST)
Received: from dbg-srv ([188.253.12.30])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm237252865ad.56.2027.01.01.05.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:39:57 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: Stefano Garzarella <sgarzare@osdev.it>,
	Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH net] vsock/virtio: set socket owner on collapsed RX skbs
Date: Fri,  1 Jan 2027 13:39:21 +0000
Message-ID: <20270101133921.45540-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

virtio_transport_recv_pkt() attaches every received skb to the target
socket with skb_set_owner_sk_safe() before queuing it on vvs->rx_queue.
When virtio_transport_collapse_rx_queue() merges small queued skbs into
a freshly allocated linear skb, however, it leaves new_skb->sk as NULL.

When the socket is attached to a BPF sockmap/sockhash with an SK_SKB
verdict program, sk_psock_verdict_data_ready() invokes
virtio_transport_read_skb(), which dequeues the collapsed skb and passes
it directly to sk_psock_verdict_recv(). The BPF program runs before
sk_psock_verdict_apply() calls skb_set_owner_r(), so skb->sk must already
be set by the transport.

bpf_convert_ctx_access() turns reads of ctx->family into instructions
that dereference skb->sk without a NULL check. A verdict program reading
this field on a collapsed skb therefore causes a kernel NULL pointer
dereference:

 BUG: kernel NULL pointer dereference, address: 0000000000000010
 RIP: 0010:bpf_prog_484684d8cbd6e0dc+0x10/0x28
 Call Trace:
  bpf_prog_run_pin_on_cpu
  sk_psock_verdict_recv
  virtio_transport_read_skb
  vsock_read_skb
  sk_psock_verdict_data_ready
  vsock_data_ready
  virtio_transport_recv_pkt
  vhost_vsock_handle_tx_kick

Attach the receiving socket to each collapsed skb with
skb_set_owner_sk_safe() so collapsed skbs preserve the same ownership
invariant as non-collapsed skbs on vvs->rx_queue.

Fixes: 2a12c05aef21 ("vsock/virtio: collapse receive queue under memory pressure")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
Hi Bobby, Stefano,

While looking into some follow-up optimizations, I came across your
discussion about skb ownership in [1].

I traced the receive path and reproduced the NULL pointer dereference
through /dev/vhost-vsock, using a BPF_SK_SKB_VERDICT program that reads
ctx->family. sk_psock_verdict_recv() runs the program before the
skb_set_owner_r() call, so reading ctx->family dereferences skb->sk
while it is still NULL.

This patch adds the skb_set_owner_sk_safe() call Bobby suggested.

[1] https://lore.kernel.org/all/20260626134823.206676-1-sgarzare@redhat.com/

 net/vmw_vsock/virtio_transport_common.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a4..6e477ad 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -483,6 +483,7 @@ virtio_transport_collapse_rx_queue(struct virtio_vsock_sock *vvs,
 				   u32 min_to_free)
 {
 	struct sk_buff *skb, *next_skb, *new_skb = NULL;
+	struct sock *sk = sk_vsock(vvs->vsk);
 	struct sk_buff_head new_queue;
 	u32 saved = 0;
 
@@ -541,6 +542,12 @@ virtio_transport_collapse_rx_queue(struct virtio_vsock_sock *vvs,
 			if (!new_skb)
 				break;
 
+			if (WARN_ON_ONCE(!skb_set_owner_sk_safe(new_skb, sk))) {
+				kfree_skb(new_skb);
+				new_skb = NULL;
+				break;
+			}
+
 			memcpy(virtio_vsock_hdr(new_skb), hdr,
 			       sizeof(struct virtio_vsock_hdr));
 			virtio_vsock_hdr(new_skb)->len = 0;
-- 
2.34.1
