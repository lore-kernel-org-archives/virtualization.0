Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624378;
	b=Vy1+fDD3qsHrbqecrbNVj1zUbl2jj5b+nMAgmLxlqLVy1TxrII0hIL6uzmhlvO7evVge
	 LGmr9/CgzvdJA/BJk9BqmHlOClnGLPMc/WSUMKMe+v5H2/P+8Z1DjxJ6Zr7K4Kl2pamst
	 emXzsemfNxrTY1dYbgf/P+cIY0rJlG27oWp/NNyfvSPPUjkjugWK9A3or4V2f0Y8IVtrB
	 yhDD0mh8htyePLUYbPMHTbFmgSn+FB04y3qdlGZ4VWV9IZToVWKGPVnnsVq0/o85j/uVZ
	 fNFdgmsvd92SDZgdrq543ZyHFAhaB/st18dZ7BN0euycHVhbQo5nXh24XOuhQy9MYWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UqZrpi9pftQr8ozHeIWZ6klC7WRuzuj8T6A6JQWRGas=;
	b=zwLmPaP4muYC6Ms755qFjM3CzdnYQs2JhwKEtja9/qHekecCqQA7MjOHPBwfBM1dFIWM
	 z9xEWLHnLMLzKwP25kIit65KQZtNwjybzveyNevfl2wnnKLhOrAYvovG958exxwjm0o7a
	 211FjpaCG8neAq+JczyqrJGOkSpfBG0ndlgJwXVL7oHOc+MtqPmh9M0X4b10OmrLP2aIA
	 5/rCb+6dmUlyt0Wkq+YYM/hHxo2GwsceoWqvaOipFe/xDFHFoq09Y7vr7gailGqR7ZX+I
	 ZSJ0NYw7ZOTFB2ixBl3vnuK2uagfDm50IBhhg3cPvDeLHK4v26P2JpP62p0p1PF9J3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fk374amy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17184606A31D
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 06:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fk374amy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75B1E1F00936;
	Mon,  7 Dec 2026 06:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796624377;
	bh=UqZrpi9pftQr8ozHeIWZ6klC7WRuzuj8T6A6JQWRGas=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fk374amymOKyN7d89JKtMMI3uzbuPHdLlHdyFHR0z3NyOUaoibrdwziOWkX7e6kWQ
	 k8zL+B/bs/PjhV0bKjqzKnYN4Ryd6xj0Xuk5+eKcokDVUhLdEP2W56njX2NKja0blB
	 NsJ4/0R9y8VHX/vSNbse4yKymB0A3uOg46JoIVI2PtJB0UlCjWpTS6Jy1ELpPtlmyW
	 8HccDOJMzujvTcGXD/P1iUipc7Q3uKhL7m98uwEcSK53OUyRgzcMVytd5S57/3aoEB
	 /Ahh/cgBQKg43qUByFYpZbGhXP/L9YNE08r3BBYxBpkGZF8lQedPwg+ac0l7PusEP4
	 dQcQ0LKtZw+yw==
Message-ID: <sashiko-outbox-253391@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio_config: initialize destination before reading
 config space
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ruoyu Wang" <ruoyuw560@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261207060938.38533-1-ruoyuw560@gmail.com>
References: <20261207060938.38533-1-ruoyuw560@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:19:37 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

> struct virtio_config_ops::get() returns void and cannot report a failed
> config space read. Several transports return early without writing the
> caller's buffer in that case, such as virtio_ccw_get_config() when DMA
> allocation or channel I/O fails, vhost_user_get_config() when
> VHOST_USER_PROTOCOL_F_CONFIG is not negotiated or the request fails, and
> rproc_virtio_get() and mlxbf_tmfifo_virtio_get() on out-of-bounds
> accesses.
>=20
> virtio_cread(), virtio_cread_le() and virtio_cread{8,16,32,64}() read
> into an uninitialized local variable and hand its value to the caller
> regardless. virtio_cread_bytes() leaves the caller's buffer untouched,
> and callers such as virtnet_probe() and virtio_fs_read_tag() pass it an
> uninitialized stack array. Drivers can then act on indeterminate stack
> data depending on CONFIG_INIT_STACK_ALL_*, for example triggering the
> bounds BUG_ON() in virtio_blk's cache_type_show() when writeback holds
> a stack value larger than 1.
>=20
> Zero-initialize the scalar read variables and clear the destination
> buffer in virtio_cread_bytes() before invoking ->get(), matching the
> deterministic zero fallback already provided by vduse_vdpa_get_config().
> Successful reads still overwrite the buffer, while failed reads no
> longer expose stale stack contents.
>=20
> This issue was found by a static analysis checker and confirmed by
> manual source review.
>=20
> Fixes: 0b90d0622ad2 ("virtio_config: introduce size-based accessors.")
> Signed-off-by: Ruoyu Wang <ruoyuw560@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207060938.3853=
3-1-ruoyuw560@gmail.com?part=3D1
