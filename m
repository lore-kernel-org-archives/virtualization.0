Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392054;
	b=QwBUL+3MZhO734uspIgV76ABHjm913jRklUxI7GCb0KjUpHkdGDp/2lH8fjBVDnQnEmd
	 b2wS63UvVm6lNaxjo2BJ66YbFTOzdt3wyjhphe/XtmpqX48oWO889W20TyPUVw+lT5gI2
	 GVfr7rUee1oJXi4PMZbro4Kdio2A/4W1JdzIEwb20tNbs8a4PzxI+5rrFiIzBjL3k6C1p
	 WGtFu6lbi4wsa28JaKAk2WE42TJ1tqfTB6xa7Ill9QnJYlusrZe7Kro+V3JReakRQtwon
	 U4qz18GEreyEDi+kH5zD2X4djJDXFxqm7Bf3OFutoIuAnhz13mWrU5jYVIueIiU71kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LxLd0KI50UZnOKbcQy2z5n6DikpR8hVHpzCObW7Gyps=;
	b=ld/jjOLzgCNsA+3YETP4URJZ0XXdTPM5tc492EXN3k7Kc48pMEY/YvRs49FZUk8y3mPr
	 DHB8+WvVSXVNdmO0XbQ1xT3vly/ihvJVMAY7J74fVM4hCFFsG0/rjIVGHcJlfqT81h2c8
	 SDkn8o7nVGTSM1uHB4Uj5HwMKNB5/6cb5+0XJH8+gUJOVRREUxe36lc9bx6UiOBjkYKwz
	 PiEK6SmjEG9UtfRl9Pw8VMQ739p+pWjGxEfYTIG8s/8s/qtdTI9Wxux/uqqw+RDJjYC5p
	 jotsKMCxWrjBBAv232M/60N3Vo3m2P5Ysw3NsJbWXpkHzmbHLMVrk0jpwfFrjMIcNzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gG5HjU4m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354EB606A31D
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 03:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gG5HjU4m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBEE11F00936;
	Wed, 16 Dec 2026 03:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392054;
	bh=LxLd0KI50UZnOKbcQy2z5n6DikpR8hVHpzCObW7Gyps=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gG5HjU4mfghODlRGSFvkmzDDlphLVBLhC/Qg5tqfOwyfIKM9MLF96O2hvKFk1P50A
	 NG9gFrJQEvPRqy965r7pvfoSBOqY1/gOOyL9p7PACFhu7Fx0ODNeceZPZBzSxcXMAF
	 BFd0scJqAp6JfsUaSV0y/VGA/Falqyg5xiqBbjwdTYQW3DYWTsGGuDS0oNGjh2Jyh/
	 HPHYHbsR5igfPXtnum5vzkmL2wAxRknc/0KevpTlq077BNQ297QI3o956nNpAkSl+F
	 o6bDS3nolg/1Zo0JZieysI3xmXLOTwJvTGHY/nRY3ct3g4ueujBa++FcN0wcZxd3Ca
	 HDhHowLnuU/eA==
Message-ID: <sashiko-outbox-271990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] virtiofs: fix lost reply due to unaligned cache line
 sharing
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Wang" <liwang@kylinos.cn>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261216031939.9219-1-liwang@kylinos.cn>
References: <20261125093908.48619-1-liwang@kylinos.cn>
 <20261216031939.9219-1-liwang@kylinos.cn>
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
Date: Wed, 16 Dec 2026 03:34:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fuse: unconditional DMA alignment inflates struct fuse_req up
  to 2.5x
- [Low] fuse: __dma_from_device_group macros in struct fuse_req break
  kernel-doc
--

commit e1b1ef99a93b8994285de6bd4f8605a7ca0bebee
Author: Li Wang <liwang@kylinos.cn>

virtiofs: fix lost reply due to unaligned cache line sharing

This commit wraps fuse_req::out in a __dma_from_device_group so out.h
sits in its own DMA cache-line granule, and updates fuse_dev_init() to
pass __alignof__(struct fuse_req) when creating the fuse_request slab
cache.

> diff --git a/fs/fuse/fuse_dev_i.h b/fs/fuse/fuse_dev_i.h
> index a8eba46a3e51d..aa817842ebd51 100644
> --- a/fs/fuse/fuse_dev_i.h
> +++ b/fs/fuse/fuse_dev_i.h

[ ... ]

> @@ -90,11 +91,17 @@ struct fuse_req {
>  		struct fuse_in_header h;
>  	} in;
> =20
> +	/*
> +	 * virtiofs maps @out.h in place for DMA_FROM_DEVICE. Keep that
> +	 * header on its own DMA granule and start @waitq on the next one.
> +	 */
> +	__dma_from_device_group_begin(out);
>  	/** @out: The request output header */
>  	struct {
>  		/** @out.h: The request output header */
>  		struct fuse_out_header h;
>  	} out;
> +	__dma_from_device_group_end(out);
> =20
>  	/** @waitq: Used to wake up the task waiting for completion of request =
*/
>  	wait_queue_head_t waitq;

[Severity: Medium]
Does putting __dma_from_device_group_begin/end(out) unconditionally in
the middle of struct fuse_req inflate the shared fuse_request slab too
much on non-coherent architectures?

On arm64 (ARCH_DMA_MINALIGN =3D 128), this grows struct fuse_req from
152-176 bytes to 384 bytes even with CONFIG_VIRTIO_FS disabled.  Every
FUSE, CUSE, and fuse-io-uring request in fuse_request_alloc() then
zeroes 6 cachelines instead of 3.

It also drops 4KB slab density from 23-26 to 10 objects per page, which
forces SLUB calculate_order() to allocate order-1 slabs on systems with
8 or more CPUs.

Since only virtiofs DMA-maps req->out.h and already allocates a
per-request DMA buffer in copy_args_to_argbuf(), carrying out.h there
would avoid penalizing non-virtiofs FUSE workloads.

[Severity: Low]
Will __dma_from_device_group_begin(out) and
__dma_from_device_group_end(out) trigger kernel-doc warnings for
struct fuse_req?

CTransforms.struct_xforms in tools/lib/python/kdoc/xforms_lists.py
strips __cacheline_group_* macros but not __dma_from_device_group_*, so
scripts/kernel-doc emits two undescribed struct member warnings when
parsing fs/fuse/fuse_dev_i.h.

Adding a CMatch rule for __dma_from_device_group_(?:begin|end) in
tools/lib/python/kdoc/xforms_lists.py alongside the __cacheline_group_
rule should resolve the warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216031939.9219=
-1-liwang@kylinos.cn?part=3D1
