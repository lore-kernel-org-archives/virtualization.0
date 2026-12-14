Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269782;
	b=eI0zIkMkEX6J8iS9g12Ojvarkbx5sKpuo621gpbQ6KJrVe2N48dKcZtI34MC245pIzr9
	 4eYAQt/4Mdetk0BnGwByUUypFtd1N2IAkrAFHCNbtyLaADoUuec1KDI+6ZH1kk7nqZKkE
	 6WF/ZTVDs0PsMDKZkOjt1NUSB5dR5PJQ8fLpVQZ2+kEjbHjTU2uP0BMyG80KzQMEEACeW
	 qRyY6c0/e2LYhZKHKDMvd8HM024vDi/AYM0vCn2J/esc/KFsI+eECrZIG6b7C/KKEl6JH
	 Qj9svFwJR7N6AKlFsYOVyiNBWwcCleS0/z0wbrEFU4B0EGTp+60a2iyPgc95nBFALXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269782;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7ZO7BaTeFfdgzWC/jFRX25r5XBJPfKUS294teyG8SQg=;
	b=BFI5fPXB2uQEi1awUOVoNacNpycTn/BD7lKImJJWdziJza3elucR8VtBvZNI44ND8Mjf
	 Y8DAC4KecSf8/IQcN6YFdlTbVKcH+PfKlGiN88NGVQFgZXy/B6Yu7aCV7XZw2dH+NtRSr
	 QFqvVsOtd5bk0H1tWEG4fkzaPA1iGIuUNFX+dthvY1xwXSlWSkoWdb781Yzcqc/t5xxgG
	 9sVt0czDh2myOD/AtCz5gZdcB9eUK0BXtumyw1hJr4QO64ALilTBL7D4/W7kG0CMdYfnp
	 u4f2J2TVXo7NLZBu153BujNaAqC/qKPP7qI4ePC7K6/+3nGCk03EaUUXPG+D7+p+bcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APnbiySW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680EC606A33B;
	Mon, 14 Dec 2026 17:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APnbiySW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797269782;
	b=XNDzqyiURo1zTLjUxHNc2N3p/EtI7XVCWpxJZBs+QGhM/NgdBe+O96cSv8TEeiMAxdNU
	 ezdRv6enbD2/k8MJvzag17rRwZ+6WL2DhSo+Zu1Vq3umAcscHvG/NBas1vvpPEFwfted2
	 hqox0ej8X9OaXvBIgHExLx6/5uGdDdxMN2DsWqy8AouELNpZRPU9BARLLbEikHMTJ8FHX
	 wRjVQrIyXVkfsObq34WHS2JfNyojIsZ89HiXaI3tejPPdBOWv3A86ksb0Hw9jz1LQI0m5
	 ZcKWAW+xSMKjbfeAIukpydClC0JndNKap4c6NDxbvN7LVMX6+xVaF8yaf3UDls6sVEw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797269782;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7ZO7BaTeFfdgzWC/jFRX25r5XBJPfKUS294teyG8SQg=;
	b=upqdOEc3bT8LtybezpNyrtKCg5+iI9ZYOT+XhfQ1FBVoupzJyFXi7M15LACqV09ktNyp
	 ZvEAagW2Ue9DNdF5pIVVj3Ej2GSKlQls4EaZ6u8Nr9Er+PoNWjISGg60uupCEj5NYazAz
	 XTtyVDcJWLpfPC0ZtvyLLkzGD+D69aG+CeSOAx9FT34KqVQhqTSngi9DScgGO350i6EAg
	 kKMK1TWU+E0WwzTEhahkT8a/rifWKaewY0oJwTGaI1qpMU8+4NJ79gjM8k+mbE6E4VNXW
	 I+poTjKimWsaYe0GOgPc786DwN1LTTHFyN5BU7g/hZ1iNGiq7OuawbY5efJ1VWCrYKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32E021F01567;
	Mon, 14 Dec 2026 17:36:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269782;
	bh=7ZO7BaTeFfdgzWC/jFRX25r5XBJPfKUS294teyG8SQg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=APnbiySW6f8vwDhRY4QCtnIL/F8M/mkvkv20gptN3yccc+Mtfx59w5X7aOw+Ipvto
	 yl7+kH1o4uP1KlG8MAz3tB3chTq8/94f0sEGSi17w6VS3Bt9yzmTHso0V94sVmsbRV
	 Z7u3G9qAVwWQ+duqPp1W2BAMvz9ESjADSZ7oxama/YzrMelEoBorEl+b6ZC/YcAkqM
	 q6eG1Lvay6TSJdpco7R2u9DPRtXg2NquHzJuH7eAr+AANBJ0OwV0lna+e0tzpQ79aQ
	 8p8uhOJ1i7P4C3lnAD2sAn7KP6L3igNPMKMXGb1FTouHx0QpOwZ0RcHiv1WdlsX+04
	 TOZSgwn5MGjWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B1B1D53CA9;
	Mon, 14 Dec 2026 17:36:20 +0000 (UTC)
From: Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 00:36:02 +0700
Subject: [PATCH net v3 3/4] vhost/vsock: charge the TX worker's allocations
 to the owner in kthread mode
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-vsock-l2-v3-3-5baf349c006b@gmail.com>
References: <20261215-vsock-l2-v3-0-5baf349c006b@gmail.com>
In-Reply-To: <20261215-vsock-l2-v3-0-5baf349c006b@gmail.com>
To: Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: Claudio Imbrenda <imbrenda@linux.ibm.com>, Cindy Lu <lulu@redhat.com>, 
 virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org, 
 Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797269778; l=2753;
 i=thamrinjonathan@gmail.com; s=20261102; h=from:subject:message-id;
 bh=M6lkfqi83e8ANIb15voVDXiAr7qMBOCY7BwS+nw9Abk=;
 b=AaG7EdL+t17XaXDgTcwyspejasrCokY6q3p8MlqlLLOlI6UDtW2nWWYA+PqbrFCLqdaSuPTiv
 2q/PghplPfvD4b199a0kv4oH9Q8n6o378rntfEu1AexntxC8387N9VK
X-Developer-Key: i=thamrinjonathan@gmail.com; a=ed25519;
 pk=mr0q5PZVaUIrv8WvTxIfK7QVcAiRSYI8hOByBQL1ZRo=
X-Endpoint-Received: by B4 Relay for thamrinjonathan@gmail.com/20261102
 with auth_id=1383
X-Original-From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
Reply-To: thamrinjonathan@gmail.com
Content-Transfer-Encoding: 7bit

From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

When the vhost device owner disables fork_owner with
VHOST_SET_FORK_FROM_OWNER (CONFIG_VHOST_ENABLE_FORK_OWNER_CONTROL), the
worker is a kthread that only borrows the owner's mm. Kernel threads
have no objcg, so __GFP_ACCOUNT allocations made by the worker are not
charged to any memcg. In the default vhost_task mode the worker is a
thread of the owner and is charged like the owner.

In vhost_vsock_handle_tx_kick(), when running in a kthread, take the
owner's memcg from its mm and make it the active memcg for the duration
of the handler, so allocations made while delivering guest packets
(the skbs charged by the next patch, and receive queue collapse) are
charged the same way in both modes.

Tested with a program that drives /dev/vhost-vsock as the guest, with
fork_owner disabled: without this patch, 512 MB stayed queued on a host
socket while memory.current of the owner's memcg stayed at 2 MB. With
the series applied, memory.current follows the queue up to memory.max,
as in vhost_task mode.

Fixes: 7d9896e9f6d0 ("vhost: Reintroduce kthread API and add mode selection")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
---
 drivers/vhost/vsock.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 88a310390eb0a..9948cd2314c7a 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -15,6 +15,8 @@
 #include <linux/virtio_vsock.h>
 #include <linux/vhost.h>
 #include <linux/hashtable.h>
+#include <linux/memcontrol.h>
+#include <linux/sched/mm.h>
 
 #include <net/af_vsock.h>
 #include "vhost.h"
@@ -522,9 +524,21 @@ static void vhost_vsock_handle_tx_kick(struct vhost_work *work)
 						 dev);
 	int head, pkts = 0, total_len = 0;
 	unsigned int out, in;
+	struct mem_cgroup *memcg = NULL, *old_memcg = NULL;
+	bool kthread = current->flags & PF_KTHREAD;
 	struct sk_buff *skb;
 	bool added = false;
 
+	/* A kthread worker (fork_owner disabled) has no memcg of its own, so
+	 * charge the device owner explicitly, as the vhost_task worker is
+	 * charged implicitly. This covers the skbs allocated here and any
+	 * receive-queue collapse done while delivering them.
+	 */
+	if (kthread) {
+		memcg = get_mem_cgroup_from_mm(vsock->dev.mm);
+		old_memcg = set_active_memcg(memcg);
+	}
+
 	mutex_lock(&vq->mutex);
 
 	if (!vhost_vq_get_backend(vq))
@@ -590,6 +604,11 @@ static void vhost_vsock_handle_tx_kick(struct vhost_work *work)
 
 out:
 	mutex_unlock(&vq->mutex);
+
+	if (kthread) {
+		set_active_memcg(old_memcg);
+		mem_cgroup_put(memcg);
+	}
 }
 
 static void vhost_vsock_handle_rx_kick(struct vhost_work *work)

-- 
2.56.0


