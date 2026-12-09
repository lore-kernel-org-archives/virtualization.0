Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834802;
	b=OIPZMaz/7ASZvFcehsmy5dPVLopbMIFmsODg1SqeeMwHCO3MChWuY8O2qt/Ii3XcESBz
	 Qn2rjjEusIlOWy+uks0YBGBHhBgsXenYJ+bDUg5hQtyahjJOot3+YwydJ93bKXGm7fb5Z
	 W7sezcsY999voaLxRtud5RqpxjtrbIXPuS1yIBR/qKQFbQvLs4vefRIKaMegxEcwSLaPy
	 zke5KqacOfWlu8PjPlcmlt5h1uPmWw4k5DThQ8xWj5wvVHVZsoMChGlWxpKfCQ+wwN2wt
	 j//jRwxQCx+QjEQXy8Or2HgoXoVFUzFw4Y9+NldOVrCUaO01xAzwbMT3HS5sNTvGDdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834802;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=C9bLsCvdb6W99rvIFQOVJr6S+i9JF/ZeX+oTqkPrXPI=;
	b=C2pXqUGH56kKniiDAd/Uc27w+G18rhKc4lPcyDh9ZJ1Y57wvHxuxDvBDpSfMvcwMf3v1
	 YpEGcn4IHjmH6Dq3KeuhIVCJM6vjc2A5eIThhDuPeEmLDFsmpAyWnIhMi7NDfvpj9llFa
	 mCojYVZGp6T3sKknL8N0pLotODNBC0/DY0uMWG5VWBR5G8sJwrjZImJ/dk7gpJ4klMZCF
	 SqYOl++w1n2bdif83amRKe0fgy9E+kR8kuG/YH83xVAEHxai3Y7WZaVFQYP8LMd/ZhvCB
	 nX9sjeZ+Amr5Kv7xYscrZCQubiMTmnTePgpKGoVTvCQtn+dOI0Ntgm5IWSSGGAczJNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NqpFzUFx;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A37F606A33B
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 16:46:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A37F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NqpFzUFx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796834801;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C9bLsCvdb6W99rvIFQOVJr6S+i9JF/ZeX+oTqkPrXPI=;
	b=NqpFzUFxETH6dblkxI1oeLna2QtfRl0wPh+nXWZb1DLRpMdMW/h9FQogwfBxhifqacyFqU
	qbhZ0BiMCgNlLCEQ1DnXXo7e0Yc4NQwZxdLqNFJFpyvDHMA6PjBP3y8rj5tb25YXRu2Ba+
	J4YiE0AmOMNEUMoQjI/Rbd5cnIiEC5Y=
X-MC-Rep: binary re single
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-206-A_neMv_wOX--CPRuvQ4NBw-1; Wed, 9 Dec 2026 16:46:38 +0000
X-MC-Unique: A_neMv_wOX--CPRuvQ4NBw-1
X-Mimecast-MFC-AGG-ID: A_neMv_wOX--CPRuvQ4NBw_1796834798
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b0e878f574so551327b3.1
        for <virtualization@lists.linux.dev>; Wed, 09 Dec 2026 08:46:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834798; x=1797439598;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9bLsCvdb6W99rvIFQOVJr6S+i9JF/ZeX+oTqkPrXPI=;
        b=JqyvRimHnif95asiILD9LtjcP2/kEHISne48D6/Lb8NdRVM9rO07H8q9+4R+d2ZSpz
         9g8ZxkkGtbbEBZOw4tg6NjSjFrnLFVlHyCusDR83h2IK07vUi5dl+/C3fFMpJ7Kid+9R
         nZa40ZKQDjQI8Geavt3zrJf7ubfwBiHq0xc1X3uQncSqH7fXKf7IIMF9bgJ9xemDEYNp
         xM0hPCz/rbNpRTM304nXpCOmU9bh0uLJgf12ndG9z9wNQMEOpQncL/mdM9+Hvoh0s/BK
         WZ0PNQWkTEHq/m1uyyOrq7L+Fi2QcZ64gpC9UTVOXRFrr71aW7Ucetj2YxY5XlVoujgz
         aHIA==
X-Forwarded-Encrypted: i=1; AL+hErHB4OmOhgQO6nX4tdRI8WUCHoP5fT1zCx5/CE7pt6hqsYOKq2FshFI/F/K5Mu7NkZ8IhGK1hCVu5K6S9lZL3w==@lists.linux.dev
X-Gm-Message-State: APuU4Z+9j84ZzQlyri7XG+iaP7k9wq6byWAGD+QcG6FtaIdcqpK7HZ9e
	Jt45bjPTWpb6RrcRJsIkCfeJm/gImwrQ7PyMjAzJyXh8umFVBN858Bmd/5C9t7M7JsB+QLd/Kyh
	CjXrv6AmpBsbHnsqR6c50ce3fBq5Rf6fD6iRBbSgIq/DxwKyJnk59VVg06eSURWxS7wGyX/okxr
	2WdcZkqUYomnNaGeycZpocqiZcz/tuIRklEMYlBUoFaS0=
X-Gm-Gg: AZFdTZcbs+Z7XUwOUNAp+4TeSAHAcj76IqymjkXOgxFs8FzrTNJ5DFy5xxfFucwfwle
	uALsLdZ09hv1XyJmENjS5/fqs7NLlMuJSy1uyYQW6ijV6f3zCBrgpDf99e0YQwex43cYAOvs8FK
	+3osk65plwTX2HDtmijylsPve0xqRow5e1RVAahsY3zo9gUTEwxKK/hHUBkShaXEr1beP9TcnW6
	6okew51oIhZfjRthbdUVKoomwk0EDp83Pkhk0k87OXPenCk2G/2zNPhRN4=
X-Received: by 2002:a05:690c:6210:b0:8b3:b779:fb2c with SMTP id 00721157ae682-8b7487335b8mr109397b3.29.1796834797610;
        Wed, 09 Dec 2026 08:46:37 -0800 (PST)
X-Received: by 2002:a05:690c:6210:b0:8b3:b779:fb2c with SMTP id
 00721157ae682-8b7487335b8mr109257b3.29.1796834797158; Wed, 09 Dec 2026
 08:46:37 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261209164104.205631-1-eperezma@redhat.com>
In-Reply-To: <20261209164104.205631-1-eperezma@redhat.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Wed, 9 Dec 2026 17:46:00 +0100
X-Gm-Features: Aa3M54r0fK5Ajn-V3-0c06m983p1VSzAIJZ_jFwEQsPP61PiA4FM6_e31q5YQdg
Message-ID: <CAJaqyWc6deOt08sxCcXOmvXO-Xht8OxLLrkYbyZbu_cqxJZVKA@mail.gmail.com>
Subject: Re: [RFC 0/4] virtio_net: send coalescing CVQ commands without rtnl
 and allow them in VDUSE
To: mst@redhat.com
Cc: Dragos Tatulea DE <dtatulea@nvidia.com>, linux-kernel@vger.kernel.org, 
	Paolo Abeni <pabeni@redhat.com>, Yongji Xie <xieyongji@bytedance.com>, 
	netdev <netdev@vger.kernel.org>, virtualization@lists.linux.dev, 
	Jason Wang <jasowangio@gmail.com>, Maxime Coquelin <mcoqueli@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 4vq0tXhD1S3ARP03Ix2-Bo5v7umQlISbrmcfXN5163M_1796834798
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:41=E2=80=AFPM Eugenio P=C3=A9rez <eperezma@redhat.=
com> wrote:
>
> VDUSE does not accept VIRTIO_NET_F_CTRL_VQ since commit 56e71885b034
> ("vduse: Temporarily fail if control queue feature requested").
> virtio-net waits forever for the device to answer a control virtqueue
> command, often while holding rtnl_lock, so a userspace device that never
> answers could block rtnl_lock forever.
>
> This series stops holding rtnl_lock while virtio-net sends the
> notification coalescing commands, by moving virtio-net to the netdev
> instance lock, and allows VDUSE devices with VIRTIO_NET_F_CTRL_VQ when
> they only use control virtqueue features whose commands are never sent
> with rtnl_lock held.
>
> - Patch 1 converts virtio-net to ndo_set_rx_mode_async, which the core
>   requires before a driver can use the instance lock. It follows the
>   IPoIB conversion: the callback only schedules the existing rx mode
>   work.
>
> - Patch 2 protects the DIM profiles that ethtool updates with the
>   instance lock instead of rtnl_lock for drivers that use it, so
>   coalescing can run without rtnl_lock.
>
> - Patch 3 moves virtio-net to the instance lock. Interrupt coalescing,
>   ring resizing, RSS and link settings, and the ethtool GET operations,
>   no longer hold rtnl_lock. set_channels keeps it, and so do XDP,
>   features and MAC address changes, as the core still calls them with
>   rtnl_lock held.
>
> - Patch 4 allows VDUSE devices with VIRTIO_NET_F_CTRL_VQ together with
>   VIRTIO_NET_F_NOTF_COAL, VIRTIO_NET_F_VQ_NOTF_COAL and
>   VIRTIO_NET_F_GUEST_ANNOUNCE, using an allowlist so new features are
>   not allowed by mistake.
>
> The check uses an allowlist: when a device asks for
> VIRTIO_NET_F_CTRL_VQ, every feature it offers must be in the list.
> Unknown features, including future ones, are rejected, so a new
> feature that sends commands with rtnl_lock held is not allowed by
> mistake. Devices without VIRTIO_NET_F_CTRL_VQ are not affected, as
> virtio-net sends them no control virtqueue command. The check can
> become a denylist once virtio-net keeps a reliable list of the
> features that need rtnl_lock.
>
> The next step is to allow VIRTIO_NET_F_CTRL_MAC_ADDR and
> VIRTIO_NET_F_MQ. Coalescing goes first because it needs fewer changes.
>

Previous discussions about this proposal, it diverted so much that I
changed the title:
https://lore.kernel.org/lkml/20251007130622.144762-1-eperezma@redhat.com/

> RFC:
> =3D=3D=3D
> A VDUSE device offering VIRTIO_NET_F_CTRL_VQ, VIRTIO_NET_F_NOTF_COAL,
> VIRTIO_NET_F_GUEST_ANNOUNCE and VIRTIO_NET_F_STATUS can still make
> virtio-net hold rtnl_lock forever, blocking the network configuration of
> the whole system. The net core takes rtnl lock or vdpa lock and wait for
> the workqueue to finish:
>
> - ethtool -C keeps the netdev instance lock while its command is stuck.
>   Closing the device, and unregistering it when the device is removed,
>   take rtnl_lock and then the instance lock, so they wait for it with
>   rtnl_lock held.
>
> - The link announce acknowledgment is sent from the config work, and
>   the DIM work sends per queue coalescing commands. virtnet_close() waits
>   for both works with cancel_work_sync() while holding rtnl_lock, and
>   virtnet_remove() waits for the config work with flush_work() while
>   holding the global vdpa_dev_lock.
>
> These steps reproduce the issue with a VDUSE device that does not reply
> to those commands:
> - ethtool -C eth1 rx-usecs 50 & # VDUSE never replies
> - ip link set eth1 down &       # waits for the instance lock, rtnl held
> - ip link show                  # hangs
>
> Maybe we can break the device after a timeout only in these teardown
> paths?
>
> Eugenio P=C3=A9rez (4):
>   virtio_net: convert to ndo_set_rx_mode_async
>   net: protect DIM profiles with the netdev ops lock
>   virtio_net: request ops lock
>   vduse: allow the virtio-net control virtqueue for coalescing
>
>  drivers/net/virtio_net.c           | 37 ++++++++++++++++++++-------
>  drivers/vdpa/vdpa_user/vduse_dev.c | 41 +++++++++++++++++++++++++++++-
>  lib/dim/net_dim.c                  |  8 +++---
>  net/ethtool/coalesce.c             |  3 ++-
>  4 files changed, 74 insertions(+), 15 deletions(-)
>
> --
> 2.56.1
>
>
