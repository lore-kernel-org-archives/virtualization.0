Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916126;
	b=KIsHazxfgaWbJHwzXgjnYyRnw1IzWaFvRuG3qN6kAvpLaIrsQTaEfPLnMInum06BISpd
	 4MolZanjgbyi9Nih3HcPLTpd1stXpqGUp+LV/K16vd84KmfgKFsnQzdGRQVBHcfZcVekW
	 xFPplmlpdj0PC8axyDeIseSXAnDgzuT2SVbR479+hzhpTgolb+OsLcAfIlD0J1CxrplRC
	 e82WjRVkCdOWma4zCZ8BUk/0nbIevIkzwYAbyMW9mH12h3S4cSfPcj0acTwgS6LlLfoPe
	 1aIAxjYaTiWtKio+c/beHRRBl6OkN0WAG40ym1SYZx0RooanevpyZcmYE3g/VTl12fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916126;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=QMP6zsUEY/eJbPUrzy34AKa+CetCj6ZxRs6JT/2qwFM=;
	b=sOmgDXX5tqGOem8TkR7KBkKpm+iYTn9foQp/L31gsf0CzEXwQNU1rOEITuXhRPcGpB0S
	 LyiC0aQ4Nq3Ze1Un/8XOa1V4rorh3CRbY4ipAZT1bokf5241zZcyslNAyEZOAy0+i/UIT
	 o9zVMN3AYRAu8pWZOS+4iOvjdG09hrwYMgBOHG9xNHJSJhXoqPk0sMHdqRqM6dnAiGkum
	 0uD87+3w1HDYQ3kgCf8mlg2hzy+b4dKD/sVma8WuPTOpZFqxiS0C/1otXBOg6VfZ1WqiA
	 2QZLxZSKsSh5Ow+uhkX1jpOUvuSvIktEwY0MQVm8hLCzQSsXAqLzhfeJ1tFFYU5XB6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R1RJ1Jk3;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E351606A339
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 15:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E351606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R1RJ1Jk3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796916123;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=QMP6zsUEY/eJbPUrzy34AKa+CetCj6ZxRs6JT/2qwFM=;
	b=R1RJ1Jk3DqI7vUixX/CrzHNrGrM4g2V+lG5aChn0t0R0h/Qn1gcCNj/5p/ozgwr6EiM8YW
	oD99rww/TUXA0+zymslrWXL68Z9qgvBo+r5xtSyAicmB6Fw90DWQMNbQT0PCvB/B/xHBvd
	gMp1hU8wk0FiY1r5F8sz/nCSLT2944k=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-513-iAQH0EYjP2-aWlfyNaQhuQ-1; Thu, 10 Dec 2026 15:22:01 +0000
X-MC-Unique: iAQH0EYjP2-aWlfyNaQhuQ-1
X-Mimecast-MFC-AGG-ID: iAQH0EYjP2-aWlfyNaQhuQ_1796916119
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-48e1d839ddaso1521223f8f.3
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 07:21:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916119; x=1797520919;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QMP6zsUEY/eJbPUrzy34AKa+CetCj6ZxRs6JT/2qwFM=;
        b=oMFLhlQw7lHVJYv9Fc5WnYIL0gn1+WACsd099qP9amTufbsbvo8wERjPeh4Og1LBpu
         DSmTj6+fHgCMbnXVCchQzjo9FTDE5aYcq5EdQRjnceaHPBx919/aT25NxlJAdnIFr9CJ
         1giSiYqa47et4lQ/xh2bEEEgv9Xgzked61btUi9heV5tTOI4lyUUNUOp1U8CSBE/z+Da
         QrAp9l+WnJJBqbfz1TLfFpqZgsdnXshAIO+d6+IT38+LN8mBoUw0PTgzfzNbUvquVQB6
         8YnBgLAw6NNFG2qeD36iS/ViZGEtYPHXK9diFvyzPO6CdjGR0U9jeWTkAkC5leqBq+9o
         F10Q==
X-Forwarded-Encrypted: i=1; AL+hErFdcewacA7K1ajmWXTbLq+aWX1qHKRDn/lvjHMnC4PAsiLWKGyqbik09UgVfeAeWHqLzrSXspqFTOeuFIkZAw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFQTVS7UDNjdE9YnZYaxplfNBvPZW4eE7PZ71GqnnThT/UDe9CQ
	12ExJz4GmbZR8ZVVoerv18pHo89YYHSli/GVo9BYd1JoR5A3e3iMa/JCMp9FhMOzEZZYXP+GrBD
	gTJt9xQq1hnKtI+DV8V3R7WAwqNQfBDUwwnlEuugxUKZJogHxcjtU+CyJ2ElfAZ+O1E1D
X-Gm-Gg: AZFdTZd4N8OIa9nAiyJGCz6COAttQ3qiOql2+iArSO6RT1sxx61Sl5efMIaBQmR5g9M
	UkLypXVarwhWiK/7lucKldybJ9ek9MSRYNcTvmFI9uThwileINaCr8rEMbmbt5OIB4yhs4QBKS/
	rJhfhAASW0B6CrD+G7jTGbBMA1hPxKdKb9ObSK+/ZLr0IBsZ2NvFQpsMWcfsQJxPZu5JMiJK9uk
	fxsOLqEsoaXoQX+gZForV0m3XWTYVcElK0bx/y0bTVf5r9FPEXqBeimNSSelSHbkdYpJ25pDGVv
	BORT1MD/V9enmKs/zsFyAuq1iFijYw6kXF3nbigINDz7c+c1qSChoN1U0sTWNN2bO1LjbYk8njQ
	N2nWzJP1XPAu5N4kP6VhFp/mtkBmN4BBjMUAOdGXxfcumWdmNmKJsxg==
X-Received: by 2002:a05:6000:4310:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4e0487985demr10760336f8f.16.1796916118337;
        Thu, 10 Dec 2026 07:21:58 -0800 (PST)
X-Received: by 2002:a05:6000:4310:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4e0487985demr10760225f8f.16.1796916117566;
        Thu, 10 Dec 2026 07:21:57 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm13888109f8f.59.2026.12.10.07.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:21:55 -0800 (PST)
Date: Thu, 10 Dec 2026 16:21:49 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Donald Hunter <donald.hunter@gmail.com>, 
	Eric Dumazet <edumazet@kernel.org>, George Zhang <georgezhang@vmware.com>, 
	Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>, 
	Willem de Bruijn <willemb@google.com>, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, sargun@sargun.me, jlinbox@meta.com, 
	Bobby Eshleman <bobbyeshleman@gmail.com>
Subject: Re: [PATCH net-next v8 4/7] vsock: add a netlink command to assign
 the g2h device to a netns
Message-ID: <axrBxx5qezmgXHSH@sgarzare-redhat>
References: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
 <20261130-vsock-guest-ns-v8-4-5fff852d325b@meta.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261130-vsock-guest-ns-v8-4-5fff852d325b@meta.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: bejzUZwgkTWTDfM7BGJ_3YVC8QFu_NeAcZxTkVr8x4E_1796916119
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline

On Mon, Nov 30, 2026 at 05:06:52PM -0800, Bobby Eshleman wrote:
>Namespaces let a host isolate a VM's vsock traffic to a specific
>namespace, but in a guest vsock traffic cannot be isolated to a
>namespace. The vsock device is hardcoded to global mode and can't be
>moved into a local-mode namespace.
>
>Introduce a vsock generic netlink family with VSOCK_CMD_DEV_NETNS_SET,
>which moves the device to the namespace given by the netns-fd or
>netns-pid attribute, as rtnetlink and devlink do, or to the namespace
>the request was sent from if neither is given.
>
>VSOCK_CMD_DEV_NETNS_GET reads the assignment back, reporting the
>namespace as an nsid relative to the caller. VSOCK_CMD_DEV_NETNS_SET
>replies the same way for the namespace the device was moved to.
>
>The command requires CAP_NET_ADMIN in the initial user namespace. A
>privileged user wishing to "unassign" the device can move it to the
>init_net, which is hardcoded to global mode (so no unassign call is
>necessary).
>
>Connected sockets that can no longer reach the device after a move are
>reset with ECONNRESET, so as to prevent reachability from the previous
>and now disallowed namespace. They are reset the same way as when the
>device is removed (see virtio_vsock_reset_sock()), which keeps the
>semantics simple: the old namespace sees the move as an unplug.
>
>Device netns assignment is rejected when it would cause a CID collision
>(e.g., moving a g2h device with CID 10 into a namespace with a nested
>H2G VM with CID 10). On namespace destruction, the netdev approach
>cannot be emulated. A netdev's IP addresses are removed before it
>returns to init_net, which makes an address collision impossible, but
>the vsock device keeps its CID. Instead, namespace destruction is
>deferred until the device has moved. Again, CAP_NET_ADMIN in the init
>user namespace is required for the assignment.
>
>Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
>Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
>Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
>---
>Changes in v8:
>- When the device moves to a netns that can no longer reach it, model
>  the behavior after a device unplug instead of a peer RST. This
>  simplifies the code by reusing vsock_for_each_connected_socket() and
>  dropping the lock_sock() sweep, vsock_g2h_assign_mutex and the
>  SOCK_DONE/peer_shutdown/TCP_CLOSING juggling
>- Drop vsock_next_connected_socket() and the per-socket recheck it
>  needed, the sweep no longer takes lock_sock() and so can run under
>  vsock_table_lock
>- Drop the v7 drain-until-EOF behavior, an unplug discards unread data
>  too
>- Drop cancel_pkt() of swept sockets, packets already queued were
>  accepted while the socket could still reach the device. This also
>  stops purged skbs from leaving vvs->bytes_unsent elevated (Sashiko)
>- Drop vsock_g2h_assign_mutex, the sweep now runs under
>  vsock_register_mutex
>- Leave SOCK_DONE and peer_shutdown unset on swept sockets. An unplug
>  (virtio_vsock_reset_sock()) only sets TCP_CLOSE and sk_err, and
>  __vsock_connectible_recvmsg() returns -ENOTCONN for a socket that is
>  not established and lacks SOCK_DONE, so recv() now returns -ENOTCONN
>  instead of EOF. This reverts the v5 change
>- Write sk_state and sk_err without lock_sock(), under vsock_table_lock
>  only. There is prior art in virtio_vsock_reset_sock(),
>  vhost_vsock_reset_orphans() and vmci_transport_handle_detach(); changing
>  that is a series of its own that goes beyond namespaces
>- SIOCINQ may report bytes that recv() can no longer read, as after an
>  unplug. Fixing it requires recvmsg() to drain regardless of socket state
>- Fix stale comments
>
>Changes in v7:
>- Keep swept sockets in the connected table (Sashiko). Reproduced with
>  an ad-hoc Python test, not included as it isn't realy mergeable
>- Reply to VSOCK_CMD_DEV_NETNS_SET now that the return is meaningful (Sashiko)
>- Fail CID 2 with ENETUNREACH when the g2h device is in another netns,
>  instead of falling back to loopback
>- Cancel queued packets of reset swept sockets to avoid driving a bunch
>  of pkts into the tap device that never actually get sent
>- Keep swept sockets readable until drained, so that the behavior is the same
>  as for sockets that are actually reset by a peer (and so that SIOCINQ
>  doesn't report bytes that are never readable)
>- Fix stale docs and comments
>
>Changes in v6:
>- Move vsock_connect_close() to its own patch (Michal)
>- Set swept sockets to TCP_CLOSING instead of TCP_CLOSE, as a peer RST
>  does: they were established, and vsock_connect() handles TCP_CLOSING
>  as such rather than as a failed connect (Sashiko)
>- Take the target namespace from optional netns-fd and netns-pid
>  attributes of VSOCK_CMD_DEV_NETNS_SET, falling back to the sender's
>  namespace, so userspace no longer has to setns() into the target
>  (Stephen)
>
>Changes in v5:
>- Rename the uapi header to linux/vsock_netlink.h (Stefano)
>- Drop the VSOCK_CMD_DEV_NETNS_SET reply and rely on the netlink ack
>  (Stefano)
>- Keep vsock_register_mutex static, export vsock_cid_lock() and
>  vsock_cid_unlock() for vhost_vsock_set_cid() instead (Stefano)
>- Replace vsock_g2h_next_unreachable() with a generic
>  vsock_next_connected_socket() next to vsock_for_each_connected_socket(),
>  which cannot be reused because the sweep takes lock_sock() (Stefano)
>- Use rcu_dereference_protected() in vsock_nl_dev_netns_fill(), drop the
>  RCU read lock and allocate the nsid with GFP_KERNEL (Stefano)
>- Point to the vsock_g2h_assign_mutex comment for the lock ordering in
>  vsock_g2h_net_assign() (Stefano)
>- Reverse xmas tree in vsock_dev_do_ioctl() (Stefano)
>- Set SOCK_DONE and peer_shutdown on swept sockets, so recv() returns EOF
>  and send() fails with -EPIPE/-ECONNRESET instead of -ENOTCONN (Sashiko)
>- Only move sock->state back to SS_UNCONNECTED in vsock_connect() if it is
>  still SS_CONNECTING, via the new vsock_connect_close(), so a socket
>  swept while connect() sleeps cannot be connect()ed again and have
>  vsk->trans freed under in-flight skbs (Michal)
>
>Changes in v4:
>- Treat an unreachable g2h device as absent in vsock_use_local_transport(),
>  so a local ns can connect to the CID it reports as local (Sashiko)
>- Reset swept sockets under lock_sock() (Sashiko), and serialize assigns
>  with vsock_g2h_assign_mutex now that the sweep runs outside
>  vsock_register_mutex
>
>Changes in v3:
>- Try to use net_tracker when taking net references
>- Take a reference on the net when assigning a device to it. This keeps
>  the net alive even after deletion. Drop the concept of moving the
>  device back to init_net on net destruction. This avoids the problem
>  of the device CID colliding with a nested h2g CID.
>- Refuse the assign with -EADDRINUSE when a guest in the target netns
>  already answers to the device's CID, via the h2g transport's
>  ->has_remote_cid()
>- Hold vsock_register_mutex across the CID check and commit in
>  vhost_vsock_set_cid(), so it cannot race an assign. We also add a
>  lockdep assertion into vsock_find_cid() because it is a requirement to
>  avoid racing between netns assignment of a g2h device and setting a
>  nested h2g CID (I know, not ideal looking)
>- Unlink swept sockets from vsock_connected_table, so a retried
>  connect() cannot insert the same node twice
>- Drop the RST to the peer from the sweep, along with the ->reset op and
>  the pending_reset list (Sashiko)
>- Reply to VSOCK_CMD_DEV_NETNS_SET with the netns-id instead a plain ACK
>  (Sashiko)
>
>Changes in v2:
>- New patch, replaces the ioctl with a genl family and
>  VSOCK_CMD_DEV_NETNS_SET (Stefano)
>- Make netns_assign_allow a bool, not a callback (Stefano)
>- One vsock_netns_assignable(t) helper for both call sites (Stefano)
>- Make vsock_g2h_reachable_sk() static, drop the export (Stefano)
>- RST the peer when socket loses access to the device's net (Stefano)
>- Move the netns reset out of the sysctl exit hook, into the renamed
>  vsock_pernet_ops (Stefano).
>- Remove the synchronize_rcu() from the pernet exit path. The
>  net_namespace documentation states that synchronize_rcu() should be
>  avoided in the pernet exit path.
>- Run the socket reset in the pernet pre_exit() hook, as the
>  net_namespace management code (and documentation) guarantees
>  synchronize_rcu() between pre_exit() and exit()
>- Drop the conditional synchronize_rcu() in vsock_core_unregister()
>  (Stefano)
>- Specifically state "G2H transport" in the netns_assign_allow comment (Stefano)
>- Avoid leaking the g2h CID to a namespace that cannot reach it;
>  GET_LOCAL_CID, bind() and loopback transport selection all read it
>  through vsock_registered_transport_cid(), which now takes a netns
>- Add VSOCK_CMD_DEV_NETNS_GET
>---
> Documentation/admin-guide/sysctl/net.rst |  40 +++
> Documentation/netlink/specs/vsock.yaml   |  95 +++++++
> MAINTAINERS                              |   2 +
> drivers/vhost/vsock.c                    |  19 +-
> include/net/af_vsock.h                   |  14 +-
> include/uapi/linux/vsock_netlink.h       |  30 ++
> net/vmw_vsock/Makefile                   |   2 +-
> net/vmw_vsock/af_vsock.c                 | 455 +++++++++++++++++++++++++++++--
> net/vmw_vsock/vsock_nl_gen.c             |  44 +++
> net/vmw_vsock/vsock_nl_gen.h             |  20 ++
> tools/net/ynl/Makefile.deps              |   1 +
> 11 files changed, 698 insertions(+), 24 deletions(-)
>
>diff --git a/Documentation/admin-guide/sysctl/net.rst b/Documentation/admin-guide/sysctl/net.rst
>index fe43e8595958..0d219d80e674 100644
>--- a/Documentation/admin-guide/sysctl/net.rst
>+++ b/Documentation/admin-guide/sysctl/net.rst
>@@ -529,6 +529,46 @@ their hosts. The behavior of VSOCK sockets in a network namespace is determined
> by the namespace's mode (``global`` or ``local``), which controls how CIDs
> (Context IDs) are allocated and how sockets interact across namespaces.
>
>+In a guest, the vsock device owned by the guest-to-host (G2H) transport belongs
>+to one network namespace at a time. The ``VSOCK_CMD_DEV_NETNS_SET`` command of
>+the ``vsock`` netlink family, described in
>+Documentation/netlink/specs/vsock.yaml, moves it to a namespace given by fd or
>+PID, or else to the namespace the request was sent from. It requires
>+``CAP_NET_ADMIN`` in the initial user namespace.
>+The namespace's mode decides who may then use the device:
>+
>+- ``global`` - every ``global`` mode namespace may use it.
>+- ``local`` - only that namespace may use it, which reserves the connection to
>+  the host for it alone.
>+
>+The device starts out in init_net. Until the command is issued, ``global`` mode
>+namespaces behave as they did before it existed. ``local`` mode namespaces
>+still cannot use the device, and its CID is no longer one of their local CIDs.
>+
>+Support is transport dependent. A G2H transport that does not implement the
>+move refuses the command with ``EOPNOTSUPP``. Of the in-tree guest transports,
>+only virtio-vsock implements it.
>+
>+In a namespace that cannot reach the device, the device's CID is not one of its
>+local CIDs, and connections to ``VMADDR_CID_HOST`` (2) fail with
>+``ENETUNREACH``.
>+
>+Connections established before the move, from a namespace that can no longer
>+reach the device, are reset with ``ECONNRESET``, as when the device is removed.
>+Nothing is sent to the peer. A connection still being set up when the device
>+moves is refused with a reset once the peer answers it.
>+
>+An assignment keeps the namespace alive, the same way an open socket does, so
>+deleting that namespace does not move the device. Assigning the device to
>+another namespace, such as init_net, is the only way to undo an assignment, and
>+releases the reference the assignment held on the previous namespace.
>+
>+The move is refused with ``EADDRINUSE`` if a guest registered in the target
>+namespace already answers to the device's CID, since the CID would otherwise
>+name two different peers there. If a loaded H2G transport cannot check that,
>+the move is refused with ``EOPNOTSUPP``. Of the in-tree host transports, only
>+vhost-vsock can.
>+
> ns_mode
> -------
>
>diff --git a/Documentation/netlink/specs/vsock.yaml b/Documentation/netlink/specs/vsock.yaml
>new file mode 100644
>index 000000000000..35c96efa7c27
>--- /dev/null
>+++ b/Documentation/netlink/specs/vsock.yaml
>@@ -0,0 +1,95 @@
>+# SPDX-License-Identifier: ((GPL-2.0 WITH Linux-syscall-note) OR BSD-3-Clause)
>+#
>+# Copyright (c) 2026 Meta Platforms, Inc. and affiliates
>+#
>+---
>+name: vsock
>+
>+doc: |
>+  Control interface for the vsock (AF_VSOCK) core.
>+
>+protocol: genetlink
>+
>+uapi-header: linux/vsock_netlink.h
>+
>+attribute-sets:
>+  -
>+    name: vsock
>+    attributes:
>+      -
>+        name: netns-id
>+        type: s32
>+        doc: |
>+          Network namespace the guest's vsock device is assigned to, as an
>+          nsid relative to the caller.
>+
>+          Absent when the device is in the caller's own namespace, and
>+          NETNSA_NSID_NOT_ASSIGNED when the g2h transport supports netns
>+          assignment and the caller's namespace cannot reach the device under
>+          the mode rules, or when no nsid could be allocated for it.
>+      -
>+        name: netns-fd
>+        type: u32
>+        doc: |
>+          File descriptor of the network namespace to move the guest's vsock
>+          device to.
>+      -
>+        name: netns-pid
>+        type: u32
>+        doc: |
>+          PID of a process in the network namespace to move the guest's vsock
>+          device to.
>+
>+operations:
>+  list:
>+    -
>+      name: dev-netns-set
>+      doc: |
>+        Set the network namespace of the guest's vsock device.
>+
>+        The device is moved to the namespace given by netns-fd or netns-pid,
>+        or to the namespace the request was sent from if neither is given.
>+        It starts out in init_net, and moving it back there is how an
>+        assignment is undone.
>+
>+        A g2h transport that does not support netns assignment returns
>+        EOPNOTSUPP. If the netns assignment would cause a CID collision, it
>+        is rejected with EADDRINUSE.
>+
>+        The namespace's mode decides who may then use the device: a global
>+        mode namespace shares it with every other global mode namespace,
>+        while a local mode namespace reserves it for itself.
>+
>+        Connected sockets in namespaces that can no longer reach the device
>+        after the move are closed with ECONNRESET. Peers are not guaranteed
>+        to be notified via an RST.
>+
>+        The assignment holds a reference on the namespace.
>+
>+        The reply reports the namespace the device was moved to in the same
>+        way as dev-netns-get.
>+      attribute-set: vsock
>+      flags: [admin-perm]
>+      do:
>+        request:
>+          attributes:
>+            - netns-fd
>+            - netns-pid
>+        reply:
>+          attributes:
>+            - netns-id
>+    -
>+      name: dev-netns-get
>+      doc: |
>+        Get the network namespace the guest's vsock device is assigned to.
>+
>+        The namespace is reported as an nsid relative to the caller, so the
>+        attribute is absent when the device is already in the caller's own
>+        namespace. If the g2h transport supports netns assignment, a caller
>+        whose namespace cannot reach the device is told
>+        NETNSA_NSID_NOT_ASSIGNED rather than where the device went.
>+      attribute-set: vsock
>+      do:
>+        reply:
>+          attributes:
>+            - netns-id
>diff --git a/MAINTAINERS b/MAINTAINERS
>index 9336fa93ce38..bbe876d09c3c 100644
>--- a/MAINTAINERS
>+++ b/MAINTAINERS
>@@ -29949,10 +29949,12 @@ R:	Bobby Eshleman <bobbyeshleman@meta.com>
> L:	virtualization@lists.linux.dev
> L:	netdev@vger.kernel.org
> S:	Maintained
>+F:	Documentation/netlink/specs/vsock.yaml
> F:	drivers/net/vsockmon.c
> F:	include/net/af_vsock.h
> F:	include/uapi/linux/vm_sockets.h
> F:	include/uapi/linux/vm_sockets_diag.h
>+F:	include/uapi/linux/vsock_netlink.h
> F:	include/uapi/linux/vsockmon.h
> F:	net/vmw_vsock/
> F:	tools/testing/selftests/vsock/
>diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
>index 0135abe9589f..42e75542fded 100644
>--- a/drivers/vhost/vsock.c
>+++ b/drivers/vhost/vsock.c
>@@ -830,6 +830,7 @@ static int vhost_vsock_dev_release(struct inode *inode, struct file *file)
> static int vhost_vsock_set_cid(struct vhost_vsock *vsock, u64 guest_cid)
> {
> 	struct vhost_vsock *other;
>+	int ret;
>
> 	/* Refuse reserved CIDs */
> 	if (guest_cid <= VMADDR_CID_HOST ||
>@@ -843,15 +844,20 @@ static int vhost_vsock_set_cid(struct vhost_vsock *vsock, u64 guest_cid)
> 	/* Refuse if CID is assigned to the guest->host transport (i.e. nested
> 	 * VM), to make the loopback work.
> 	 */
>-	if (vsock_find_cid(guest_cid))
>-		return -EADDRINUSE;
>+	vsock_cid_lock();
>+
>+	if (__vsock_find_cid(vsock->net, guest_cid)) {
>+		ret = -EADDRINUSE;
>+		goto unlock;
>+	}
>
> 	/* Refuse if CID is already in use */
> 	mutex_lock(&vhost_vsock_mutex);
> 	other = vhost_vsock_get(guest_cid, vsock->net);
> 	if (other && other != vsock) {
> 		mutex_unlock(&vhost_vsock_mutex);
>-		return -EADDRINUSE;
>+		ret = -EADDRINUSE;
>+		goto unlock;
> 	}
>
> 	if (vsock->guest_cid)
>@@ -861,7 +867,12 @@ static int vhost_vsock_set_cid(struct vhost_vsock *vsock, u64 guest_cid)
> 	hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid);
> 	mutex_unlock(&vhost_vsock_mutex);
>
>-	return 0;
>+	ret = 0;
>+
>+unlock:
>+	vsock_cid_unlock();
>+
>+	return ret;
> }
>
> static int vhost_vsock_set_features(struct vhost_vsock *vsock, u64 features)
>diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
>index 2a70b961cb45..ce945a83a919 100644
>--- a/include/net/af_vsock.h
>+++ b/include/net/af_vsock.h
>@@ -9,6 +9,7 @@
> #define __AF_VSOCK_H__
>
> #include <linux/kernel.h>
>+#include <linux/mutex.h>
> #include <linux/workqueue.h>
> #include <net/netns/vsock.h>
> #include <net/sock.h>
>@@ -191,6 +192,9 @@ struct vsock_transport {
>
> 	/* Zero-copy. */
> 	bool (*msgzerocopy_allow)(void);
>+
>+	/* True if the G2H transport honours VSOCK_CMD_DEV_NETNS_SET. */
>+	bool netns_assign_allow;
> };
>
> /**** CORE ****/
>@@ -237,8 +241,16 @@ void vsock_remove_sock(struct vsock_sock *vsk);
> void vsock_for_each_connected_socket(const struct vsock_transport *transport,
> 				     void (*fn)(struct sock *sk));
> int vsock_assign_transport(struct vsock_sock *vsk, struct vsock_sock *psk);
>-bool vsock_find_cid(unsigned int cid);
>+bool vsock_find_cid(struct net *net, unsigned int cid);
>+void vsock_cid_lock(void);
>+void vsock_cid_unlock(void);
>+/* Caller must hold vsock_cid_lock(). */
>+bool __vsock_find_cid(struct net *net, unsigned int cid);
> void vsock_linger(struct sock *sk);
>+struct net *vsock_g2h_net_get(netns_tracker *tracker);
>+bool vsock_g2h_net_eq(const struct net *net);
>+bool vsock_g2h_net_reachable(struct net *net);
>+bool vsock_maybe_set_connected(struct vsock_sock *vsk);
>
> /**** TAP ****/
>
>diff --git a/include/uapi/linux/vsock_netlink.h b/include/uapi/linux/vsock_netlink.h
>new file mode 100644
>index 000000000000..c7e23d0da17e
>--- /dev/null
>+++ b/include/uapi/linux/vsock_netlink.h
>@@ -0,0 +1,30 @@
>+/* SPDX-License-Identifier: ((GPL-2.0 WITH Linux-syscall-note) OR BSD-3-Clause) */
>+/* Do not edit directly, auto-generated from: */
>+/*	Documentation/netlink/specs/vsock.yaml */
>+/* YNL-GEN uapi header */
>+/* To regenerate run: tools/net/ynl/ynl-regen.sh */
>+
>+#ifndef _UAPI_LINUX_VSOCK_NETLINK_H
>+#define _UAPI_LINUX_VSOCK_NETLINK_H
>+
>+#define VSOCK_FAMILY_NAME	"vsock"
>+#define VSOCK_FAMILY_VERSION	1
>+
>+enum {
>+	VSOCK_A_NETNS_ID = 1,
>+	VSOCK_A_NETNS_FD,
>+	VSOCK_A_NETNS_PID,
>+
>+	__VSOCK_A_MAX,
>+	VSOCK_A_MAX = (__VSOCK_A_MAX - 1)
>+};
>+
>+enum {
>+	VSOCK_CMD_DEV_NETNS_SET = 1,
>+	VSOCK_CMD_DEV_NETNS_GET,
>+
>+	__VSOCK_CMD_MAX,
>+	VSOCK_CMD_MAX = (__VSOCK_CMD_MAX - 1)
>+};
>+
>+#endif /* _UAPI_LINUX_VSOCK_NETLINK_H */
>diff --git a/net/vmw_vsock/Makefile b/net/vmw_vsock/Makefile
>index 5da74c4a9f1d..97e2a559e2bf 100644
>--- a/net/vmw_vsock/Makefile
>+++ b/net/vmw_vsock/Makefile
>@@ -7,7 +7,7 @@ obj-$(CONFIG_VIRTIO_VSOCKETS_COMMON) += vmw_vsock_virtio_transport_common.o
> obj-$(CONFIG_HYPERV_VSOCKETS) += hv_sock.o
> obj-$(CONFIG_VSOCKETS_LOOPBACK) += vsock_loopback.o
>
>-vsock-y += af_vsock.o af_vsock_tap.o vsock_addr.o
>+vsock-y += af_vsock.o af_vsock_tap.o vsock_addr.o vsock_nl_gen.o
> vsock-$(CONFIG_BPF_SYSCALL) += vsock_bpf.o
>
> vsock_diag-y += diag.o
>diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
>index 649bdf48d03b..a20446f2c6fb 100644
>--- a/net/vmw_vsock/af_vsock.c
>+++ b/net/vmw_vsock/af_vsock.c
>@@ -130,6 +130,30 @@
>  *       a different transport that *does* support local mode. For
>  *       example, virtio-vsock may not support local mode, but the socket
>  *       may still accept a connection from vhost-vsock which does.
>+ *
>+ * - A guest has a single vsock device, owned by the guest->host transport.
>+ *   The VSOCK_CMD_DEV_NETNS_SET netlink command moves it to a namespace given
>+ *   by fd or PID, or else to the one the request was sent from. It starts
>+ *   out in init_net. The mode rules then decide who may use it, and which
>+ *   namespace packets from the host are delivered to:
>+ *
>+ *   - assigned to a global mode namespace - every global mode namespace may
>+ *     use it.
>+ *   - assigned to a local mode namespace - only that namespace may use it.
>+ *     This is how a nested VM is isolated from the rest of the guest.
>+ *
>+ *   Until the command is issued, global mode namespaces behave as they did
>+ *   before it existed. Local mode namespaces still cannot use the device, and
>+ *   its CID is no longer one of their local CIDs.
>+ *
>+ *   Connections made before an assignment, from a namespace that can no
>+ *   longer reach the device, are reset with ECONNRESET as on device removal.
>+ *   Nothing is sent to the peer.
>+ *
>+ *   The assignment holds a reference on the namespace, the way an open socket
>+ *   does, so deleting that namespace does not move the device: its destruction
>+ *   is deferred until the device moves to another namespace, on another
>+ *   assignment or when the transport unregisters.
>  */
>
> #include <linux/compat.h>
>@@ -161,10 +185,14 @@
> #include <linux/workqueue.h>
> #include <net/sock.h>
> #include <net/af_vsock.h>
>+#include <linux/net_namespace.h>
>+#include <net/genetlink.h>
> #include <net/netns/vsock.h>
> #include <uapi/linux/vm_sockets.h>
> #include <uapi/asm-generic/ioctls.h>
>
>+#include "vsock_nl_gen.h"
>+
> #define VSOCK_NET_MODE_STR_GLOBAL "global"
> #define VSOCK_NET_MODE_STR_LOCAL "local"
>
>@@ -206,8 +234,17 @@ static const struct vsock_transport *transport_g2h;
> static const struct vsock_transport *transport_dgram;
> /* Transport used for local communication */
> static const struct vsock_transport *transport_local;
>+/* Protects transport registration and the g2h device's netns, and is held
>+ * across the reset sweep of an assignment.
>+ */
> static DEFINE_MUTEX(vsock_register_mutex);
>
>+/* Network namespace of the g2h device. Protected by
>+ * vsock_register_mutex/RCU.
>+ */
>+static struct net __rcu *vsock_g2h_net = RCU_INITIALIZER(&init_net);
>+static netns_tracker vsock_g2h_net_tracker;
>+
> /**** UTILS ****/
>
> /* Each bound VSocket is stored in the bind hash table and each connected
>@@ -553,7 +590,42 @@ void vsock_enqueue_accept(struct sock *listener, struct sock *connected)
> }
> EXPORT_SYMBOL_GPL(vsock_enqueue_accept);
>
>-static bool vsock_use_local_transport(unsigned int remote_cid)
>+/* Return true if @t honours namespace assignment. One that does not keeps the
>+ * reachability rules it had before VSOCK_CMD_DEV_NETNS_SET existed.
>+ */
>+static bool vsock_net_assignable(const struct vsock_transport *t)
>+{
>+	return t && t->netns_assign_allow;
>+}
>+
>+static bool vsock_g2h_unreachable(const struct vsock_transport *t,
>+				  struct net *net)
>+{
>+	return t == transport_g2h && vsock_net_assignable(t) &&
>+	       !vsock_g2h_net_reachable(net);
>+}
>+
>+/* Return the CID of the transport in @transport, as seen from @net.
>+ *
>+ * Returns VMADDR_CID_ANY if the transport supports net assignment but is not
>+ * reachable from the net.
>+ */
>+static u32
>+__vsock_registered_transport_cid(const struct vsock_transport **transport,
>+				 struct net *net)
>+{
>+	lockdep_assert_held(&vsock_register_mutex);
>+
>+	if (!*transport)
>+		return VMADDR_CID_ANY;
>+
>+	if (vsock_g2h_unreachable(*transport, net))
>+		return VMADDR_CID_ANY;
>+
>+	return (*transport)->get_local_cid();
>+}
>+
>+static bool vsock_use_local_transport(struct net *net, unsigned int remote_cid)
> {
> 	lockdep_assert_held(&vsock_register_mutex);
>
>@@ -563,11 +635,11 @@ static bool vsock_use_local_transport(unsigned int remote_cid)
> 	if (remote_cid == VMADDR_CID_LOCAL)
> 		return true;
>
>-	if (transport_g2h) {
>-		return remote_cid == transport_g2h->get_local_cid();
>-	} else {
>-		return remote_cid == VMADDR_CID_HOST;
>-	}
>+	if (transport_g2h)
>+		return !vsock_g2h_unreachable(transport_g2h, net) &&
>+		       remote_cid == transport_g2h->get_local_cid();
>+
>+	return remote_cid == VMADDR_CID_HOST;
> }
>
> static void vsock_deassign_transport(struct vsock_sock *vsk)
>@@ -626,7 +698,7 @@ int vsock_assign_transport(struct vsock_sock *vsk, struct vsock_sock *psk)
> 		break;
> 	case SOCK_STREAM:
> 	case SOCK_SEQPACKET:
>-		if (vsock_use_local_transport(remote_cid))
>+		if (vsock_use_local_transport(sock_net(sk), remote_cid))
> 			new_transport = transport_local;
> 		else if (remote_cid <= VMADDR_CID_HOST ||
> 			 (remote_flags & VMADDR_FLAG_TO_HOST))
>@@ -651,6 +723,11 @@ int vsock_assign_transport(struct vsock_sock *vsk, struct vsock_sock *psk)
> 		goto err;
> 	}
>
>+	if (vsock_g2h_unreachable(new_transport, sock_net(sk))) {
>+		ret = -ENETUNREACH;
>+		goto err;
>+	}
>+
> 	if (vsk->transport && vsk->transport == new_transport) {
> 		ret = 0;
> 		goto err;
>@@ -717,21 +794,39 @@ EXPORT_SYMBOL_GPL(vsock_assign_transport);
>  * Provide safe access to static transport_{h2g,g2h,dgram,local} callbacks.
>  * Otherwise we may race with module removal. Do not use on `vsk->transport`.
>  */
>-static u32 vsock_registered_transport_cid(const struct vsock_transport **transport)
>+static u32
>+vsock_registered_transport_cid(const struct vsock_transport **transport,
>+			       struct net *net)
> {
>-	u32 cid = VMADDR_CID_ANY;
>+	u32 cid;
>
> 	mutex_lock(&vsock_register_mutex);
>-	if (*transport)
>-		cid = (*transport)->get_local_cid();
>+	cid = __vsock_registered_transport_cid(transport, net);
> 	mutex_unlock(&vsock_register_mutex);
>
> 	return cid;
> }
>
>-bool vsock_find_cid(unsigned int cid)
>+/* Keep the CIDs checked by __vsock_find_cid() stable: transport registration
>+ * and g2h device netns assignment both wait for vsock_cid_unlock().
>+ */
>+void vsock_cid_lock(void)
> {
>-	if (cid == vsock_registered_transport_cid(&transport_g2h))
>+	mutex_lock(&vsock_register_mutex);
>+}
>+EXPORT_SYMBOL_GPL(vsock_cid_lock);
>+
>+void vsock_cid_unlock(void)
>+{
>+	mutex_unlock(&vsock_register_mutex);
>+}
>+EXPORT_SYMBOL_GPL(vsock_cid_unlock);
>+
>+bool __vsock_find_cid(struct net *net, unsigned int cid)
>+{
>+	lockdep_assert_held(&vsock_register_mutex);
>+
>+	if (cid == __vsock_registered_transport_cid(&transport_g2h, net))
> 		return true;
>
> 	if (transport_h2g && cid == VMADDR_CID_HOST)
>@@ -742,8 +837,236 @@ bool vsock_find_cid(unsigned int cid)
>
> 	return false;
> }
>+EXPORT_SYMBOL_GPL(__vsock_find_cid);
>+
>+bool vsock_find_cid(struct net *net, unsigned int cid)
>+{
>+	bool found;
>+
>+	mutex_lock(&vsock_register_mutex);
>+	found = __vsock_find_cid(net, cid);
>+	mutex_unlock(&vsock_register_mutex);
>+
>+	return found;
>+}
> EXPORT_SYMBOL_GPL(vsock_find_cid);
>
>+/* Return the namespace the g2h device is assigned to, with a reference held.
>+ *
>+ * The assignment itself holds a reference, so the namespace cannot be going
>+ * away here and this never fails.
>+ */
>+struct net *vsock_g2h_net_get(netns_tracker *tracker)
>+{
>+	struct net *net;
>+
>+	rcu_read_lock();
>+	net = rcu_dereference(vsock_g2h_net);
>+	get_net_track(net, tracker, GFP_ATOMIC);
>+	rcu_read_unlock();
>+
>+	return net;
>+}
>+EXPORT_SYMBOL_GPL(vsock_g2h_net_get);
>+
>+/* True if @net is still the namespace the device is assigned to. Cheap enough
>+ * to call per packet on the RX path.
>+ */
>+bool vsock_g2h_net_eq(const struct net *net)
>+{
>+	return rcu_access_pointer(vsock_g2h_net) == net;
>+}
>+EXPORT_SYMBOL_GPL(vsock_g2h_net_eq);
>+
>+bool vsock_g2h_net_reachable(struct net *net)
>+{
>+	bool reachable;
>+
>+	rcu_read_lock();
>+	reachable = vsock_net_check_mode(net, rcu_dereference(vsock_g2h_net));
>+	rcu_read_unlock();
>+
>+	return reachable;
>+}
>+EXPORT_SYMBOL_GPL(vsock_g2h_net_reachable);
>+
>+static bool vsock_g2h_reachable_sk(struct vsock_sock *vsk)
>+{
>+	if (!vsock_net_assignable(vsk->transport))
>+		return true;
>+
>+	return vsock_g2h_net_reachable(sock_net(sk_vsock(vsk)));
>+}
>+
>+/* Move @vsk to TCP_ESTABLISHED and into the connected table, unless the device
>+ * has moved to a namespace @vsk cannot reach. Returns false without doing
>+ * either in that case.
>+ *
>+ * The reset sweep walks the same table under the same lock, so an assign
>+ * cannot land between the check and the insert: either the sweep finds @vsk
>+ * and resets it, or @vsk is never added.
>+ */
>+bool vsock_maybe_set_connected(struct vsock_sock *vsk)
>+{
>+	struct list_head *list;
>+	bool reachable;
>+
>+	list = vsock_connected_sockets(&vsk->remote_addr, &vsk->local_addr);
>+
>+	spin_lock_bh(&vsock_table_lock);
>+	reachable = vsock_g2h_reachable_sk(vsk);
>+	if (reachable) {
>+		sk_vsock(vsk)->sk_state = TCP_ESTABLISHED;
>+		__vsock_insert_connected(list, vsk);
>+	}
>+	spin_unlock_bh(&vsock_table_lock);
>+
>+	return reachable;
>+}
>+EXPORT_SYMBOL_GPL(vsock_maybe_set_connected);
>+
>+/* Reset @sk if it can no longer reach the g2h device, as an unplug of the
>+ * device does (see virtio_vsock_reset_sock()).
>+ */
>+static void vsock_g2h_reset_unreachable_sk(struct sock *sk)
>+{
>+	if (sk->sk_state == TCP_CLOSE || vsock_g2h_reachable_sk(vsock_sk(sk)))
>+		return;
>+
>+	sk->sk_state = TCP_CLOSE;
>+	sk->sk_err = ECONNRESET;
>+	sk_error_report(sk);
>+}
>+
>+/* Point the g2h device at @net, taking the reference that keeps @net alive,
>+ * and return the namespace it leaves behind.
>+ */
>+static struct net *vsock_g2h_net_swap(struct net *net, netns_tracker *old)
>+{
>+	lockdep_assert_held(&vsock_register_mutex);
>+
>+	*old = vsock_g2h_net_tracker;
>+	get_net_track(net, &vsock_g2h_net_tracker, GFP_KERNEL);
>+
>+	return rcu_replace_pointer(vsock_g2h_net, net,
>+				   lockdep_is_held(&vsock_register_mutex));
>+}
>+
>+/* Drop the namespace the device just left, once the readers that may still
>+ * see it in vsock_g2h_net_get() are gone. Runs without the mutex held.
>+ */
>+static void vsock_g2h_net_release(struct net *old, netns_tracker *tracker)
>+{
>+	synchronize_rcu();
>+	put_net_track(old, tracker);
>+}
>+
>+static int vsock_nl_dev_netns_fill(struct sk_buff *msg, struct genl_info *info,
>+				   struct net *g2h)
>+{
>+	struct net *net = genl_info_net(info);
>+	bool equal;
>+	void *hdr;
>+	s32 id;
>+
>+	lockdep_assert_held(&vsock_register_mutex);
>+
>+	equal = net_eq(net, g2h);
>+	if (!equal) {
>+		if (vsock_net_assignable(transport_g2h) &&
>+		    !vsock_net_check_mode(net, g2h))
>+			id = NETNSA_NSID_NOT_ASSIGNED;
>+		else
>+			id = peernet2id_alloc(net, g2h, GFP_KERNEL);
>+	}
>+
>+	hdr = genlmsg_iput(msg, info);
>+	if (!hdr)
>+		return -EMSGSIZE;
>+
>+	if (!equal && nla_put_s32(msg, VSOCK_A_NETNS_ID, id)) {
>+		genlmsg_cancel(msg, hdr);
>+		return -EMSGSIZE;
>+	}
>+
>+	genlmsg_end(msg, hdr);
>+
>+	return 0;
>+}
>+
>+/* Move the g2h device to @net, which keeps @net alive until the device leaves
>+ * again. Returns -ENODEV if no g2h transport is loaded, -EOPNOTSUPP if the
>+ * loaded one cannot be moved, and -EADDRINUSE if a guest in @net already uses
>+ * the device's CID.
>+ */
>+static int vsock_g2h_net_assign(struct net *net, struct sk_buff *msg,
>+				struct genl_info *info)
>+{
>+	struct netlink_ext_ack *extack = info->extack;
>+	netns_tracker old_tracker;
>+	struct net *old;
>+	int ret;
>+
>+	mutex_lock(&vsock_register_mutex);
>+
>+	ret = -ENODEV;
>+	if (!transport_g2h) {
>+		NL_SET_ERR_MSG(extack, "no guest-to-host transport is loaded");
>+		goto unlock;
>+	}
>+
>+	ret = -EOPNOTSUPP;
>+	if (!vsock_net_assignable(transport_g2h)) {
>+		NL_SET_ERR_MSG(extack,
>+			       "the loaded guest-to-host transport does not support namespace assignment");
>+		goto unlock;
>+	}
>+
>+	if (transport_h2g && !transport_h2g->has_remote_cid) {
>+		NL_SET_ERR_MSG(extack,
>+			       "the loaded host-to-guest transport cannot check the device's CID");
>+		goto unlock;
>+	}
>+
>+	ret = -EADDRINUSE;
>+	if (transport_h2g &&
>+	    transport_h2g->has_remote_cid(net,
>+					  transport_g2h->get_local_cid())) {
>+		NL_SET_ERR_MSG(extack,
>+			       "a guest in the target namespace already uses the device's CID");
>+		goto unlock;
>+	}
>+
>+	ret = vsock_nl_dev_netns_fill(msg, info, net);
>+	if (ret)
>+		goto unlock;
>+
>+	ret = genlmsg_reply(msg, info);
>+	msg = NULL;
>+	if (ret)
>+		goto unlock;
>+
>+	old = vsock_g2h_net_swap(net, &old_tracker);
>+
>+	/* See vsock_maybe_set_connected() comment about synchronizing with
>+	 * connecting sockets.
>+	 */
>+	vsock_for_each_connected_socket(transport_g2h,
>+					vsock_g2h_reset_unreachable_sk);
>+
>+	mutex_unlock(&vsock_register_mutex);
>+
>+	vsock_g2h_net_release(old, &old_tracker);
>+
>+	return 0;
>+
>+unlock:
>+	mutex_unlock(&vsock_register_mutex);
>+	nlmsg_free(msg);
>+
>+	return ret;
>+}
>+
> static struct sock *vsock_dequeue_accept(struct sock *listener)
> {
> 	struct vsock_sock *vlistener;
>@@ -910,7 +1233,8 @@ static int __vsock_bind(struct sock *sk, struct sockaddr_vm *addr)
> 	 * like AF_INET prevents binding to a non-local IP address (in most
> 	 * cases), we only allow binding to a local CID.
> 	 */
>-	if (addr->svm_cid != VMADDR_CID_ANY && !vsock_find_cid(addr->svm_cid))
>+	if (addr->svm_cid != VMADDR_CID_ANY &&
>+	    !vsock_find_cid(sock_net(sk_vsock(vsk)), addr->svm_cid))
> 		return -EADDRNOTAVAIL;
>
> 	switch (sk->sk_socket->type) {
>@@ -2867,6 +3191,7 @@ static long vsock_dev_do_ioctl(struct file *filp,
> 			       unsigned int cmd, void __user *ptr)
> {
> 	u32 __user *p = ptr;
>+	struct net *net;
> 	int retval = 0;
> 	u32 cid;
>
>@@ -2875,11 +3200,14 @@ static long vsock_dev_do_ioctl(struct file *filp,
> 		/* To be compatible with the VMCI behavior, we prioritize the
> 		 * guest CID instead of well-know host CID (VMADDR_CID_HOST).
> 		 */
>-		cid = vsock_registered_transport_cid(&transport_g2h);
>+		net = current->nsproxy->net_ns;
>+		cid = vsock_registered_transport_cid(&transport_g2h, net);
> 		if (cid == VMADDR_CID_ANY)
>-			cid = vsock_registered_transport_cid(&transport_h2g);
>+			cid = vsock_registered_transport_cid(&transport_h2g,
>+							     net);
> 		if (cid == VMADDR_CID_ANY)
>-			cid = vsock_registered_transport_cid(&transport_local);
>+			cid = vsock_registered_transport_cid(&transport_local,
>+							     net);
>
> 		if (put_user(cid, p) != 0)
> 			retval = -EFAULT;
>@@ -2920,6 +3248,73 @@ static struct miscdevice vsock_device = {
> 	.fops		= &vsock_device_ops,
> };
>
>+int vsock_nl_dev_netns_get_doit(struct sk_buff *skb, struct genl_info *info)
>+{
>+	struct sk_buff *msg;
>+	struct net *g2h;
>+	int err;
>+
>+	msg = genlmsg_new(NLMSG_GOODSIZE, GFP_KERNEL);
>+	if (!msg)
>+		return -ENOMEM;
>+
>+	mutex_lock(&vsock_register_mutex);
>+	g2h = rcu_dereference_protected(vsock_g2h_net,
>+					lockdep_is_held(&vsock_register_mutex));
>+	if (transport_g2h) {
>+		err = vsock_nl_dev_netns_fill(msg, info, g2h);
>+	} else {
>+		NL_SET_ERR_MSG(info->extack,
>+			       "no guest-to-host transport is loaded");
>+		err = -ENODEV;
>+	}
>+	mutex_unlock(&vsock_register_mutex);
>+
>+	if (err) {
>+		nlmsg_free(msg);
>+		return err;
>+	}
>+
>+	return genlmsg_reply(msg, info);
>+}
>+
>+int vsock_nl_dev_netns_set_doit(struct sk_buff *skb, struct genl_info *info)
>+{
>+	struct nlattr *pid_attr = info->attrs[VSOCK_A_NETNS_PID];
>+	struct nlattr *fd_attr = info->attrs[VSOCK_A_NETNS_FD];
>+	struct sk_buff *msg;
>+	struct net *net;
>+	int err;
>+
>+	if (fd_attr && pid_attr) {
>+		NL_SET_ERR_MSG(info->extack,
>+			       "netns-fd and netns-pid are mutually exclusive");
>+		return -EINVAL;
>+	}
>+
>+	if (fd_attr)
>+		net = get_net_ns_by_fd(nla_get_u32(fd_attr));
>+	else if (pid_attr)
>+		net = get_net_ns_by_pid(nla_get_u32(pid_attr));
>+	else
>+		net = get_net(genl_info_net(info));
>+	if (IS_ERR(net)) {
>+		NL_SET_BAD_ATTR(info->extack, fd_attr ?: pid_attr);
>+		return PTR_ERR(net);
>+	}
>+
>+	msg = genlmsg_new(NLMSG_GOODSIZE, GFP_KERNEL);
>+	if (!msg) {
>+		put_net(net);
>+		return -ENOMEM;
>+	}
>+
>+	err = vsock_g2h_net_assign(net, msg, info);
>+	put_net(net);
>+
>+	return err;
>+}
>+
> static int __vsock_net_mode_string(const struct ctl_table *table, int write,
> 				   void *buffer, size_t *lenp, loff_t *ppos,
> 				   enum vsock_net_mode mode,
>@@ -3135,6 +3530,8 @@ static int __init vsock_init(void)
>
> 	vsock_init_tables();
>
>+	get_net_track(&init_net, &vsock_g2h_net_tracker, GFP_KERNEL);
>+
> 	vsock_proto.owner = THIS_MODULE;
> 	vsock_device.minor = MISC_DYNAMIC_MINOR;
> 	err = misc_register(&vsock_device);
>@@ -3161,10 +3558,18 @@ static int __init vsock_init(void)
> 		goto err_unregister_sock;
> 	}
>
>+	err = genl_register_family(&vsock_nl_family);
>+	if (err) {
>+		pr_err("Cannot register vsock netlink family: %d\n", err);
>+		goto err_unregister_pernet;
>+	}
>+
> 	vsock_bpf_build_proto();
>
> 	return 0;
>
>+err_unregister_pernet:
>+	unregister_pernet_subsys(&vsock_pernet_ops);
> err_unregister_sock:
> 	sock_unregister(AF_VSOCK);
> err_unregister_proto:
>@@ -3172,15 +3577,20 @@ static int __init vsock_init(void)
> err_deregister_misc:
> 	misc_deregister(&vsock_device);
> err_reset_transport:
>+	put_net_track(&init_net, &vsock_g2h_net_tracker);
> 	return err;
> }
>
> static void __exit vsock_exit(void)
> {
>+	genl_unregister_family(&vsock_nl_family);
> 	misc_deregister(&vsock_device);
> 	sock_unregister(AF_VSOCK);
> 	proto_unregister(&vsock_proto);
> 	unregister_pernet_subsys(&vsock_pernet_ops);
>+
>+	put_net_track(rcu_dereference_protected(vsock_g2h_net, true),
>+		      &vsock_g2h_net_tracker);
> }
>
> const struct vsock_transport *vsock_core_get_transport(struct vsock_sock *vsk)
>@@ -3247,13 +3657,18 @@ EXPORT_SYMBOL_GPL(vsock_core_register);
>
> void vsock_core_unregister(const struct vsock_transport *t)
> {
>+	netns_tracker old_tracker;
>+	struct net *old = NULL;
>+
> 	mutex_lock(&vsock_register_mutex);
>
> 	if (transport_h2g == t)
> 		transport_h2g = NULL;
>
>-	if (transport_g2h == t)
>+	if (transport_g2h == t) {
> 		transport_g2h = NULL;
>+		old = vsock_g2h_net_swap(&init_net, &old_tracker);

IIUC here the device goes back to init_net without the has_remote_cid() 
check that vsock_g2h_net_assign() does. If, while the device was in a 
local netns, a vhost guest in a global netns took the device's CID 
(vhost_vsock_set_cid() allows it, since the g2h CID is not visible from 
there), after reloading the virtio transport we end up with the same 
collision that assign refuses with EADDRINUSE. Is that acceptable as a 
corner case (maybe worth a comment/doc note), or should we handle it 
somehow?

>+	}
>
> 	if (transport_dgram == t)
> 		transport_dgram = NULL;
>@@ -3262,6 +3677,10 @@ void vsock_core_unregister(const struct vsock_transport *t)
> 		transport_local = NULL;
>
> 	mutex_unlock(&vsock_register_mutex);
>+
>+	/* The device is gone, so release the namespace it was holding. */
>+	if (old)
>+		vsock_g2h_net_release(old, &old_tracker);
> }
> EXPORT_SYMBOL_GPL(vsock_core_unregister);
>

Note: the following nits were flagged by an LLM-based review, please
double check:

- After this patch vhost_vsock_set_cid() calls __vsock_find_cid(), so
   the only remaining user of vsock_find_cid() seems to be vsock_bind()
   in af_vsock.c. If so, the EXPORT_SYMBOL_GPL() and the declaration in
   include/net/af_vsock.h can be dropped and the function made static.
- #include <linux/mutex.h> is added to include/net/af_vsock.h, but
   nothing in the header seems to use a mutex (vsock_cid_lock()/unlock()
   are plain function declarations). Is it still needed, or a leftover
   from an earlier version?

Thanks,
Stefano
