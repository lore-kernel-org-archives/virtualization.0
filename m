Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315592;
	b=F/zb8SlQwbcJXmzGVZEf3+V2g2KMPcffZ4fPFSKop7aG7CEt0T5+IGwQHN95QVBp3fsX
	 x/uC2dpHECqXS9jG+0uNb70lT9KTOJYgHRSaX1hk7nYareQNQ/4kjDpaW2ZbKDoTHEV8S
	 c5gBbWtxnMDUc9tyoXDo0aQb+TunleLaTN/KDjgFM5/5lnbjDfxA/gc52U/oczC+AWRvt
	 DseBwuo6ayrGRWHibB1DoTiSLZdAA8Z3sQ/1g9q29tpMYyj5bDGcjzXvkbV5cCi12MK4t
	 gTgU+7YfS8pyiiQksq52D/ujtt2ZtoGkwbbKHeFg4SAbp4CxNucgFfctpzf47qQlBrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=SZVcuc5EL5Rd3r1FZdB8GgbwLugJovVOtmIeYJ0/uLQ=;
	b=loxdvZ73eDC0vCK+b8yftyOkKZ/+uChyVlX+zxlPgprHxB3SU9JIxOLALb13FsAovO9V
	 teMh4CeGSU2qbiCUVgdmV9wnLQ87niJ46t1WM4TlN+tGhN/MSGZxxXiaAbVGjYc16U4AN
	 mpupXlTtBi5jAfavBZPGYKEflwt/45Ft+Hu5f/Zm4AhgaP2ZxhPaB0bNnDDtU/Ipdakqy
	 y6lMOLWIvHD+1vt577QJ4PtHVqnPFBQJv8RQgjBWSIGXzBHj401dG72jf0n0hClmwT5ko
	 YDbYD626UY0GQW1w23d/Pz89ol6aYiJ1Rkx4kbEWvTmFK2xUFOT12u9pMIYOuzFRk9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b="MoB2/bF7";
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB2C606A32F;
	Thu,  3 Dec 2026 16:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB2C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=MoB2/bF7
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9k3-001817-QN; Thu, 03 Dec 2026 17:33:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=SZVcuc5EL5Rd3r1FZdB8GgbwLugJovVOtmIeYJ0/uLQ=; b=MoB2/bF7evfmVh7/mbOddtUxZm
	TmCdyEr6d2D2dYc0Vl/vS6RPYjm4kRp5z7YdpjRwNmwAM19fZu/W8FTcXVNkfOugqCuheWLGQMVXd
	xTjgnl/2pP9t5nJTuo8s7pXW1n78g497L4mpcKdwBNjobjT0HVCTuWZVji5J4liCTpsXpDSv8/HGx
	jW6nZV8+xpgRLkkhuv8vC7s5YMgPytT2sdE8yFWW09/uSCgVKNYC8kHeAhfKxClu6R9cO/mA0nQzQ
	oitFJJtCUWlSXbywUHV7vnYJUeEyCDPh6ppieQLfWi99B/A8J7GCaOfIGsrPbg3qQP6vtsnYvqLM/
	UIKW0ssg==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9jx-0005SI-Qr; Thu, 03 Dec 2026 17:33:02 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xZ9jg-000rIn-Uy;
	Thu, 03 Dec 2026 17:32:45 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Thu, 03 Dec 2026 17:32:20 +0100
Subject: [PATCH net-next RFC 4/5] vsock/vmci: constify vmci_transport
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
Message-Id: <20261203-vsock-constify-transports-v1-4-ed0c08ca9e0c@rbox.co>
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

No functional change intended, compile tested only.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
 net/vmw_vsock/vmci_transport.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/vmci_transport.c b/net/vmw_vsock/vmci_transport.c
index 282131544c42..2d03b5886311 100644
--- a/net/vmw_vsock/vmci_transport.c
+++ b/net/vmw_vsock/vmci_transport.c
@@ -75,7 +75,7 @@ static u32 vmci_transport_qp_resumed_sub_id = VMCI_INVALID_ID;
 
 static int PROTOCOL_OVERRIDE = -1;
 
-static struct vsock_transport vmci_transport; /* forward declaration */
+static const struct vsock_transport vmci_transport; /* forward declaration */
 
 /* Helper function to convert from a VMCI error code to a VSock error code. */
 
@@ -2073,7 +2073,7 @@ static u32 vmci_transport_get_local_cid(void)
 	return vmci_get_context_id();
 }
 
-static struct vsock_transport vmci_transport = {
+static const struct vsock_transport vmci_transport = {
 	.module = THIS_MODULE,
 	.init = vmci_transport_socket_init,
 	.destruct = vmci_transport_destruct,

-- 
2.56.1

