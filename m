Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525946;
	b=H3h/hZoL0f0Wv67EfZ88/BvrlLce0p5LZsPtTg3KMnKZi+GV6ibKCIp/91h81zptVR5S
	 q9zqhE7ia8us/ddQJFPQTBnvb0Ih9vpBHf/OUWt4nYiyXcrOlv3gV93XI9Y3U93pzAHfK
	 O6mf8ckWlZPv2F8TUPgWLBu3QvtWMJjX9te0k8IvM4oh12KIeclowoEzey4I2W/hygYrx
	 uYfFnPivd1tW9MwRwPYB25euBEkFOInzw1rxLahKX0crTzczQd35QFXZrKzMk+5l4z5u/
	 1h950CyIdi1brEIW0p6oKmyXDmG392g9ID/IfNu/oq5hF1ysrh29Y4WrSv1Mb1j07BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525946;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gfs2R1KZ3LGVszOwTzXcrhINi6sK0/GQLtYugRYJzEk=;
	b=F4aak2CTvZV2KoJI6jdPRLEiOJTWAPR2BYhsWEYYpoF+hdaxKgXV9R/OtnMhZXRH+x61
	 yz9MWDMXlzrNkT6Ic46+ITJTFVV90g2n9R6oGJCbdYeSspP7pqeSGi74BQA4/pxWJy8pX
	 FDDDpF68f8castpMWhcJOESaSN5kvVfe/fL4aoWClKjhYjm9nmYFxQlFdv8nKFbjMPMDE
	 7Be+m01xbXDJ4XX+Nua8U0ieOwVSfcauBriI8W6HteqhKPWfp8ZOGKpZEE7MWDnYuGyQl
	 TZdXfpUiD0s6twain+4qlhGeK6ruPNvSBpVsetc+U/FjMwn+uTgyOhLDGGAjTMP8GCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yj2QZo8r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E3E606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yj2QZo8r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7B11F000D9;
	Thu, 17 Dec 2026 16:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525446;
	bh=Gfs2R1KZ3LGVszOwTzXcrhINi6sK0/GQLtYugRYJzEk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yj2QZo8rhacZegT8aDoNjB2nztFW0Hm7mWtkfrseEcPzdXrdbaTFrCvIVUG6EjTk6
	 4zKBqmm22vQUK9NmbTellmeG4rMpK81e7RTo7JqqPOYHc33D534z7CwNQbhrDKOB6H
	 etDOE3bQ9kHxWOwdYM7rPCDJCXQ7O6OqMBnWLWK2Hkw094+ixzrnnGTue2k9EU83jg
	 JlnTGwzjowImdx5HVlluDRd/BcjTN/WrnPeRvAnkZeXIcVKX2c2EBTr3wRGcMFvWPV
	 MA/efFFkl0QCXPrj/pR7HrZkhijo40emj/l7ywn+Brs8TMglqysbXk8Jl8b+FUUlJR
	 GAEGzDh4F6j6w==
Message-ID: <sashiko-outbox-275670@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/14] virtio_ring: return -ENOMEM when a packed ring
 mapping fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jasper Wise" <jaspwise@amazon.co.uk>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261217161924.1174113-6-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-1-jaspwise@amazon.co.uk>
 <20261217161924.1174113-6-jaspwise@amazon.co.uk>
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
Date: Thu, 17 Dec 2026 16:37:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] virtio_ring: Fixes trailer cites f7728002c1c7 instead of
  1ce9e6055fa0
--

commit 8ad07629efc451383424fd3f458793a092f69df6
Author: Alexander Graf <graf@amazon.com>

> virtio_ring: return -ENOMEM when a packed ring mapping fails
>
> Commit f7728002c1c7 ("virtio_ring: fix return code on DMA mapping
> fails") moved virtqueue_add_split() and virtqueue_add_indirect_packed()
> to -ENOMEM, because virtio_queue_rq() maps -EIO to BLK_STS_IOERR and
> the request fails. We still return -EIO from virtqueue_add_packed(),
> and virtqueue_add_packed_in_order() copied that when it was added later.
>
> Guests that bounce their I/O through swiotlb (SEV-SNP, TDX, s390 secure
> execution) run the pool out with enough I/O in flight. On a split ring
> virtio_queue_rq() reports BLK_STS_RESOURCE and the block layer requeues
> the request. On a packed ring virtio_queue_rq() reports BLK_STS_IOERR
> instead and the error reaches the filesystem.
>
> Return -ENOMEM from the packed unmap_release paths too. Both are reached
> from a single goto on a failed mapping, which is where
> vring_map_one_sg() already produces -ENOMEM.
>
> That way every ring layout reports the same errno, and the block layer
> requeues the request instead of failing it.
>
> Fixes: f7728002c1c7 ("virtio_ring: fix return code on DMA mapping fails")
> Fixes: f6a15d854986 ("virtio_ring: add in order support")
> Assisted-by: Kiro:claude-opus-5 checkpatch sparse
> Signed-off-by: Alexander Graf <graf@amazon.com>
> Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>
> Signed-off-by: Jasper Wise <jaspwise@amazon.co.uk>

[Severity: Low]
Should the first Fixes: trailer cite 1ce9e6055fa0 ("virtio_ring:
introduce packed ring support") instead of f7728002c1c7 ("virtio_ring:
fix return code on DMA mapping fails")?

Commit f7728002c1c7 ("virtio_ring: fix return code on DMA mapping fails")
only updated virtqueue_add_split() and virtqueue_add_indirect_packed(),
whereas the -EIO return in virtqueue_add_packed() was introduced with
packed ring support.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217161924.1174=
113-1-jaspwise@amazon.co.uk?part=3D5
