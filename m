Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217606;
	b=JZXBdV4tFRb+hR+y+VyTdxobXaII7TLcQuXyoPUpS10XJ7I/1NU0XLYW6L9Y7lzjKvNR
	 bK4TiX0lLv00JIrKy///54nQWon6pCrdSaKdXLIIatdw8ND793drhTWwryOXZA8XJ49gd
	 I0yv3bA6DqsvxyxbPdxYEOeb2DkKkvVbN3pSYVW5m0NTO++5kgJ+ctnVHfBddFaCA4rqE
	 mROSDOhR1cYRhWY9ZsEZ4rBQukXHXoLmoaG+DlCRISTCz6GpuYulj0YztHgB0HuK++mP0
	 VmRI3TixbV72hTTYT1StmEZhsaPQbdhDtxMCpMN4cLFI+ic/QKx36WGaJ4SN8Xdt1jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rajo7tShS3FBqk2ACcaDjO25+iNdGG4QIrcPiRBR/tA=;
	b=dOvw2HbwQS8ywCeRjCKVSIQqpmoq7hPQqEfC3sIET/9rVtXkxWSEL0zwNocNJGSS/7k3
	 D5TQr2qWcwbN5c2/Kj/QT96gyAUyQsaa/LaO7dXa+uMMZ4JsFHJJbxk3MdkTY8OS0Esn1
	 u1oZchhl1sNyv8Fq31ATK5CDqxebxgigujJCrnF8w7KGRwGbZu9USLnVeB+r2PCskbCUi
	 vawmuKHQpevcRrv2AqfCRZtG/+77PwVxWc/8b5VimLtJoc99gpNyn4Ke4j7Vp8K1K1DIz
	 v6zeTeudBusEi9msWpK1z7ddZKPw/g1kHs4UuRSsmvlyKnsdu93+oWidG47/lUnbggw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSFNNtcv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46BB606A32E;
	Mon, 14 Dec 2026 03:06:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSFNNtcv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B80B1F01565;
	Mon, 14 Dec 2026 03:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217606;
	bh=rajo7tShS3FBqk2ACcaDjO25+iNdGG4QIrcPiRBR/tA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CSFNNtcvvkrT7vvfx9qN52zRqkHQuR3xJUhu7g08wBG0F1WaepLug+cDHdlJ8pflf
	 FKVrqoUDdpTnMLl3oR3LwqZaY0bbFkY7QewnK/wFd2hodBG9bMMC5c9E+aJBwSC08H
	 /VxGfJuDHeKwt+77931oC84z2z+U6/b3PprUbzTPe5D/gIl1tq0PP24CBgwlHyLmiQ
	 ZSPWVKKpmTcXUYeb7ku83f6cRvQsrSc2+ZbvD+WXjb3q4+jHH2lG+gToerSxIXCIJD
	 Lyah3yKeALvIjJyBcX8gAx7K0S66jFDkbN9AoXMcsnD0k/lR6eim12KMvwJm9KSQUt
	 GTlw3i3lcnk1g==
Message-ID: <sashiko-outbox-267722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 1/2] vsock/virtio: account TX skbs to the
 =?utf-8?b?c2VuZGVy4oCZcw==?= memcg
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jonathan Bastari Thamrin" <thamrinjonathan@gmail.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261213-vsock-l2-v2-1-90822a0ee463@gmail.com>
References: <20261213-vsock-l2-v2-0-90822a0ee463@gmail.com>
 <20261213-vsock-l2-v2-1-90822a0ee463@gmail.com>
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
Date: Mon, 14 Dec 2026 03:06:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] vsock/virtio: virtio_transport_collapse_rx_queue() drops memcg
  accounting
--

commit 24fd69741202eb00391570a11c1cd2cdb639226f
Author: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

vsock/virtio: account TX skbs to the sender's memcg

This commit changes virtio_transport_alloc_skb() to allocate payload-carryi=
ng
TX skbs with GFP_KERNEL_ACCOUNT instead of GFP_KERNEL, while keeping control
packets unaccounted.

> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virt=
io_transport_common.c
> index 1e762a480df49..3c844ebf31db4 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -227,7 +227,11 @@ static struct sk_buff *virtio_transport_alloc_skb(st=
ruct virtio_vsock_pkt_info *
>  	if (!zcopy)
>  		skb_len +=3D payload_len;
> =20
> -	skb =3D virtio_vsock_alloc_skb(skb_len, GFP_KERNEL);
> +	/* Only charge packets that carry payload. Control packets (credit
> +	 * update, shutdown, reset) must not fail because the memcg is full.
> +	 */
> +	skb =3D virtio_vsock_alloc_skb(skb_len,
> +				     payload_len ? GFP_KERNEL_ACCOUNT : GFP_KERNEL);
>  	if (!skb)
>  		return NULL;
> =20

[Severity: High]
Does virtio_transport_collapse_rx_queue() strip the memcg charge from these
skbs?

On vsock_loopback, vsock_loopback_work() passes the sender-accounted TX skb
directly into virtio_transport_recv_enqueue().  When rx_queue reaches
buf_alloc / SKB_TRUESIZE(0) entries, virtio_transport_collapse_rx_queue()
copies payloads into new GFP_KERNEL skbs and frees the originals:

net/vmw_vsock/virtio_transport_common.c:virtio_transport_collapse_rx_queue(=
) {
	...
			new_skb =3D virtio_vsock_alloc_linear_skb(alloc_size +
					VIRTIO_VSOCK_SKB_HEADROOM, GFP_KERNEL);
	...
			consume_skb(skb);
	...
}

Each consume_skb() uncharges the sender's memcg while the payload stays in =
an
unaccounted skb on vvs->rx_queue.  An unprivileged task inside a memory.max
cgroup can send packets between GOOD_COPY_LEN and MAX_COLLAPSE_LEN on a
loopback socket to trigger collapsing and pin unbounded unaccounted memory.

Switching that allocation to GFP_KERNEL_ACCOUNT alone would not cover
vsock_loopback, since vsock_loopback_work() runs in a root-cgroup kworker;
preserving the charge requires explicitly charging the socket or source skb
memcg (for example via set_active_memcg()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-vsock-l2-v=
2-0-90822a0ee463@gmail.com?part=3D1
