Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458991;
	b=CVcwgqxfAfQlFCfW56WuaY0AiPeXUZr4ai2p97HDvjxrFtZY4FSp+4YN4rkNLtUX6Hdi
	 w5xStPJOuJafnYYigxGPfQe3jaDq0x5DUAQePUijMPT9/32J8hhE3x1Eeng7pIfEAKfdk
	 YYGJnw02AAgYwcQNRcwjBq1nqz1nmMUNSsxKR/+ewveDTa8LNTH5ebka9PQDX/mOLJQcy
	 lCxMEnmMfSL0P8JMn0vTW8OMX2FIZCvmaVxRJIEfNdfRMxgQPGvhs81WMghxvzFqSM28i
	 9Xt5qG1Ak1glAq2JPKCq5CudKjCCG8+YMgvgDV5bh7UH6eEF3ZcYttzA3K4aNSbQxSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YZkluxvLv7R67S+hB4i5g5BuSjuRZk+qkKzBPcUA8dQ=;
	b=rkZF66tfQ3MpXJRcIIi+w75HibnfUQM23v+wQSccDVsBZqc9lvXXsdr7eXYU1xtj235M
	 AcmUagXhh/wFHbRQAoc8Se+UP0ZAOYYpgiPWODZdMQfM1jryUF9Ccn5ah7Z9/LpsP050i
	 6rqVS4D6PaWoZoItNufdVYsoL8mpmvyJBXSFrGdcLbxVBRSMDavuqkuKcY9NWn5ht8VGu
	 S9OLLRCQbddPGj/x538cqeL+Sg36KG32ls6Qz/CqcTjZ4LjmuVZhIwmblPw0WJVsDWyhm
	 utWPVe94nU4qehfkSo0Nk8gFwoG4d9a++iWVZNRymRRaWQGHbwBgVlT0CKnJGX2q1OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D/Hj+55o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D00606A32E
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 22:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D/Hj+55o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8A2B1F00936;
	Wed, 16 Dec 2026 22:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458991;
	bh=YZkluxvLv7R67S+hB4i5g5BuSjuRZk+qkKzBPcUA8dQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D/Hj+55oOt6IT8opBz8JZ/ItUdoiEQ9sFzCXX2vT69WL6zJs4isWza0Td9gEqNkBx
	 qV/4liFJf7rXx9+ijxzvGqnPytmMM8YhMbMyvPwBMjpVXMYnerCuCv8rZqVGzdGWY8
	 FAmWMlqxXzHs9sVRZyy7KnTuBz8/YmTz4yM3PifRSyDsFxTZASDfXO4lE27TV47r6C
	 /ZYegG/gClX8z2rlD74uyyky90oH7mCmxUu1Nh8KXFk6xl975KtK/BajD9s17GMjMg
	 ccOn3iUsXl7k65kSoFLH9yLCj1oUZIF9eyFaJIQXL6oJyGxGzH+D0+dFAzqcVOujUw
	 raknXfwkAjmkw==
Message-ID: <sashiko-outbox-274091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/3] virtio-blk: Support device_id and scsi_name
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kevin Wolf" <kwolf@redhat.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261216220002.165095-4-kwolf@redhat.com>
References: <20261216220002.165095-1-kwolf@redhat.com>
 <20261216220002.165095-4-kwolf@redhat.com>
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
Date: Wed, 16 Dec 2026 22:09:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Critical] virtio-blk: virtblk_attrs_are_visible() reads config before
  feature check
- [Low] virtio-blk: missing Documentation/ABI entries for device_id and
  scsi_name
--

commit df1adb10c4e21510df78d95eb168732b7eeca767
Author: Kevin Wolf <kwolf@redhat.com>

virtio-blk: Support device_id and scsi_name

This commit generalizes virtblk_get_id() to take an identifier type and
exposes device_id and scsi_name sysfs attributes when
VIRTIO_BLK_F_EXT_GET_ID is negotiated and the corresponding length is
non-zero.

> diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
> index 5eefd2ee7df2d..8d55bb8ed9ec6 100644
> --- a/drivers/block/virtio_blk.c
> +++ b/drivers/block/virtio_blk.c

[ ... ]

> @@ -1220,6 +1254,8 @@ static DEVICE_ATTR_RW(cache_type);
>  static struct attribute *virtblk_attrs[] =3D {
>  	&dev_attr_serial.attr,
>  	&dev_attr_cache_type.attr,
> +	&dev_attr_device_id.attr,
> +	&dev_attr_scsi_name.attr,
>  	NULL,
>  };

[Severity: Low]
Should these new sysfs attributes (device_id and scsi_name) be documented
under Documentation/ABI?  Documentation/filesystems/sysfs.rst requires
all new sysfs attributes to have ABI documentation covering their format
and visibility.

> @@ -1230,11 +1266,25 @@ static umode_t virtblk_attrs_are_visible(struct k=
object *kobj,
>  	struct gendisk *disk =3D dev_to_disk(dev);
>  	struct virtio_blk *vblk =3D disk->private_data;
>  	struct virtio_device *vdev =3D vblk->vdev;
> +	u8 len;
> =20
>  	if (a =3D=3D &dev_attr_cache_type.attr &&
>  	    !virtio_has_feature(vdev, VIRTIO_BLK_F_CONFIG_WCE))
>  		return S_IRUGO;
> =20
> +	if (a =3D=3D &dev_attr_device_id.attr) {
> +		virtio_cread(vdev, struct virtio_blk_config, device_id_len,
> +			     &len);
> +		if (!virtio_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID) || !len)
> +			return 0;
> +	}
> +	if (a =3D=3D &dev_attr_scsi_name.attr) {
> +		virtio_cread(vdev, struct virtio_blk_config, scsi_name_len,
> +			     &len);
> +		if (!virtio_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID) || !len)
> +			return 0;
> +	}

[Severity: Critical]
Can this call virtio_cread() past the end of the device's config space
when VIRTIO_BLK_F_EXT_GET_ID is not negotiated?

virtblk_probe() calls device_add_disk() with virtblk_attr_groups for every
device, so virtblk_attrs_are_visible() runs regardless of negotiated
features.  Devices without VIRTIO_BLK_F_EXT_GET_ID (or later config
fields) can legitimately expose a config space smaller than 60 bytes.

On modern virtio-pci, vp_get() hits BUG_ON(offset + len > mdev->device_len)
and crashes the kernel during probe.  Checking virtio_has_feature(vdev,
VIRTIO_BLK_F_EXT_GET_ID) before virtio_cread(), or using
virtio_cread_feature(), avoids reading past the config space.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216220002.1650=
95-1-kwolf@redhat.com?part=3D3
