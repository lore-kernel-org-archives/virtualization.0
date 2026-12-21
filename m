Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884738;
	b=ju+pL+UU+RDWM7s4d0Azj562Uzc/dn48rsmw/pco8DW5NpDWBKuwH9ad0zaR2kHOPhJa
	 NctkT5qwHPOiAYuz99ul4c1nJ11bgltUA6H5KZ/7xdx4ffA8Xde6eJ2/XBsfzkdGAbZ8O
	 Lk97WURVEBK72Ao1SNBosJL8ql5chO4LF13FZFqAtMEOwr6DyKO4Sw/n2sjjSh7X5lGBS
	 fR2h2CvpEKZx0JkU5XcLVLqNzx3zzXnqByDMXH2JBqZ/1NtHHHlDqPz26/+UZQvYApH2W
	 U3uZjZPumGem6pJTbJnMaD6WCJpItg/fGyPD7S18C0b4bB+GwBaZ5x/4J2YhsQ7quww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884738;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/ORC2958FoAOeAA/sM2ImkwL+Gg1ENDQZotDhFBBbz8=;
	b=ialYQO3E+HOFMfmVG0mESz5/bphZIp6BYjCKj/w8TymYXu2BMWMeCPLEXHgwrUpWH3R9
	 3HbwRwXTCiCY4GVpnBm4Mvo3ke3cQtJsWz2F5t/A9wq+49NqSX1rs3SjzxDYbn0xuB2Io
	 lWqtI7MqxjPCGdRPKGxmuzvL3xBsJ2Klrkh/nB8+yktGpXc/xS/Q49uglSPhRmDVoKwhw
	 dTRA5+3OF7mST4eq6mq6DV0vYYC9tyKoPJ3c3aSYdD6a62cFtNkswqQgTurFKY5caEElQ
	 Vg45rmf4cbOV6OLOijpuh8Dl4puVb4TW6kmd0NQ/jGv/4SMNAr/ueEV0WiYewrnlJiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYl51WG0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7277A606A31A
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 20:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fYl51WG0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D274C1F000D9;
	Mon, 21 Dec 2026 20:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884738;
	bh=/ORC2958FoAOeAA/sM2ImkwL+Gg1ENDQZotDhFBBbz8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fYl51WG0yStLzjsdurY19+087ZHYNem1N5E4Yvg2b5aKF2gXcnPwgshRTDcQ1L730
	 iV7oN5Gz3Mk51b3OWJJOZL2KxV3D25raOgaePETctw/TuE8PO9Ro5J2yo5pM+m7kB2
	 jUsUKMt8mNc9UuSVSxA3l1jai/nnCKUFQfq5MBI4Uky5ulv1USklnLaCHFIuyNBh+9
	 SkRWD4EyiG8psRyxcFSYI41k7SpHyR3PkuFK50bYUPVYJQL/5O1wmK8ngab3xY5keL
	 MnAcazm6CLVs9LyyrXJPhW3fJ/0RD0t12L50T7bsdkhGQL5LmupOyoe1kpQCuVB1Zu
	 4KPPLKUnTvGkw==
Message-ID: <sashiko-outbox-283241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] drm/qxl: fix lost release ring notification in
 garbage collection
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5NzY2FyIE1lZ8OtYSBMw7NwZXo=?= <megia.oscar@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261221192552.2467945-2-megia.oscar@gmail.com>
References: <20261221192552.2467945-1-megia.oscar@gmail.com>
 <20261221192552.2467945-2-megia.oscar@gmail.com>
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
Date: Mon, 21 Dec 2026 20:25:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/qxl: wrong Fixes tag and overly narrow Cc: stable range
- [Low] drm/qxl: workaround in qxl_garbage_collect() instead of
  qxl_ring_pop()
--

commit 45a827e172733f7c9369b92863046be593b6dc82
Author: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>

> drm/qxl: fix lost release ring notification in garbage collection
>
> After further investigation, I have discovered the root cause of the
> stall, which manifests as the following error:
>
>     [TTM] Buffer eviction failed
>
> I observed that upon exiting qxl_garbage_collect()
> =E2=80=94just before the error occurs=E2=80=94 the state is as follows:
>
> [   45.461983] qxl_garbage_collect gc end prod=3D3685 cons=3D3685
>                notify_on_prod=3D3686
> [   45.483887] qxl_garbage_collect gc end prod=3D3688 cons=3D3688
>                notify_on_prod=3D3689
> [   45.519273] qxl_garbage_collect gc end prod=3D3692 cons=3D3691
>                notify_on_prod=3D3692
> [   61.996800] [TTM] Buffer eviction failed
>
> This indicates that the host has pushed new data after notify_on_prod
> was assigned. However, this new data will not trigger
> a notification, thereby breaking the notification chain.
>
> If this occurs, the process must be repeated.
>
> Fixes: 3628e0383dd3 ("Reapply "drm/qxl: simplify qxl_fence_wait"")
> Cc: stable@vger.kernel.org # v6.9.0+
> Signed-off-by: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>

[Severity: Low]
Should the Fixes tag point to f64122c1f6ad ("drm: add new QXL driver. (v1.4=
)")
instead of 3628e0383dd3 ("Reapply "drm/qxl: simplify qxl_fence_wait"")?

That commit only touched qxl_release.c and dma-fence.h to reapply
5a838e5d5825 ("drm/qxl: simplify qxl_fence_wait") from 2021.  The release
ring notification handling in qxl_cmd.c dates back to the initial driver
commit.

Capping Cc: stable@vger.kernel.org at v6.9.0+ also prevents automatic
backports to older stable kernels such as 6.1.y and 6.6.y that hit the same
stall.  Dropping the # v6.9.0+ restriction allows stable to include them.

> diff --git a/drivers/gpu/drm/qxl/qxl_cmd.c b/drivers/gpu/drm/qxl/qxl_cmd.c
> index 0be2c4334b746..75d04d204257c 100644
> --- a/drivers/gpu/drm/qxl/qxl_cmd.c
> +++ b/drivers/gpu/drm/qxl/qxl_cmd.c
> @@ -217,35 +217,45 @@ int qxl_garbage_collect(struct qxl_device *qdev)
>  	int i =3D 0;
>  	union qxl_release_info *info;
> =20
> -	while (qxl_ring_pop(qdev->release_ring, &id)) {
[ ... ]
> +	do {
> +		while (qxl_ring_pop(qdev->release_ring, &id)) {
[ ... ]
> +		}
> +
> +		/*
> +		 * Order prior stores (such as ring consumption/state updates) before
> +		 * re-checking release_ring_hdr prod/cons in the loop condition,
> +		 * pairing with the host's ring producer writes.
> +		 */
> +		mb();
> +	} while (READ_ONCE(qdev->ram_header->release_ring_hdr.prod) !=3D
> +			 READ_ONCE(qdev->ram_header->release_ring_hdr.cons));

[Severity: Low]
Can this race be fixed in qxl_ring_pop() under ring->lock instead of adding
an outer loop to qxl_garbage_collect()?

Right now qxl_ring_pop() arms notify_on_prod and returns false without a
barrier or re-check:

drivers/gpu/drm/qxl/qxl_cmd.c:qxl_ring_pop() {
	...
	if (header->cons =3D=3D header->prod) {
		header->notify_on_prod =3D header->cons + 1;
		spin_unlock_irqrestore(&ring->lock, flags);
		return false;
	}
	...
}

Working around this in qxl_garbage_collect() separates mb() from the
notify_on_prod store and reads qdev->ram_header->release_ring_hdr directly
without holding release_ring->lock, bypassing struct qxl_ring.

Issuing mb() and re-checking header->cons =3D=3D header->prod inside
qxl_ring_pop() under ring->lock keeps the barrier paired with the store,
fixes qxl_ring_pop() itself, and avoids re-indenting qxl_garbage_collect().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221192552.2467=
945-1-megia.oscar@gmail.com?part=3D1
