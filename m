Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798098715;
	b=znrdlCxCg5wmfdDY3h9KkuIr8ZLOoU9wyO/hFd2X8JtDnkOdFlCq5831m0zhgKOrV6ZM
	 3aXl/W946r+lWuXlKAwcbp3xHKJK8f7NCQPBjAblszF0ZQd04YMEtCQHuNhkQTV/7GCgJ
	 qutiOG/IIPvDLpVtJpt2Q2vsHG2Q6CDd3mEoOqdArjRyg3zoWWtHHWRyxPzowsNlw8PZJ
	 2xnXVSOz99zMEmjbvZG456AQdhVctjGGy1q9it0gAqByZnI4qWirzlvtxD43tFbWguMyV
	 QbW7nec8FCI3apWbffoRk9Vybq+WdZOBWwqjf7Zge4wOOCeORTRivR0Wo/xQB5InujA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798098715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NCCuj/v5Z1T/UQwQ2moj+C2WJiwyITY4L5232+y8Npw=;
	b=cf0vwaTVECxCCrfREqQyjH24uiqguEwyl4KOMle38ctEZ8JIu2m4JmFpfes4TImh20oF
	 7YKpoZxLYwG6EN7Gcy3UUM6PggK7d/ueoZTLb104ECAud3Eln4mPzc4i2ltoP42zvnJEf
	 DCN2eRKnehzdF3YSV9iMwf3vRhxSlsAGZ9rJWHJfa1vN8sDJ8WA3FY8hSpPdIKAU0cQqp
	 Mnzq7ZNv3z6ICGhdKqA85W8dz47jOVnhSEVizgyUrqiZBKcuTUv/Wy2Yo77wSXj0gRYtz
	 iyc0ixDvh3bytcwfmQEw1SKe0W+VTjE26guohsgZH7IRJEl36orEp+9OZhhNPgl1Ykw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iN4+RVfv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5029C606A31A
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 07:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iN4+RVfv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A132D1F000D9;
	Thu, 24 Dec 2026 07:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798098714;
	bh=NCCuj/v5Z1T/UQwQ2moj+C2WJiwyITY4L5232+y8Npw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iN4+RVfvik+AYqe9STBKVFW91fx4vDNy2H8T3iwSUzlJzMogD1KZh8xVviKbygS9U
	 UnEt1yxoXgJUKr5XZQk9cnPVZwn/hvIp5b6zOrbOK7rBUOkSjoc92tSOwoKfXdyJ4y
	 Zj2706kErvcGbtKPL1fI8xUS7AkcC1VDJk3q6R5kBcikpcFqFRA8Rvun+H3/kTFhpT
	 CViLAkCTMWv1NVaiUqaWZP0RQEqV5LUidKCwluNIeBUjdlPp1xBQmsEhrrNeH+K06Z
	 vOajtLMz6gMUFTOhjFrHafJdB5uAd1ZoTs/DPHIejkT0TjiXHFjnCDenb5jqzH2I3b
	 bLMYKZJSHmvEQ==
Message-ID: <sashiko-outbox-287028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] spi: virtio: reject short successful responses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261224073555.1581786-1-shawnq1@163.com>
References: <20261224073555.1581786-1-shawnq1@163.com>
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
Date: Thu, 24 Dec 2026 07:51:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] spi: virtio: virtio_spi_msg_done() reads result before checking
  short len
--

commit bf3977168f82608b5dc4bd9f1db4a3435bcb54f6
Author: Shawn Shao <shawnq1@163.com>

spi: virtio: reject short successful responses

This commit records the requested RX length in virtio_spi_req and converts
short successful virtqueue responses into VIRTIO_SPI_TRANS_ERR in
virtio_spi_msg_done().

> diff --git a/drivers/spi/spi-virtio.c b/drivers/spi/spi-virtio.c
> index 76d73d4a696eb..cc4694208a2b6 100644
> --- a/drivers/spi/spi-virtio.c
> +++ b/drivers/spi/spi-virtio.c

[ ... ]

> @@ -45,8 +46,15 @@ static void virtio_spi_msg_done(struct virtqueue *vq)
>  	struct virtio_spi_req *req;
>  	unsigned int len;
> =20
> -	while ((req =3D virtqueue_get_buf(vq, &len)))
> +	while ((req =3D virtqueue_get_buf(vq, &len))) {
> +		/* A short response must not be mistaken for TRANS_OK. */
> +		if (req->result.result =3D=3D VIRTIO_SPI_TRANS_OK &&
> +		    (len < sizeof(req->result) ||
> +		     len - sizeof(req->result) < req->rx_len))
> +			req->result.result =3D VIRTIO_SPI_TRANS_ERR;
> +
>  		complete(&req->completion);
> +	}
>  }

[Severity: Low]
Can this read unwritten DMA memory from req->result.result when len is
less than sizeof(req->result)?

virtqueue_add_sgs() maps spi_req->result with DMA_FROM_DEVICE. On
non-coherent architectures that invalidate cachelines without writeback
(such as MIPS R4K), kzalloc_obj() zero-initialization is not guaranteed
to survive if the device writes zero bytes.

If the stale byte in memory happens to be VIRTIO_SPI_PARAM_ERR,
req->result.result is left unchanged and virtio_spi_transfer_one() returns
-EINVAL instead of -EIO.

Checking len < sizeof(req->result) unconditionally first avoids reading
unwritten DMA memory while still keeping explicit device error codes when
len is at least sizeof(req->result).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224073555.1581=
786-1-shawnq1@163.com?part=3D1
