Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315607;
	b=PIk4nrbX97hr+3JFOcVyehwqDWnN/UimFNMFA+o3qWeWIOmZbMxsOC/QwTrgO/F1P0aN
	 gIsTaXJSF4P0OTb1fQKc1k5ELy/nkRI2+InXisx/lRpgJPUns0t4Du2DG4vj7vC4BlCmU
	 VE6s7fnBJsTJv4c3wlxFQRmnbt91MnkPkM7sEpZ47bVsno6lPTLx4dYSQZE+nYc8LGydZ
	 z+P7+J3NJN3ee8wZqz6DjzTYGTLwxiqqgyqjNfEhfgwO0SCzIoIG5ZhZm46jM41erkOao
	 UHCz+Jea9+dQzgUfiMe71qQM0VeLNNYE4Inkk7UCQiWX+FXF+1xFafdW6E5w4yqYw5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315607;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7PwB3RjX+7iUI9QI5hIJgEtQgUDtLy30GLw3gQD8keg=;
	b=ekAHIuWgTRdkfNxfWS5mKxHcX5HgtVL+OyovA282834WX0g3rGBRX246/jT9x2Ut8Drp
	 /iEDXOIlXkVxCC2XxZ4p9DDAoXflGxAJPcBIthejzlVJx7jBNmE0poN2QXmEpFXIAu92m
	 kY1QQVD3mIDAi31QsR+q7T28zVuSnelLOaZWwAc0wJTKnKWZ0jb+Ea+ZZTqcPT48wXtda
	 E0QfSoDI7742hgjwbYwmqIB5vkrB+m8Wrll1PW5Jsuk4ISaVhdCUr4LNOQ93S9roXrxTl
	 hwwaV8lil9PaUmHzTVSCyheY6/PmaD00EwdQQ3SWeE3AxHfJ3W3KEmqZ7CL4gXKm+ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b="V/L+A/hH";
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D36B606A69F;
	Thu,  3 Dec 2026 16:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D36B606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=V/L+A/hH
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9k6-00192Z-Dr; Thu, 03 Dec 2026 17:33:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=7PwB3RjX+7iUI9QI5hIJgEtQgUDtLy30GLw3gQD8keg=; b=V/L+A/hHZtlSaGbJB0XDHaZdgI
	0EEXIWj8MHOw5w8Mkj7KlhEMhZOr9jpKpbBP/Fp6S3h/NIENua6lEbVWXkPB/SQ7bnRH3JCWBFod+
	LGNJLAMfL80RPjOhQgVkcAo2/4Vt0DGAr6zp1U77NbTsfyc22QqSBzuIb2OXv9jWyvnGUCu/TzgZB
	wSZqJrc/Fz6TfPcG8U3Czdzj2iDLzSJuV7nQNcSazGKiM8fB+6vr/AvmwxwN/jKNxLfJLhdU9/TE7
	TvuMiag/aznHlM5sVicDj7tUclsfSs9+vCJsz2slA0BGd1+82VhdltQCkMYNuX2GgR3EJb4mp2yjh
	QwvAG0dA==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9jv-0001u3-Ro; Thu, 03 Dec 2026 17:32:59 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xZ9je-000rIn-GT;
	Thu, 03 Dec 2026 17:32:42 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Thu, 03 Dec 2026 17:32:18 +0100
Subject: [PATCH net-next RFC 2/5] vsock/virtio: constify virtio_transport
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vsock-constify-transports-v1-2-ed0c08ca9e0c@rbox.co>
References: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
In-Reply-To: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
To: Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Bryan Tan <bryan-bt.tan@broadcom.com>, 
 Vishnu Dasa <vishnu.dasa@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hyperv@vger.kernel.org, Michal Luczaj <mhal@rbox.co>
X-Mailer: b4 0.15.2

Struct is never modified. Add `const` qualifier, let it be moved to
read-only section.

No functional change intended.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
 include/net/af_vsock.h           | 2 +-
 net/vmw_vsock/af_vsock.c         | 2 +-
 net/vmw_vsock/virtio_transport.c | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
index 3e28865578eb..0ddcf2325ba5 100644
--- a/include/net/af_vsock.h
+++ b/include/net/af_vsock.h
@@ -234,7 +234,7 @@ bool vsock_check_source(const struct vsock_sock *vsk,
 			const struct vsock_transport *transport,
 			const struct sockaddr_vm *src);
 void vsock_remove_sock(struct vsock_sock *vsk);
-void vsock_for_each_connected_socket(struct vsock_transport *transport,
+void vsock_for_each_connected_socket(const struct vsock_transport *transport,
 				     void (*fn)(struct sock *sk));
 int vsock_assign_transport(struct vsock_sock *vsk, struct vsock_sock *psk);
 bool vsock_find_cid(unsigned int cid);
diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 1d7d53542724..22dd45bdfc5f 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -480,7 +480,7 @@ void vsock_remove_sock(struct vsock_sock *vsk)
 }
 EXPORT_SYMBOL_GPL(vsock_remove_sock);
 
-void vsock_for_each_connected_socket(struct vsock_transport *transport,
+void vsock_for_each_connected_socket(const struct vsock_transport *transport,
 				     void (*fn)(struct sock *sk))
 {
 	int i;
diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
index b39c001260a9..8e5eac76ea2d 100644
--- a/net/vmw_vsock/virtio_transport.c
+++ b/net/vmw_vsock/virtio_transport.c
@@ -25,7 +25,7 @@
 static struct workqueue_struct *virtio_vsock_workqueue;
 static struct virtio_vsock __rcu *the_virtio_vsock;
 static DEFINE_MUTEX(the_virtio_vsock_mutex); /* protects the_virtio_vsock */
-static struct virtio_transport virtio_transport; /* forward declaration */
+static const struct virtio_transport virtio_transport; /* forward declaration */
 
 struct virtio_vsock {
 	struct virtio_device *vdev;
@@ -554,7 +554,7 @@ static bool virtio_transport_has_remote_cid(struct vsock_sock *vsk, u32 cid)
 	return true;
 }
 
-static struct virtio_transport virtio_transport = {
+static const struct virtio_transport virtio_transport = {
 	.transport = {
 		.module                   = THIS_MODULE,
 

-- 
2.56.1

