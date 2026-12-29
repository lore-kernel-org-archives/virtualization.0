Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798517307;
	b=R0FxI6lsf0LJtxqLw/Is/CtIxpYb5wWXpaLn4/1VrZID71mto2VABKo1/817skR2MUTn
	 wXkUsp6FDHpCUvBg8z6W1MvwnDy3uKhXERWGC7SQF+dS/nyrconUhBJ8rSz1PSGLZ+9Z/
	 9cNMevDTfRwVenXwBD8xc2nvfBv/HPKyL+MHDeNdJl53pF1Qv6ToleyCn3BAx58QxGszO
	 HEb65pcPagX4CWO/6IWkIC23vJO8Vxo9JokjW0JL39gHJVSw7EP1gyLT/Ic9k+ldOVskT
	 lYcN3re9RY4H+2oFtEb7F1COmFq8HwtWBEQ/FeN7CdIwTkeASHEMIio4CRh+q5oNevw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798517307;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qZ9wAAFlzOi0FY4uohsv0tmvt/kHKSZprCOaI0mpMX0=;
	b=T5/bfSlqN/bftNnhWhTxCIbtU195PHoxY6tFMIj+YrOtud7+HtJZonHc8MS3hn5KFXd7
	 FSNRTUoQZG0roeDLElfnIVAZB7zEMGFYoc1rWjURlpTXIMmLT7GB8oxOzgxWpJmOzStgj
	 p7TBEeEUdvm7QGa0xdZW28x7bPMa7yESlxz8kRp+IWDnSwllXMY2274ogW0vvSyTxkdWN
	 8X6TlEcc4OlW/kFec7v2MDkY5Mi3PZWGq0bs/bLjqGY1GB7BCY+x7J9XMrtpttCoimriS
	 QHniCuV7BN9K6ARdaYhOtXsvXlVv7cS7UjKcZW9QF/hHdxJpUOq0YmubeZP3LhZVY3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdOJEVP8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052BA606A69C
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 04:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JdOJEVP8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D7BF1F000DC;
	Tue, 29 Dec 2026 04:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798517306;
	bh=qZ9wAAFlzOi0FY4uohsv0tmvt/kHKSZprCOaI0mpMX0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JdOJEVP8jCWB954o8jnNWwGNTsEk7gVgV5w7Bs/MXqICeslUvTEnIazS6leN1HqsV
	 1Zn85jJFIJBBuMb+w9poEBLnDdIkI5SVufOAj2can0eK4dbJFm4JAqKS1s01iptXdr
	 pyT4aw/bw/EvAvmS5VlKwgccOvnGKMj/N/W+pJfuTxAWwHraJKObrw0jFeApbqgyRT
	 BxP84IJmOQqgj7la9Dvz5L46DY3ya94spT7+RfGthxV3d9Og0Gb4aY2Mr4pjqfDUuW
	 wn7OcyGWmW6NIkZuI1RLvzgkCagyDuuJhF/Ls4zem2m98o7YXXbN0Frfri5gq7SzNr
	 625/L1gjHIv4g==
Message-ID: <sashiko-outbox-291140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] virtiofs: DMA-map the reply header from argbuf
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Wang" <liwang@kylinos.cn>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261229035550.28268-1-liwang@kylinos.cn>
References: <20261125093908.48619-1-liwang@kylinos.cn>
 <20261229035550.28268-1-liwang@kylinos.cn>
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
Date: Tue, 29 Dec 2026 04:08:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] virtiofs: combined argbuf defeats dma_kmalloc_needs_bounce()
- [Low] virtiofs: missing Fixes trailer for commit a62a8ef9d97d
--

commit 0723de6d687a52c747415f67e6762a66a322ec07
Author: Li Wang <liwang@kylinos.cn>

> virtiofs: DMA-map the reply header from argbuf
>
> virtio_fs_enqueue_req() maps fuse_req::out.h in place for
> DMA_FROM_DEVICE. The 16-byte header shares a cache line with waitq,
> and request_wait_answer() updates waitq while that mapping is active.
> DMA rules do not allow a DMA_FROM_DEVICE buffer to share a cache line
> with fields the CPU still writes. On a non-coherent DMA path, unmap
> of this DMA buffer can corrupt waitq and/or out.h.
>
> virtio-fs already allocates a per-request argbuf for arguments that
> cannot be mapped in place. Put out.h in that buffer for reply
> requests, DMA-map it from there, and copy it back to req->out.h when
> the request completes. fuse_req layout is unchanged, so other FUSE
> users are unaffected.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-41eaaf0f-0eb9-4809-99cf-5f83439eb=
848
> Signed-off-by: Li Wang <liwang@kylinos.cn>

[Severity: Low]
This fixes a non-coherent DMA corruption bug in the original virtio-fs
implementation.  Should this include:

  Fixes: a62a8ef9d97d ("virtio-fs: add virtiofs filesystem")

> diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
> index 6ddb2f181a16d..0295e9814a749 100644
> --- a/fs/fuse/virtio_fs.c
> +++ b/fs/fuse/virtio_fs.c

[ ... ]

> @@ -708,7 +709,10 @@ static int copy_args_to_argbuf(struct fuse_req *req,=
 gfp_t gfp)
>  	in_len =3D fuse_len_args(num_in, (struct fuse_arg *) args->in_args);
>  	out_len =3D fuse_len_args(num_out, args->out_args);
> =20
> -	req->argbuf =3D kmalloc(in_len + out_len, gfp);
> +	if (test_bit(FR_ISREPLY, &req->flags))
> +		out_hdr_len =3D sizeof(req->out.h);
> +
> +	req->argbuf =3D kmalloc(in_len + out_hdr_len + out_len, gfp);
>  	if (!req->argbuf)
>  		return -ENOMEM;

[ ... ]

> @@ -1477,16 +1495,15 @@ static int virtio_fs_enqueue_req(struct virtio_fs=
_vq *fsvq,
>  	out_sgs +=3D sg_init_fuse_args(&sg[out_sgs], req,
>  				     (struct fuse_arg *)args->in_args,
>  				     args->in_numargs, args->in_pages,
> -				     req->argbuf, &argbuf_used);
> +				     req->argbuf, 0, &argbuf_used);
> =20
>  	/* Reply elements */
>  	if (test_bit(FR_ISREPLY, &req->flags)) {
> -		sg_init_one(&sg[out_sgs + in_sgs++],
> -			    &req->out.h, sizeof(req->out.h));
>  		in_sgs +=3D sg_init_fuse_args(&sg[out_sgs + in_sgs], req,
>  					    args->out_args, args->out_numargs,
>  					    args->out_pages,
> -					    req->argbuf + argbuf_used, NULL);
> +					    req->argbuf + argbuf_used,
> +					    sizeof(req->out.h), NULL);
>  	}

[Severity: High]
Can mapping only the reply slice of req->argbuf bypass
dma_kmalloc_needs_bounce() on non-coherent DMA paths?

dma_kmalloc_needs_bounce() checks only whether kmalloc_size_roundup(size)
is cache-line aligned, assuming the buffer came from kmalloc(size).  Here
req->argbuf combines in_args, out.h, and out_args in one allocation while
only the interior reply slice is mapped for DMA_FROM_DEVICE.

On 128-byte cache-line arm64, FUSE_GETATTR (16B in, 104B out) moves from
kmalloc-128 to 64-byte-aligned kmalloc-192 once out.h is included, so
adjacent slots share a 128-byte cache line.  Because the 120-byte reply
slice rounds up to 128, dma_kmalloc_needs_bounce() skips SWIOTLB bouncing.

If the CPU writes to a neighboring kmalloc-192 object while the request is
in flight, non-coherent DMA unmap can corrupt the FUSE reply or the
neighboring object.  Allocating the reply buffer separately from in_args,
or aligning the reply offset and allocation size, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229035550.2826=
8-1-liwang@kylinos.cn?part=3D1
