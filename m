Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886585;
	b=vni8tgbxDwZKDW8W9zjDrr5FXYXaAzywI0yH+FFFlZR7WzMo130Y0n/rhFoMGUFAtuRx
	 KBGKvG9HIJJQn916ZpavlmeWOzJhRWutsqTaUGAzQR+CLBM32AJY0d/4HWqda792WZlzX
	 GxdCoxrXzr1xC+q7gBCPYaUhUtqQ683ZDPFp6h46YaOxPbpkZZkaeDMUU2cYtmcV9Avnl
	 Jm6QTv7drnLn0Gjf2MUKXDTz+xwmlxhe5Jr/6CNb98Xp2PH7Kgen4xLlOfaf+GVr2W6hW
	 K5vxwT1jSuzmUqDLN+xV9fU9GaAAfXni+mM0eHEMtbcZbRf3VIZL476d5UhCB3ghOJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886585;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qKFufhu5994b7ZpbMMjfH0cK6593xxrKb5bhlz/ghcY=;
	b=svqkY2+wPeZyD13vppVALiAdJTReJvTqMqmU7pfEXrWChnCfXOjg6XsjJU7zCu7ibbRd
	 EKORWxfIW0JKcjPjHyk08JEN9Tw0ZvbHBZptnGoA/yrs4U5EnJxRhG3dE+0RwU1Cw8mYh
	 er8UbSOk6mAQe3Ale3MRCzvBnBMqfeNx3dyheWbReE2vPoko3o+Y8MvKVtw/uIkUwBIrh
	 PTrkeWCG00HdLnd+W7Z4dJ3biy41ca1g8M0LClflEGy57zNTPcCX/aBBg2aaMzsfUNeBI
	 QrJS0Ntfzud0LXoooGHNHcv07zx/tJelJkv/RKom4hg8xCgI/WIO2s3o1d9zI7E+RuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMa8ETQ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAED5606A31A
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 20:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMa8ETQ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8299F1F000D9;
	Mon, 21 Dec 2026 20:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797886585;
	bh=qKFufhu5994b7ZpbMMjfH0cK6593xxrKb5bhlz/ghcY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lMa8ETQ99DYTU/uIh+mBr5xBbRptWd4jG5UdWWlBKbDwNFXPgT4Fj0ULGzlHBZMAq
	 oQlrP/EzHhGCY2+sNmgkFEeuJVwLPRKcAPZPRTAv40Vkoxo6acnPEx9mJ2QFm/u4Zw
	 VkEIVimgNau+RAdQYhLeG3U3XeKI+E5XrOOgPo6ziGmo6qUXVuk9NuIyxJeCGussPp
	 QjQhRF3U62MotvAemE/D355CKvhegobluTYfW4Vvnvd77ry2m/LR40dkbEN139zIjm
	 Qx71xVKW/2mejhCPtMnxmKzRz95/RiRzK4/ufqlFMQjROvv6C0azTSKyLDATRmOG85
	 wePLOR4UjDuLA==
Message-ID: <sashiko-outbox-283313@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/1] drm/qxl: fix lost release ring notification in
 garbage collection
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5NzY2FyIE1lZ8OtYSBMw7NwZXo=?= <megia.oscar@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261221204041.2476024-2-megia.oscar@gmail.com>
References: <20261221204041.2476024-1-megia.oscar@gmail.com>
 <20261221204041.2476024-2-megia.oscar@gmail.com>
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
Date: Mon, 21 Dec 2026 20:56:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/qxl: bypass of qxl_ring and ring->lock in
  qxl_garbage_collect()
--

commit 449a3a9df7733d913f5bf8831ba3dc8ad32e7743
Author: =C3=93scar Meg=C3=ADa L=C3=B3pez <megia.oscar@gmail.com>

drm/qxl: fix lost release ring notification in garbage collection

This commit wraps qxl_garbage_collect() in a do-while loop with a memory
barrier to re-check the release ring producer and consumer indices after
qxl_ring_pop() reports an empty ring.

> diff --git a/drivers/gpu/drm/qxl/qxl_cmd.c b/drivers/gpu/drm/qxl/qxl_cmd.c
> index 0be2c4334b746..75d04d204257c 100644
> --- a/drivers/gpu/drm/qxl/qxl_cmd.c
> +++ b/drivers/gpu/drm/qxl/qxl_cmd.c
> @@ -217,35 +217,45 @@ int qxl_garbage_collect(struct qxl_device *qdev)
[ ... ]
>  		}
> -	}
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
Could this be fixed inside qxl_ring_pop() under ring->lock instead of
reading qdev->ram_header->release_ring_hdr directly here?

The lost notification happens because qxl_ring_pop() arms
header->notify_on_prod and immediately releases ring->lock without a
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

Re-checking release_ring_hdr.prod and .cons in qxl_garbage_collect()
bypasses struct qxl_ring and release_ring->lock, splitting the
notify_on_prod store from its paired mb() across an unlock boundary.

Today qxl_garbage_collect() is only called from qxl_gc_work, so this
does not race, but it is a non-static function and any future concurrent
caller would race on cons and notify_on_prod.

Issuing mb() and re-checking header->cons =3D=3D header->prod under
ring->lock in qxl_ring_pop() fixes the race for all callers and avoids
re-indenting qxl_garbage_collect() in a patch marked for stable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221204041.2476=
024-1-megia.oscar@gmail.com?part=3D1
