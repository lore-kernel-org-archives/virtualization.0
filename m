Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921324;
	b=nZAQmtlHTge/raSalRRS+IFwiJRws41fq4hw1/Le6qBbAT40ukFMQEsxpdMuu07sjDZb
	 HJqBViW/ozBpubSEgVoxGITbUoVSdgkGd2X3L02IvvTvvlHCJCuM+dQPIjV2cEkl5PFTD
	 T3cPxBpqkIz1ZQRQ29LLPtAr868ANv/OweuuyadkYOawboHBMDGBt46Vng5J9Ed29M32i
	 pRM8dZeKGHVxgx6KmpIHbNCTox8DeVmqiSQkVDHz4/Rl33ZZMWArElbUJi55IA3f+uxn9
	 DQR6mImy98hyv0yq9wDxwPODpGy30liTxUs9jYsFTKBxDLaE4vf0QT5z0htEPNphRIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921324;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K36f1G0bXR4UHFNGCoeCsQEo4iS3zNZcOYczJWRWW2I=;
	b=UdxppZTuOA9PW0Ogk4DxxepOoiOoanYvmdk3Ns//mfa/AFxgla8CrNWeKU7nHWrhml+m
	 KOLNlQ0EtcOtkp1BMlqji/ciPBkF+n4x4KoRn7wMB2P0YP6tq+zBZR0kIxahUKHD2sZwN
	 vXv1npmQSqCN+qr8CUTeYGgF77H1j2cKiX8X8GAHYbGtsBhJAoF+NqYc9cqttsBXsQMXr
	 7GbyrCv7ueeHwM21LNk5c+aahxqzSho8L3u7648V6m0C/z9ib6CyMAYvcCBaMYrYhU/vv
	 gV3UT0ITjoNIMAsZK7JnLohHVDJaj7KK/7VG/Ad/rDOe7LCnncS0+8dDQhBcCbsOySw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WWm/TNZ8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97804606A6AE
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 16:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WWm/TNZ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCAFD1F00A10;
	Thu, 10 Dec 2026 16:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921324;
	bh=K36f1G0bXR4UHFNGCoeCsQEo4iS3zNZcOYczJWRWW2I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WWm/TNZ8Iq/NDkDXoWFSLLZYVRIa2G6qWNhW/WwejydtjZwMxv2oT8kWC4APXq0Yz
	 fUR8Ztxrmhn6wBmgbqkKO6pKXGNfrVN3VYiHCyVJvNuYTRpb6PbmrqRo4zfYk2v3t0
	 nmKAGfO/qGVRWlyewVOj6B6kYFfScDMykKimtBFSi70MZisXQJDnt5EFXUcPLgxX12
	 zhtswg0wcjzChnU8Lp+4/JMnKi/IytuLFdw+iY4IcKBsfOcKfuOAgPJbk+D4Lr63pQ
	 PUmBvO7s/u9WYzuCTrqpM8sdMhHgtLvcZ6BtaoQyDHp3Er8pemNYvhdIJOtvJWXPNh
	 8RG8FVht3Cqdg==
Message-ID: <sashiko-outbox-261661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio_net: announce the link from its own work
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>
In-Reply-To: <20261210162851.743693-1-eperezma@redhat.com>
References: <20261210162851.743693-1-eperezma@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:48:43 +0000

> virtnet_config_changed_work() calls netdev_notify_peers(), which takes
> rtnl_lock. Since commit df28de7b0050 ("virtio-net: synchronize operstate
> with admin state on up/down"), virtnet_close() calls cancel_work_sync()
> on that work with rtnl_lock held. If the device raises
> VIRTIO_NET_S_ANNOUNCE right before the interface goes down, close waits
> for the work and the work waits for rtnl_lock. Both hang, together with
> every other task that needs rtnl_lock.
>=20
> This can be reproduced with a QEMU virtio-net device. Start QEMU with
> "-monitor unix:/tmp/mon.sock,server,nowait" and run in the host:
>=20
>   while true; do echo announce_self | \
>     socat - unix-connect:/tmp/mon.sock; done
>=20
> while running in the guest:
>=20
>   while true; do ip link set eth0 down; ip link set eth0 up; done
>=20
> Move the announcement and its acknowledgment to a new work, and make the
> config work only queue it. The config work no longer takes rtnl_lock, so
> close can still wait for it. Nothing waits for the announce work with
> rtnl_lock held: virtnet_remove() and virtnet_freeze_down() flush it
> before taking rtnl_lock. They flush it after the config work, so an
> announcement queued by the config work still runs before the control
> virtqueue is freed, avoiding dangling pointers.
>=20
> Fixes: df28de7b0050 ("virtio-net: synchronize operstate with admin state =
on up/down")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210162851.7436=
93-1-eperezma@redhat.com?part=3D1
