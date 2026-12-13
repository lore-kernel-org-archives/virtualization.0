Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797131195;
	b=l3oRLH8zMaXJxxWf6XFfevoDIbZFa+J/CRq0HjID616rrMpAUoFaAngvCPXmPjFUPI6g
	 gtbeHdzPAPJdqVKIXZ+AwrvdZzC8SILV7Od02RFjsw+m8vknm/tVqKrRDYYKij4CV1tHq
	 TyLJsRmDvE2OtQoTVK2zp+wkjdYG3PnstLGLyr2kkIHmO+rvrmxl2sYxk6i745IHeUlRa
	 9zZJMfABaNbX9DsHxjtyjHdHncJUPCZjG7FO0P0IKaS4i3BdP+Z06Nueksft+kAokTYcs
	 p3bGk7Qig6CyZhl38iWuznT4PMjW3wJv1xYtnmN0KLL66keQbylFOdz+18AwGfeQ9mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131195;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XHvbdtH+0pzqk3bfEwcS0T+oUU5NEbLCSeEbNGcEXCM=;
	b=Ke6kr+3EMMWaTDqsCXzxx9TwteCPxTNdY6RTQEe1RYNSyhygrVPYR6hw76mX51MfLI4c
	 tZECvIR/pv5ah2rhUkLYVgXIjjzxJfhihfxqizhwtsj2VBN9IFZk5qdFnEVj+UMqWbTzq
	 1b4bHjbfZjyB3+isZMISp+po3NYQa1NfdeiBuExhXWYgR5v3NxHQNOnY1UhERnOcYtEi8
	 54Lc1eg8XA/ZtCiFWlR5yO1g0p60i8/RPak/ET/URWb6ju2HvT4DfBPCWyfILr82JVdEM
	 n85HP+DNVT4PuwbBOBeLc9lqNRloKH5w3sMXyPLwKyzZSF5nGIn1KjFp/BZa3nzPMvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2ukGpn1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8014F606A685;
	Sun, 13 Dec 2026 03:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2ukGpn1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797131195;
	b=w+pJIfAmRTT80ZUsyWe6Joontz93r0qgKAYkwurL2fesqtgwubtCNT6ZUH4/INf7YpNh
	 oTgZWyU+kTsYPiK/E9E/oPQUTZPhD0vrV6YtNDOWd3UN3eC1oUCndZTy4SUx9J+meFuWK
	 zvaEL+ICfw06cMgXGABQ8JdQRzrP5cLse3j2fCz5hen8Bqz75GG8eO2DmSy3SataANBRN
	 auMgaRFQPEE64nFMmdEO8t+jdxX0QAm2iFpyZRvvJi+bKklsG2u0hC/vbtN07zVyW5CeB
	 HGatZDnMFIL8b0Ugv4Ju0jG+Z2HZVGE3WRf769GPzyuSwwRzVw8RsC50v9M5G+ZtxCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797131195;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XHvbdtH+0pzqk3bfEwcS0T+oUU5NEbLCSeEbNGcEXCM=;
	b=pwCarWAoX1i6UI6PVowh6ZMY8YYoOwsxULu5+N1u2t8XgoaTJGpyJfmfENbc1PQbJdXd
	 J7v0WpxWlqW/2OdIauSpgD0x1HfbfGxC3QgCIjAgMfyF4dCx07wIyOgNloqyPsPGG/rF0
	 exp0KWb/RqVnk2DgSUJkT9hi20FeS0pIjzOoxZcF8oYa6H/WremugM3sHVTRzTIXrABRM
	 v50V82CKJq6XwV7hopuS1v9DU/8GqayUXLiLD5YVhdGgyWFnnGraesvoo1LivBJSSkqLT
	 cskpcow/k6iw8M0ExLp9yOe9pmo8Ly3raGxMh9BQAVibw17uyPaUHeJPgDgreWErhag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7EAD61F00936;
	Sun, 13 Dec 2026 03:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797131195;
	bh=XHvbdtH+0pzqk3bfEwcS0T+oUU5NEbLCSeEbNGcEXCM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Q2ukGpn1JYMF5qWCcUAg0fYP5AbxoXOAcUeGpdt3KKH98FTE4Vo/Ji1n/XBjmAx1G
	 PBBvLcYE8NLkT5jCnjNImdklpj2NJEyQQRx7GO6OD9xKujwmAm3Rlde2/DW2EAfA74
	 GqdZVBZNCgcMJD9x/2PpUvLsYw2aKxmH+4JnUcQkMdVl/TD0Xsbi5DljKi/KpmhZmz
	 ayQpp9TQq4Xswl0G2SnvP5Fq0FbNzPrfJKXsnE27+vpq1BmuIDyrWNVd9f2FARcyXb
	 GCWERPMi/r+VsATv0HyI1kdXOKIamMYcURFmVBo8imO0CzvYnLJVr3W9Pktx7rj8KP
	 +VrnsxfpcyZPw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D2626531C2;
	Sun, 13 Dec 2026 03:06:32 +0000 (UTC)
From: Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Subject: [PATCH net v2 0/2] vsock: account queued skbs to a memory cgroup
Date: Sun, 13 Dec 2026 10:06:21 +0700
Message-Id: <20261213-vsock-l2-v2-0-90822a0ee463@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2XMSw6CMBAG4KuQWVvTGUwlrryHYYF1gInQkpY0G
 tK723Tr8n/kOyByEI5waw4InCSKdyXQqQE7D25iJa+SgTQZJESVordvtZCy2tCIF7S2ZSj3LfA
 on0o9wPEOfSlnibsP38onrNO/lFChuhate+q2IzT3aR1kOVu/Qp9z/gGI/NOwpQAAAA==
X-Change-ID: 20261211-vsock-l2-c062f141cc3e
To: Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, 
 netdev@vger.kernel.org, 
 Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797131191; l=3230;
 i=thamrinjonathan@gmail.com; s=20261102; h=from:subject:message-id;
 bh=XcGSdgzE8Gt6MJRrrZVWAwYeQqBhfH3z1EKErKmRPxA=;
 b=IH0PetBus6bZxqiXFpDd8+kXIugOdHQ1CcWlpx06WkxOn/MJEf5HuUnBnXlPqLa7YgloJJojU
 hLEseEzjlu7CvLrbwzEwSPUCiSPcefGH85Kq/U83BZUNpkZPaUaJjvu
X-Developer-Key: i=thamrinjonathan@gmail.com; a=ed25519;
 pk=mr0q5PZVaUIrv8WvTxIfK7QVcAiRSYI8hOByBQL1ZRo=
X-Endpoint-Received: by B4 Relay for thamrinjonathan@gmail.com/20261102
 with auth_id=1383
X-Original-From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
Reply-To: thamrinjonathan@gmail.com

vsock skbs built by the virtio transports and by vhost are allocated
with GFP_KERNEL, so data queued on a socket whose reader isn't reading
is not accounted to any memory cgroup. A socket's buffer can be raised
to 4 GiB - 1 without privilege, so a task can hold far more memory than
its memory.max allows.

Patch 1 accounts skbs built by virtio_transport_alloc_skb() to the
sending task's memcg. Patch 2, following Bobby's review of v1, does the
same for the skbs vhost_vsock_alloc_skb() builds for guest to host
traffic, which charges them to the vhost device owner, normally the
VMM. Both only charge skbs that carry payload, so control packets
(credit update, shutdown, reset, response) never fail because a memcg
is full. Charging the receiving socket's memcg instead would need
sk_memcg support in vsock, so I left that as future work.

This was found with the help of Claude Code while reviewing the vsock
buffer size and credit handling, and confirmed with a reproducer on
v6.12.121 (KASAN build). The code is unchanged in current net.

Testing on net (7da4f133091d), KASAN build (v1 of patch 1 was also
tested on v6.12.121):
- patch 1: the loopback reproducer is stopped by the memcg OOM killer
  at memory.max, and memory.current follows the queued data
- patch 2: a test program that drives /dev/vhost-vsock as the guest
  shows the same before the patch and is stopped by the memcg OOM
  killer at memory.max after it
- tools/testing/vsock/vsock_test over loopback on net with both
  patches: 44/44 (test 33 only prints a G2H transport notice), no
  KASAN or WARN
- checkpatch.pl --strict is clean

The reproducers are available. I'm sending them to the vsock
maintainers privately.

Not covered: rx buffers the virtio guest driver posts from its refill
worker, where there is no task to charge. Also not covered:
virtio_transport_collapse_rx_queue() copies queued data into new skbs
allocated with GFP_KERNEL. The uncharged part is bounded by what stays
charged in the queue, so it is an undercount rather than a way around
the limit. I left it for a follow-up.

An alternative fix would be to cap SO_VM_SOCKETS_BUFFER_SIZE and
SO_VM_SOCKETS_BUFFER_MAX_SIZE for callers without CAP_NET_ADMIN. That
could break users who raise vsock buffers for throughput, so I went
with accounting, but I can switch if you prefer the cap.

Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
---
Changes in v2:
- Add patch 2, accounting vhost guest to host skbs (Bobby)
- Only charge skbs that carry payload, so control packets can't fail
  at the memcg limit (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261211-vsock-l2-v1-1-762f8b038216@gmail.com

---
Jonathan Bastari Thamrin (2):
      vsock/virtio: account TX skbs to the sender’s memcg
      vhost/vsock: account guest TX skbs to the device owner's memcg

 drivers/vhost/vsock.c                   | 7 +++++--
 net/vmw_vsock/virtio_transport_common.c | 6 +++++-
 2 files changed, 10 insertions(+), 3 deletions(-)
---
base-commit: 7da4f133091d83bfe59d83ba2f82a313e3713bfd
change-id: 20261211-vsock-l2-c062f141cc3e

Best regards,
-- 
Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>


