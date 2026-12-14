Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269782;
	b=pSkh/IksKUjuOjCX7YSXIgaT3YPIKU43soVS0KIKB/86D/cpC3VNIh8tbvRkkkRDkrs9
	 KuAgox6vJtjPDudAqJC+vVx0rnXe+hyhQ6CbVLXgcbPImhhAw0g09z72g6IyhyNRGPvBg
	 7Z/DT2LTwPD6xd/vf4a23sICo+Nz8tUWYqfy/nLiGnBDqEjFip5XUfgFX9ZnBCFXGimD4
	 ARUJUUpYNvNbFyT+b3q58NMNYTN19mtxHHIGihm9v8STSltz0RozVB7/I0M7MGRVDAtZx
	 XZlsXHzbLeX/VMsSBS5PcyaRIuQZJman5fK3M0SxS8G4IBexSnHqV55kKOu1f3P1V9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269782;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=AThv9U0cha7/Ww81MgHbCOcuLE3iizOF4KTqZs+UsaI=;
	b=tOf8Zk1pJallwV4JgVoQVbmGVYM8h+qQgZy70SjGbm7Gi1j+bhCA4MIFKYRrmMK/dLZV
	 VExoCN73Pu//KiozdyJ+1W+xEvjeQ6Tvg8A1+1DpBSE6padDkRKXR8cro6/TXBVUPpyMh
	 uRFMMv0YjvyjhOiTZiu0h5VUeWAJsTXTT3p0rql2+0QX0pzCt5LNOEcDL7w/hEW5b057O
	 v3W9j53COmGpEgzdxbktWJwWtYCiZmUIb6DBWWgKJdfXcBcoNA6HO6tOClYleZPuwa31J
	 El2kMMvUPoVyl7IzXH8Y/4uudSclgoPbocm78LFZoQshoWD6I3oZDnORj2uvD+y3VDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKEB3Q15;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D593606A686;
	Mon, 14 Dec 2026 17:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKEB3Q15
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797269782;
	b=m27b7LH/F9Z64jzCUnHpFsxpT6ZFxCz3Jzsnh2NEm69YZRZZbns+58Va1hdMIX1o+buj
	 I/6SbvuAJw1zW+2gYiBMFbxchk34ZKTTxbWkcp2blYinw6b5Pu9VspCSZevJSoQHQ2zj3
	 p6LAs1PY+Q1k6y7z0Lwz9U2ujBLwO+ATi2aebT7+UjWLc/2hOcnrC/FfZoXB0DYlk3Z91
	 kI0DmnaKb1raUAvayX9VtrjKKPlEe12GWP4DaYyGGCbAl4nyi82udcIYvOnDdu84VRH21
	 qP3rCsdXWr/VY+p99gFA8EWjUANjrOegmHLXxKVZhsUR4+lR4OLoV22OD8voiFpH3LQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797269782;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=AThv9U0cha7/Ww81MgHbCOcuLE3iizOF4KTqZs+UsaI=;
	b=paq57tXIMGWIG2CfTYUxe/Qo6Q9bbvY0xW/S0MOeyH5Ry3bYU45o+vROBgBKsIHlvADX
	 l/uMbSMcENfjG4wddlKl7DRaM43x0FIGzGxqcXFZc9XtC1yLd1ex572038rqURAEzAy9x
	 KIouMhkav0K0BEq4MMUZtmJa+kAk88yLLbMEpyfkQVOfxysdUChT3AuuaT32Ou7Fq6Pvj
	 PnV55oaBLNshwMYX8Nm3+5LwVVXMEcDjTyz+9C5kMjEgCAhOpARu+amN3vSFH1BcLB8Np
	 e7tT8//Ktm2i8B/x7tGkIOjMXTGyCzmSla0OpmY6WA7h6+ELrXEdT2h9DZbBBarLM6w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A919E1F01564;
	Mon, 14 Dec 2026 17:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269782;
	bh=AThv9U0cha7/Ww81MgHbCOcuLE3iizOF4KTqZs+UsaI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=NKEB3Q15LWx29adA1lilO66larIxr1mHV4r7lRoRwd5DDSln/ZNMOlvW6f8WLaKhL
	 5uiBu9qTiWfvtomj5IlWgacJMQmXuFmfOA7ahN3O8KWfzxToSoeI7XrqYQ2PgXlGgh
	 V7DO/EhFy59YnKOvauLwUBHDR4lHo7I54Gh7n2UZKEydboiY97+6AXg/1PFMrl6wnY
	 CrfCAUpEaxI++c4ItuJAsAb7beA+Bx5vmivdTzn/BRLLQ1pwx2dJd3ZvDF9ja5OnyZ
	 XSrxzEAGtX+ktD+SchBvjdiSIyvo8abonGISlACkcuX6/fVAAaWHgiM9d+eW5jvgMH
	 G6miXjIIxNCIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 07DA753C9E;
	Mon, 14 Dec 2026 17:36:20 +0000 (UTC)
From: Jonathan Bastari Thamrin via B4 Relay <devnull+thamrinjonathan.gmail.com@kernel.org>
Subject: [PATCH net v3 0/4] vsock: account queued skbs to a memory cgroup
Date: Tue, 15 Dec 2026 00:35:59 +0700
Message-Id: <20261215-vsock-l2-v3-0-5baf349c006b@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WMTQ6CMBBGr0Jm7ZjOlFR05T2MC6wDNAI1LWk0h
 LvbdEXi8vt5b4UowUmES7VCkOSi83MO+lCBHdq5F3TPnIEVG2IiTNHbF46MVhnuqCZrtUC+v4N
 07lNUN5hlgXsuBxcXH75Fn6hM/6ZESHjKtuahdMNkrv3UuvFo/VQkifeg3oGMCs+qYW6VSG30H
 ty27Qdcvmkj3gAAAA==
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
Cc: Claudio Imbrenda <imbrenda@linux.ibm.com>, Cindy Lu <lulu@redhat.com>, 
 virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org, 
 Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797269778; l=5558;
 i=thamrinjonathan@gmail.com; s=20261102; h=from:subject:message-id;
 bh=QVTXWLYbfZmVVGQ91Jc2WwXqRx3yLydck/Rl3gFE5ww=;
 b=c/gBuXXm2BkUVtIC3MzSnS4/GcYUSaHNCqshjqhKyKksC79r21BQOd7cExhcXNp0cjysHoWNk
 hHkPL7mazryD6vdv2J0pRzxyMIbHWnpuW7k3cIFVGnrGCBJKJyMFW5Q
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

Patch 1 accounts data skbs built by virtio_transport_alloc_skb() to the
sending task's memcg. Patch 2 charges the skb that receive queue
collapse builds to replace charged ones. Patch 3 makes the vhost TX
worker charge the device owner in kthread mode too, as it already does
in the default vhost_task mode. Patch 4, following Bobby's review of
v1, charges the skbs vhost_vsock_alloc_skb() builds for guest to host
data to the device owner, normally the VMM, and resets the connection
if that charge fails.

Only data packets (OP_RW) are charged, including empty ones, since
those are what can be queued. Control packets (credit update,
shutdown, reset, response) are never queued and never fail because a
memcg is full. Charging the receiving socket's memcg instead would need
vsock to tag sockets accepted by the loopback or vhost worker with a
memcg, so I left that as future work.

This was found with the help of Claude Code while reviewing the vsock
buffer size and credit handling, and confirmed with a reproducer on
v6.12.121 (KASAN build). The code is unchanged in current net.

Testing on net (7da4f133091d; the series also applies cleanly to
548a0565220f), KASAN build, memory.max = 256M unless noted:
- loopback reproducer: stopped by the memcg OOM killer at memory.max,
  and memory.current follows the queued data
- a test program that drives /dev/vhost-vsock as the guest: before the
  series 1 GiB is queued on the host socket with memory.current at
  2 MB. After it, memory.current holds at memory.max (255 of 256 MB),
  further data resets the connection, and the vhost worker is never
  OOM-killed. Same result with fork_owner disabled (before: 512 MB
  queued, memory.current 2 MB), with empty OP_RW packets (before: a
  global OOM), and with a debug change forcing 16 KB packets onto the
  order-0 fallback
- loopback with 4 MiB buffers and 256 byte packets, so that receive
  queue collapse runs: each connection keeps about 17 MiB charged and
  about 2.3 MiB in uncharged collapsed copies, and opening more of them
  in a 64 MiB memcg is stopped by the memcg OOM killer at the fourth
- tools/testing/vsock/vsock_test over loopback: 44/44 (test 33 only
  prints a G2H transport notice), no KASAN or WARN
- every patch builds with W=1, checkpatch.pl --strict is clean

The reproducers are available. I'm sending them to the vsock
maintainers privately.

Not covered: rx buffers the virtio guest driver posts from its refill
worker, and collapse done from the loopback or guest rx kworker, where
there is no task to charge. Using the receiving socket's sk_memcg there
would not help yet: mem_cgroup_sk_alloc() only tags sockets created in
a user task, so sockets accepted by the loopback or vhost worker have
none. Patch 2 explains why the uncharged copies stay bounded.

Two choices reviewers may want differently:
- When the vhost charge fails, the host application sees a reset from
  the peer (end of stream), not ENOBUFS as when a packet can't be
  queued. Reporting ENOBUFS would need a new flag through the common
  receive path.
- Patch 3 sets the active memcg in the vsock TX handler only. It could
  instead be done once in the vhost kthread worker for every vhost
  device. I kept it local to vsock, but can move it if you prefer.

An alternative fix would be to cap SO_VM_SOCKETS_BUFFER_SIZE and
SO_VM_SOCKETS_BUFFER_MAX_SIZE for callers without CAP_NET_ADMIN. That
could break users who raise vsock buffers for throughput, so I went
with accounting, but I can switch if you prefer the cap.

Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
---
Changes in v3:
- Charge by packet type (every OP_RW, including empty ones) instead of
  by payload size: a guest can queue empty data packets, which v2 left
  uncharged
- New patch 2: charge the skb built by receive queue collapse (Sashiko)
- New patch 3: charge the vhost TX worker's allocations to the owner in
  kthread mode (Sashiko)
- Patch 4: charge with __GFP_NORETRY under the vq mutex, with an
  order-0 fallback for linear skbs, and reset the connection when the
  charge fails instead of dropping the packet (Sashiko)
- Link to v2: https://lore.kernel.org/r/20261213-vsock-l2-v2-0-90822a0ee463@gmail.com

Changes in v2:
- Add patch 2, accounting vhost guest to host skbs (Bobby)
- Only charge skbs that carry payload, so control packets can't fail
  at the memcg limit (Sashiko)
- Link to v1: https://lore.kernel.org/r/20261211-vsock-l2-v1-1-762f8b038216@gmail.com

---
Jonathan Bastari Thamrin (4):
      vsock/virtio: account TX skbs to the sender’s memcg
      vsock/virtio: charge the skb built by receive queue collapse
      vhost/vsock: charge the TX worker's allocations to the owner in kthread mode
      vhost/vsock: account guest TX skbs to the device owner's memcg

 drivers/vhost/vsock.c                   | 93 ++++++++++++++++++++++++++++++---
 net/vmw_vsock/virtio_transport_common.c | 16 +++++-
 2 files changed, 101 insertions(+), 8 deletions(-)
---
base-commit: 7da4f133091d83bfe59d83ba2f82a313e3713bfd
change-id: 20261211-vsock-l2-c062f141cc3e

Best regards,
-- 
Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>


