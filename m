Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710165;
	b=WCzB24rV6hhhP3ad9BWUzbFgbCnsq42Bz+sKFbLsf2mMHqOFqNvgLQhAdedMzqG9LRPS
	 9neqqtM4ojL0GS2PkciTG/RNZzpIDVMCulBQRaJ1/jAw/dfJVo4XU2a9Nx03GW2+762n6
	 4G/DvoTxX8u4ko8CxuPeKwi7KrAJVzJUJbMOqzzmgURAJefp3JG9wm0tZA5CxboESwrwD
	 hU40Du5AsUJehNkQPbjfdp4FlDLhAaYGL5LlemDH54Sa85XscPTX8eALdwyR+SInqshwE
	 f4X8Ymubwb+IJ8v7gaDh3D9/cNevM1bixCiqaWQURX8qQFMamsQ1QnxQWPqhuzwzVjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710165;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sdVCY3tuIJfORtr7loEbNwt4pgx7W/FXuq1S3pnjkD4=;
	b=5XfdirS6XfKBTS/OBImbRZ4fQGROUDGRVsoL78VQcD9wNAXc83SxDoZlNcX2TJszmqfF
	 CPK30XoQWgn22YEEYgGjzaeGOGf0/CEYi1kw7MUff28eE0O5aR7xk6zuG+zdsX8ptB5Dm
	 BNAijWNN9omxE5BspXex+qD7FT1WbgGJdFuNGk5GoeE1VJTHsVwq09CLUnEc6PyPycWwU
	 Lgc2PAMVJtONtG/9IvL1RHLncXkAk04AwHXDf6fJzCZQ61NzhBKUKLRji12BmrekVCS8r
	 4+Ir3GLYjK1AMf17vb+7GOeahWM0AOeC9UOJMogFBzVHfxHrvR7g1CD4Mns5sRiKfdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jucWluV3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7710E606A31F
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 09:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jucWluV3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBC961F000DA;
	Thu, 31 Dec 2026 09:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710165;
	bh=sdVCY3tuIJfORtr7loEbNwt4pgx7W/FXuq1S3pnjkD4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jucWluV3nGPL8udLJ/pTvA2cTLS0Bd8QDAf2fqhKcqIGKgosjqK4ALpXU1uJA/zZJ
	 wtLp0Do/5H+nqQgGwopxnHipPLsgoJzyYF3mHjyo6dRCTIp46z3y3DnRFIAYQT+dVO
	 hJrz8q3cDGtn8PI/5vucxb93NsZK2KyLg6YVq47A6LZYpYB0GwqLWQxWIpxgHH4nSW
	 XJUh+3GJZPRQVrKfvrxHGUB9pm/LK/CVzKWmBLswXBE6eN9rkUgc3wm4f3kKEwD+rL
	 yZTdkYHcQVQOR2WSEJpdKk2XsGjIsV8vOo4CYH56gGwGMsndgN1d7ZZdiUIl3od5GO
	 EKHT0lQiKMdZw==
Message-ID: <sashiko-outbox-293791@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] vhost_net: do not busy poll a virtqueue without a
 backend
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261231093431.296805-1-omermetekaya0@gmail.com>
References: <20261231093431.296805-1-omermetekaya0@gmail.com>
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
Date: Thu, 31 Dec 2026 09:42:44 +0000

> vhost_net_busy_poll() disables and enables notifications on the paired
> virtqueue without checking that its ring can be used. When polling from
> the RX path it also reads the avail ring of the TX virtqueue.
>=20
> The ring addresses are only validated when a backend is set, so vhost can
> access a ring that is not in use or was never validated. A backend alone
> is not enough either: VHOST_SET_FEATURES can clear the ring addresses when
> VIRTIO_F_ACCESS_PLATFORM changes, and with an IOTLB the metadata has to be
> prefetched first, as handle_rx() and handle_tx() do for their own ring.
>=20
> Leave the paired virtqueue alone in these cases and keep polling the
> active one.
>=20
> Found by Sashiko. Tested in QEMU, 30 runs each:
>=20
> - backend on one queue only, both directions: used->flags of the idle ring
>   is overwritten in all runs without this patch and in none with it
> - both backends set, ring addresses of the RX queue cleared by enabling
>   VIRTIO_F_ACCESS_PLATFORM: GIOVA 0 is overwritten in all runs without
>   this patch and in none with it
>=20
> Busy polling of the active queue still works in all cases.
>=20
> Fixes: 030881372460 ("vhost_net: basic polling support")
> Signed-off-by: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231093431.2968=
05-1-omermetekaya0@gmail.com?part=3D1
