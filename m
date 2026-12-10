Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914399;
	b=ySe5T6RrlQ8rgq/YB1wj6DGmSam1w6fnM+gRdmB8pZEWMHAYvj/Yy0U9kGXe+lH3z7iJ
	 OJd9cInEkCHrkn/id+Nj5fq0Ao0BYtaJeByHZdusPcewBILXYcHBQF0N/vToo6pyNzOzw
	 UiercrkpbfdgepTRgtBE3/JwsUPuToLFytNhVdibrWRFUqzoxZtC/zFOLYrwvbUI+OEC0
	 Xem2hRRu4xPQQoP58dnLsoWJBKR7bwZ6TCfHov5vNLe/9OTozG56NamDvYC3e5lbeYv7I
	 frOvYj+jizuw5yhztINiNl6L02Jx8BhjSkph803rKsit5KTBDB5Rnxe5CFwDXS7HoYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914399;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IQRZhHv0dlkd84wvreho2bbpWNFVsC63dScS7BSRPeY=;
	b=WsGgjAQBVJmeSNdcuXq2xWnfOFqd2ynSFjGL4R1t5NOUoet7aI8ZGrTBJCR7Zvjacho7
	 n6yUyGK9lyYGrsT2rkx9Uy2RNpf1MnS+ECMabU04scvz/q5j7h8CBHFzzO3ZTAvSSZevS
	 2AgHAL+TfYp02ONucy2Va4NWlQBmIHiFYFu3LPGdpubpHfowcEbqkam4dqZ7k3UF+nu3B
	 vZgX0C9Vb51oc7qks+b9lXwvNpiNjjxnl6MgjOaCtx/90ybd8/3EtrUx01WEe9e4wBzJR
	 XMEPPKUmF8RSHx7pdiVFrAFy5MCfqfZsvEQF9LtXnHcUiNWFElk2MsE/CU844WYCuXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fj3UtHux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF79606A330;
	Thu, 10 Dec 2026 14:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fj3UtHux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32FFF1F00A04;
	Thu, 10 Dec 2026 14:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914399;
	bh=IQRZhHv0dlkd84wvreho2bbpWNFVsC63dScS7BSRPeY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fj3UtHuxApeXTI8hAaJo9omqWhdryqFIfZbmloKAkElkJcREGVYaSylKSxI+QXN4n
	 GHE+2YZJ6t4/gd5pZeW9R93c5lh7ydcfx4MIFsyNdUcWMj/ggmuQjXVb8GlIdQOe06
	 UA/8qybbY0Id0CzSTOpvnNOogJVrh2ZOj6d0uns1KFlGUCqTr7OEV0vW+fTgO4gTju
	 qFtLhAdJX2kIetZFgfwxDw3Fu5Gext8FbolXD0cXYpCIo12nB6JFRd7XXcZ3DETxze
	 f4oV4I8Ni7C/6nKsIfCcnAiYDY8lj7AStFeSA6sUlPtGJOq9+9L9qxN9q4I82LyX9U
	 z6sTh650aFgEg==
Message-ID: <sashiko-outbox-261361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v8 3/3] vsock/virtio: amortize RX socket
 locking for stream packets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Jia" <physicalmtea@gmail.com>, virtualization@lists.linux.dev
Cc: kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261209145249.143330-4-physicalmtea@gmail.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
 <20261209145249.143330-4-physicalmtea@gmail.com>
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
Date: Thu, 10 Dec 2026 14:53:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] vsock/virtio: stale batch_pkts after flow switch in
  virtio_transport_rx_work()
--

commit 892358dadba9232f679dbb54d66f642e9ec9b296
Author: Jia Jia <physicalmtea@gmail.com>

vsock/virtio: amortize RX socket locking for stream packets

This commit retains the connected socket lookup reference and socket lock
across up to 64 consecutive STREAM/RW packets for the same established
socket in the virtio-vsock RX worker.

> diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_tran=
sport.c
> index 4f9aa9c4c3aa5..1e6215b95ab78 100644
> --- a/net/vmw_vsock/virtio_transport.c
> +++ b/net/vmw_vsock/virtio_transport.c

[ ... ]

> @@ -685,11 +693,41 @@ static void virtio_transport_rx_work(struct work_st=
ruct *work)

[ ... ]

> +			if (!virtio_transport_recv_pkt_batch(&virtio_transport,
> +							     skb, NULL,
> +							     &batch_sk)) {
> +				batch_pkts =3D 0;
> +				continue;
> +			}
> +
> +			if (++batch_pkts >=3D VIRTIO_VSOCK_RX_BATCH_MAX) {
> +				release_sock(batch_sk);
> +				sock_put(batch_sk);
> +				batch_sk =3D NULL;
> +				batch_pkts =3D 0;
> +			}

[Severity: Low]
Should batch_pkts be reset when virtio_transport_recv_pkt_batch() switches
batch_sk to a different established SOCK_STREAM socket?

On a flow switch, virtio_transport_recv_pkt_batch() releases the old
socket, locks the new one into *batch_sk, and returns true.  The previous
socket's batch_pkts then carries over and can prematurely release the new
socket's lock, causing an extra lookup and lock_sock() on its next packet.

Comparing batch_sk against its previous value after the call (or grouping
batch_sk and batch_pkts together) would reset the counter on flow switch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209145249.1433=
30-1-physicalmtea@gmail.com?part=3D3
