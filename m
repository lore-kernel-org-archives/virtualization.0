Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315592;
	b=nsTaHqZB+TiCKWnzPCUAETPf9lwE4vGvNN/wIxFA1e8KJam2U5WPN1ZRgkHz06TU7QWU
	 bLXl/E0AeUGRWM76xv3ay1vy0QnSMG9w8IbFYnyqxxjsm7B0+2KIpyIvuDHHNmzfopVdd
	 h8PfDBUQT+1tcEMlW5LPOaw4DKYp9hXl0Kb0uhSpHjmFYbUrGpGuk6FZntKOyZZ7Wegjx
	 +zgkQ2wSSdbmtizYvjPdJbqcU6LZMCQ9nJ5DLHeMhgENq0idvrFp60c4WYxyl2zTIX3jE
	 uEliETr4QdcCA//eLtFNh7bc8q1vARzxyrnKfNtv5ngoG7d8U0VrdCYC45fqXRqF5Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=o1+uvADwOJYPvJf0h74q6/kSK0kg0dmdrTu02IKfuOQ=;
	b=xP2Enc2OwKbumfMrP+H91AhDQ0MQpJt+h9D5TrCs7iWhXrw4OiQKECHmHkgV0/jGok81
	 pwNNpmtjR0VzLIp8wwxe55F+L0pO9+KVjaWvFO9bsZ7i5Q7WKVZ15kGkKG35pm9060HpV
	 2360oT9Zl/8zW8izZgqNGyoH5BJgVJLfhVV6ylwbttkcQEMhwJGysmYHK8iryVqDszMKQ
	 ukINvYWcQGfK7miwNko4FwxI+l600V1cRNAtI7PQJmaq29KBIa5jkl9xW6CJKR1RaVedf
	 cJOAi9IVa8xwqiP2LPouFtR852mIqvjjkOmZ0decECeBRgXkr4VDCb2XzNB7fKXyJCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=HLMKzbQx;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08DA606A32C;
	Thu,  3 Dec 2026 16:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08DA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=HLMKzbQx
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9k3-00192E-3y; Thu, 03 Dec 2026 17:33:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From; bh=o1+uvADwOJYPvJf0h74q6/kSK0kg0dmdrTu02IKfuOQ=
	; b=HLMKzbQx80oaVskSyL+OsoxQzChvnGCe1XLZxmnOuuG+vp0K4N1f7sQB81rF/5YdP/kRHNQty
	byu2yOPedJ72UUtOdAlSxS0hStIaB2Z/YW6rpQRBU1vJT+p+IlweoXMzAR6/5ExS0IosxSLkwDqRy
	2nVA87+Zf+vp2bFD1A7SEOTLgXXpfc1fO5wvxDRpySqoabCYV2pqH6xQW29155WkAj7LruXDcLmww
	YUW08NEHlm25Nf3WT5PjoLq7wcRR6eipSQWrJQKz1f2Y19EoedESdBg1FDkjsHBEQWB1TJNK0FgGm
	svUpYy96StNdeHuY1Lg7qoHVhS4SsLw+/SAL7g==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9jx-0005S6-8N; Thu, 03 Dec 2026 17:33:01 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xZ9jc-000rIn-3Y;
	Thu, 03 Dec 2026 17:32:40 +0100
From: Michal Luczaj <mhal@rbox.co>
Subject: [PATCH net-next RFC 0/5] vsock: constify transports
Date: Thu, 03 Dec 2026 17:32:16 +0100
Message-Id: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQrCMBAAv1L27EITaRCvgg/wKh7SuNFF2JTdU
 Cqlf2/0OAwzKxgpk8G5W0FpZuMiDdyhg/SO8iLkZ2PwvQ+9cwFnK+mDqYhVzl+sGsWmotXQhXz
 MA/nTGEdo/aSUefm/7yBUUWipP3G7XuCxbTuykVGDfAAAAA==
X-Change-ID: 20260116-vsock-constify-transports-16f3f5e28bab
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

Hardening in the spirit of commit 56130915bbe3 ("VSOCK: constify
vsock_transport structure"), which constified the only vsock transport of
its time, but then effectively got reverted in commit c0cfa2d8a788 ("vsock:
add multi-transports support").

virtio_transport structs are immutable, move them to RO memory. No
functional change. Value added: less .data, fewer options to take over
function pointers [1].

File sizes are essentially unchanged (deltas -8 to +64 bytes, <= +0.01%).
Sizes of .text and .bss are unchanged, only movement being few hundred
bytes of the transport structs relocating from .data to .rodata:

                                      .rodata  .data
vsock.ko                              0        0
vsock_loopback.ko                     +384     -384
vmw_vsock_virtio_transport.ko         +384     -384
vmw_vsock_virtio_transport_common.ko  0        0
vmw_vsock_vmci_transport.ko           +352     -352
hv_sock.ko                            +352     -352
vhost_vsock.ko                        +384     -384

[1] https://www.kernel.org/doc/html/v7.4-rc5/security/self-protection.html#function-pointers-and-sensitive-variables-must-not-be-writable

---
Michal Luczaj (5):
      vsock/virtio: constify loopback_transport
      vsock/virtio: constify virtio_transport
      vsock/virtio: constify vhost_transport
      vsock/vmci: constify vmci_transport
      vsock/hyperv: constify hvs_transport

 drivers/vhost/vsock.c                   | 2 +-
 include/linux/virtio_vsock.h            | 2 +-
 include/net/af_vsock.h                  | 2 +-
 net/vmw_vsock/af_vsock.c                | 2 +-
 net/vmw_vsock/hyperv_transport.c        | 2 +-
 net/vmw_vsock/virtio_transport.c        | 4 ++--
 net/vmw_vsock/virtio_transport_common.c | 4 ++--
 net/vmw_vsock/vmci_transport.c          | 4 ++--
 net/vmw_vsock/vsock_loopback.c          | 2 +-
 9 files changed, 12 insertions(+), 12 deletions(-)
---
base-commit: ed3135d0881a926de56a7f490dea3d51698ba118
change-id: 20260116-vsock-constify-transports-16f3f5e28bab

Best regards,
--  
Michal Luczaj <mhal@rbox.co>

