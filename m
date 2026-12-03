Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310359;
	b=sP+aK8ncZJwKCiH1YBV4sK1jDdZVVnENZic67JLPk3wvJnX+9tvWluHyzSSsQPkxHCFd
	 tZMQAQQsB95CmcICsF4nS6s3Gp51UTI+Rz/VzKR45fmf3899KLBHeLeOC64wXxQqyYpF9
	 mDMwodWMLVyS1vP8FeVDZQIoyBnFp77QhpbvYsEP++Hu0xNNjm7r8v74Apmg++g8e/xqY
	 Dw10S9yLd1sxzQg27BhQiLqBRUpiV4RIeJwuMVMSuPjh8AwaWbioyxD/FUmBGfXJU3HHE
	 wWJb+mTxSlsixw3WEytj5PrhGy4LZp+u/98SUx/w9yoqXtM6BPLYMsVSajklWZSxQiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fmRwCksOfhunfCzYvGYH4ZsGGpNh0llAM/Fx0euIqiY=;
	b=hvx+p7JRD2KzZ4qO1ncjKskzVvCfGOdiR7vexJy2Bl/njei26QNo3BiDHPz97ZvKudE2
	 I3MkaLpTmeke6eXdalnYw4XcTG0Hw7ap9ye3YbyYmwHvRrsNJioV2Ujce252KyS7zLXD7
	 L5pGbgxXQUrOkoseUzNwIJ9TW8v7DK2dsQgW+AOBB8kdoT5GZfQ7BwUV1gqqEgfG9kZCn
	 eRxmelyaD9VAnUocm8mqoAYXPjsvRSqPLvhQVoMGjImQXe26hAKmRzRxM5flUdypX/siO
	 iH82WVRk5c5KpST97HTi9UZ3eh+A0JoH74qOAtPRnzm5z6mOFRr1X5g+Wj9WZln1fHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFJSNpPF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987EA606A684
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 15:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFJSNpPF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A3DE1F00898;
	Thu,  3 Dec 2026 15:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310359;
	bh=fmRwCksOfhunfCzYvGYH4ZsGGpNh0llAM/Fx0euIqiY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NFJSNpPFbNIW+DXXU9KiUL4rWtjXYf/Qc28AecS38cJnyd+um85GM/gB7hE/0H3vK
	 YfNCy8RsgY2ZvgsHmedde/P3gfgUqeC4UhuD7d4+lishbvxf9xV/ITpmJlD1b33Nho
	 xJJJfJ3pEFITjimOP4zh/raTDjvNlPH9gD7v4R3slnWYzo5WduWLNlMb1fiRkiluWg
	 /J7gbpL7YtoI+lKiWBOjIpRyCFvzl9/voN0/xEVYhsFwMWkNcuhUQLoxikR4QYldD+
	 dN32PgBTJj5JLyxFahBZ+Fco/rDyL9u6b8IG/B9pETtrw78pQ6IvkE6byWQLg+bGGd
	 jQekyppmnNlsA==
Message-ID: <sashiko-outbox-248061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v24 07/14] virtio_net: Create a FF group for
 ethtool steering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shahar Shitrit" <shshitrit@nvidia.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261202150502.3350030-8-shshitrit@nvidia.com>
References: <20261202150502.3350030-1-shshitrit@nvidia.com>
 <20261202150502.3350030-8-shshitrit@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 15:05:59 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] virtio_net: spurious WARN_ON_ONCE() in virtnet_ff_cleanup()
  on destroy error
--

commit 5c257586f26d962c6d07dc4ada5dd7ba143b698a
Author: Daniel Jurgens <danielj@nvidia.com>

virtio_net: Create a FF group for ethtool steering

This commit creates a flow filter group object for ethtool steering rules
during flow filter initialization and destroys it during cleanup.

> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 03aea14da492e..d5ca5a4d4378c 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c

[ ... ]

> @@ -5993,9 +6016,18 @@ static int virtnet_ff_init(struct virtnet_ff *ff, =
struct virtio_device *vdev)
> =20
>  static void virtnet_ff_cleanup(struct virtnet_ff *ff)
>  {
> +	int err;
> +
>  	if (!ff->ff_supported)
>  		return;
> =20
> +	err =3D virtio_admin_obj_destroy(ff->vdev,
> +				       VIRTIO_NET_RESOURCE_OBJ_FF_GROUP,
> +				       VIRTNET_FF_ETHTOOL_GROUP_PRIORITY,
> +				       VIRTIO_ADMIN_GROUP_TYPE_SELF,
> +				       0);
> +	WARN_ON_ONCE(err);

[Severity: Medium]
Can WARN_ON_ONCE(err) fire during PCI surprise removal?

On surprise hot-unplug, virtio_pci_remove() calls virtio_break_device()
before unregister_virtio_device() -> virtnet_remove() ->
virtnet_ff_cleanup().  Because the admin virtqueue is already marked
broken, virtio_admin_obj_destroy() returns -EIO (and can also return
-ENOMEM if its GFP_KERNEL buffer allocation fails), triggering a warning
backtrace or a panic when panic_on_warn is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202150502.3350=
030-1-shshitrit@nvidia.com?part=3D7
