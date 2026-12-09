Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834474;
	b=G0cR72vLcCQWrEehql6DxbI33jgLKi9SvFGd9kSkHeiZsXDiXBoZ2FsF46op1Lk5Zz5c
	 r/phhGLzbme/vaeAZkPe3zVsSDNzRFGyOumxrDsLiwavwbz0j5A18e78P95FUUcRkMJ3H
	 O1iaEi64HcIkkQH5c1nPQLT6SPzC2/hXACmUj8wL3FMvhuWC37yuL84lx+QEYRmMZUgfG
	 o3u91l0yE8Yg9VqHJpyocbBexTIFckfHfBogD+1lvjEnDyKdsL/Ct6dnptUghb8v+9jG4
	 yCJFPT/gYqEQ2Jr36rocEHWODOqFR05tw0iwRerV51T+Zvvf2EWoBa+AZghG2GmCeRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834474;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Transfer-Encoding;
	bh=R+XDtMtPcmFzMQoRXWUudf0u/k1VnAmB2fNhI6/ji1o=;
	b=VD6lA9cXLjxP1QDLwyQKC8uioQbJGMchQrlOc5eMTA7viUHIl+2WbpJcW+OT0ja6SOwl
	 wHDx1EH0J+mKH/zxVIU/iUx3oNruf9t2GEusSLs0JORR8yfAqKCufEMiYIBoMozEdeF9A
	 ceW6vgyxR/KOZeo8ZgF/ugzxAdskD0MEwOIPVGy/0VIQiEFj9s7gHTd/TJrYXk+NrJ0uS
	 V0nYObsWk5+08lwcwAlKgMlp0YWL2luLMwsLd/Vjcs1B5jz7Ryj3qz7rq2oOBPN2GCGd/
	 OcogVPdF6a3CNjFtx/c7oslT7mWlOIDBoAl9n4KSvj3n8u6YwSloWV/eroa8gNtgUag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GSqNqwRl;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DA4606A31D
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 16:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38DA4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GSqNqwRl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796834474;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=R+XDtMtPcmFzMQoRXWUudf0u/k1VnAmB2fNhI6/ji1o=;
	b=GSqNqwRlOvfJmey0oWdYwP56U5DGEfv3gMW4KeLus0VfyWWRZzV1ykoU7ehS5idCzWJWvM
	W/b7oAbYKWxMveomRh40X0P1wBF1+aYRh8FV/zb4xaZTePnpLnzpzcq+jK0HQiKqojrn+F
	kZjIN9vAh1TlHoBDCOieEvRytdU+rCs=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-532-TfbComjCOBW_2va0JngVgw-1; Wed,
 9 Dec 2026 16:41:11 +0000
X-MC-Unique: TfbComjCOBW_2va0JngVgw-1
X-Mimecast-MFC-AGG-ID: TfbComjCOBW_2va0JngVgw_1796834469
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 31DC919DDBFF;
	Wed,  9 Dec 2026 16:41:09 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3E2511803AC6;
	Wed,  9 Dec 2026 16:41:05 +0000 (UTC)
From: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
To: mst@redhat.com
Cc: Dragos Tatulea DE <dtatulea@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Yongji Xie <xieyongji@bytedance.com>,
	netdev <netdev@vger.kernel.org>,
	virtualization@lists.linux.dev,
	Jason Wang <jasowangio@gmail.com>,
	Maxime Coquelin <mcoqueli@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Subject: [RFC 0/4] virtio_net: send coalescing CVQ commands without rtnl and allow them in VDUSE
Date: Wed,  9 Dec 2026 17:41:00 +0100
Message-ID: <20261209164104.205631-1-eperezma@redhat.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: hQzv554WQ-YiWzqMy1BDYT7cBZV4njtj6tYfRvaZXlA_1796834469
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

VDUSE does not accept VIRTIO_NET_F_CTRL_VQ since commit 56e71885b034
("vduse: Temporarily fail if control queue feature requested").
virtio-net waits forever for the device to answer a control virtqueue
command, often while holding rtnl_lock, so a userspace device that never
answers could block rtnl_lock forever.

This series stops holding rtnl_lock while virtio-net sends the
notification coalescing commands, by moving virtio-net to the netdev
instance lock, and allows VDUSE devices with VIRTIO_NET_F_CTRL_VQ when
they only use control virtqueue features whose commands are never sent
with rtnl_lock held.

- Patch 1 converts virtio-net to ndo_set_rx_mode_async, which the core
  requires before a driver can use the instance lock. It follows the
  IPoIB conversion: the callback only schedules the existing rx mode
  work.

- Patch 2 protects the DIM profiles that ethtool updates with the
  instance lock instead of rtnl_lock for drivers that use it, so
  coalescing can run without rtnl_lock.

- Patch 3 moves virtio-net to the instance lock. Interrupt coalescing,
  ring resizing, RSS and link settings, and the ethtool GET operations,
  no longer hold rtnl_lock. set_channels keeps it, and so do XDP,
  features and MAC address changes, as the core still calls them with
  rtnl_lock held.

- Patch 4 allows VDUSE devices with VIRTIO_NET_F_CTRL_VQ together with
  VIRTIO_NET_F_NOTF_COAL, VIRTIO_NET_F_VQ_NOTF_COAL and
  VIRTIO_NET_F_GUEST_ANNOUNCE, using an allowlist so new features are
  not allowed by mistake.

The check uses an allowlist: when a device asks for
VIRTIO_NET_F_CTRL_VQ, every feature it offers must be in the list.
Unknown features, including future ones, are rejected, so a new
feature that sends commands with rtnl_lock held is not allowed by
mistake. Devices without VIRTIO_NET_F_CTRL_VQ are not affected, as
virtio-net sends them no control virtqueue command. The check can
become a denylist once virtio-net keeps a reliable list of the
features that need rtnl_lock.

The next step is to allow VIRTIO_NET_F_CTRL_MAC_ADDR and
VIRTIO_NET_F_MQ. Coalescing goes first because it needs fewer changes.

RFC:
===
A VDUSE device offering VIRTIO_NET_F_CTRL_VQ, VIRTIO_NET_F_NOTF_COAL,
VIRTIO_NET_F_GUEST_ANNOUNCE and VIRTIO_NET_F_STATUS can still make
virtio-net hold rtnl_lock forever, blocking the network configuration of
the whole system. The net core takes rtnl lock or vdpa lock and wait for
the workqueue to finish:

- ethtool -C keeps the netdev instance lock while its command is stuck.
  Closing the device, and unregistering it when the device is removed,
  take rtnl_lock and then the instance lock, so they wait for it with
  rtnl_lock held.

- The link announce acknowledgment is sent from the config work, and
  the DIM work sends per queue coalescing commands. virtnet_close() waits
  for both works with cancel_work_sync() while holding rtnl_lock, and
  virtnet_remove() waits for the config work with flush_work() while
  holding the global vdpa_dev_lock.

These steps reproduce the issue with a VDUSE device that does not reply
to those commands:
- ethtool -C eth1 rx-usecs 50 & # VDUSE never replies
- ip link set eth1 down &       # waits for the instance lock, rtnl held
- ip link show                  # hangs

Maybe we can break the device after a timeout only in these teardown
paths?

Eugenio Pérez (4):
  virtio_net: convert to ndo_set_rx_mode_async
  net: protect DIM profiles with the netdev ops lock
  virtio_net: request ops lock
  vduse: allow the virtio-net control virtqueue for coalescing

 drivers/net/virtio_net.c           | 37 ++++++++++++++++++++-------
 drivers/vdpa/vdpa_user/vduse_dev.c | 41 +++++++++++++++++++++++++++++-
 lib/dim/net_dim.c                  |  8 +++---
 net/ethtool/coalesce.c             |  3 ++-
 4 files changed, 74 insertions(+), 15 deletions(-)

--
2.56.1

