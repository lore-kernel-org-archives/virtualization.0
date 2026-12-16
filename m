Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459009;
	b=5GjmcTca4WcbJ+wbehQuhZu1LFUDoTiS9OdvplCraH3iHe3RiQspm4KJCYkffMqj/NPd
	 31E53iNB81L1uhkx9P+s346oO0wMzgKd+WFf6RpF8CJqOUylCltB8Ij8kGH/eD4hz12Cx
	 cRt9L4NnlIsaFss7ZLDC1nWH/U5mo3nkBE1QsUim0LRYYIUtieDrFi7ohViUTYmR7gXZf
	 qLcixqQwPnrvcbTG5ptFiMBfguXwkCWee19j6JXAYZZgAYDnjgckEKpEavIY7TiuQ+W7m
	 M0BNVcZPmAJhPbNPAJKEDEFL3nLueGiFSUIbxdu+rSU4Rnh1V9hl1vi+1J82YGPOYYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YcQDLmzqG7Vku/qi38uBc6BEKd4mTtwpO2knif7rlNs=;
	b=MIvToVAX5IdKzy1u2Zuuo8JRzfwYWrlsur24H+gJfygxdokErqZ8vGnsBU9mHDDMi90T
	 NbvAy+3QqmYgIH/7Gv5erwOHqCGEop9tiBh/+rGLmcH1H6BLrQudV4ttTXwLS8ivCY99+
	 njFMvSDi06NYt2l5/oi8PInTQqC8MMAN7hbULyD5bObzSPxQZCHB7/Ezc6dxeI1NuNR3H
	 c9ye21/Buz1LobA0iqnvkX8oG3DZI8wP9H+FkVpg0vII4/HDn32lIqKF6M1ANLVL8Z5w4
	 yamLfptH8c1kc+WGhBCoSeLSbqOrwCHKP/lV4nfR3FWJaHxLOzNppbFA76hKSy0vBNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xg9/IEjV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2AAF606A33A
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 22:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xg9/IEjV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3961F00936;
	Wed, 16 Dec 2026 22:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797459008;
	bh=YcQDLmzqG7Vku/qi38uBc6BEKd4mTtwpO2knif7rlNs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xg9/IEjVQfsTqBWlPipJg0ng95jyrEtpE8nWVso9Iape/DfcKgtoMbBSwEWCmpu3r
	 45FMDBC3W0tPuzzgm9emulO8R3OPymX1/lnNXmZOCPzsUXEKxFwo83TYUFdL5mGSbc
	 T/dsUxYW1dof7njSTwsLTecj2echBqefLo/jLNKJJHkDVjYRSPcSrV8m1wlllrgdXl
	 dw1beV6DW8tcdxXjE7zex4Iq3iAlyT/jH7EgSCF9SVBepnm4T8y8GBpmArGRi814GA
	 W7/Y2Y1mCRZ+jH8oUqo5aCT9Zejqd7DvmyxQgaQdCEqFZd2nEqWHzimTanCS/cCvPg
	 cRIqKlDXII8BA==
Message-ID: <sashiko-outbox-274093@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/3] virtio-blk: Support long serials
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kevin Wolf" <kwolf@redhat.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261216220002.165095-3-kwolf@redhat.com>
References: <20261216220002.165095-1-kwolf@redhat.com>
 <20261216220002.165095-3-kwolf@redhat.com>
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
Date: Wed, 16 Dec 2026 22:10:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] virtio_blk: serial_show() virtio_cread() races with PCI
  device reset
--

commit 8df581e75a803775d21691cc567f1a78aa91422f
Author: Kevin Wolf <kwolf@redhat.com>

virtio-blk: Support long serials

This commit enables VIRTIO_BLK_F_EXT_GET_ID and reads serial_len from
virtio config space in serial_show() so virtio-blk can retrieve serial
numbers longer than 20 bytes.

> diff --git a/drivers/block/virtio_blk.c b/drivers/block/virtio_blk.c
> index 9b51806489cd4..5eefd2ee7df2d 100644
> --- a/drivers/block/virtio_blk.c
> +++ b/drivers/block/virtio_blk.c

[ ... ]

> @@ -932,13 +932,25 @@ static ssize_t serial_show(struct device *dev,
>  			   struct device_attribute *attr, char *buf)
>  {
>  	struct gendisk *disk =3D dev_to_disk(dev);
> +	struct virtio_blk *vblk =3D disk->private_data;
> +	struct virtio_device *vdev =3D vblk->vdev;
> +	u8 len;
>  	int err;
> =20
>  	/* sysfs gives us a PAGE_SIZE buffer */
> -	BUILD_BUG_ON(PAGE_SIZE < VIRTIO_BLK_ID_BYTES);
> +	if (virtio_has_feature(vdev, VIRTIO_BLK_F_EXT_GET_ID))
> +		virtio_cread(vdev, struct virtio_blk_config, serial_len,
> +			     &len);
> +	else
> +		len =3D VIRTIO_BLK_ID_BYTES;
> +	BUILD_BUG_ON(type_max(len) >=3D PAGE_SIZE);
> +
> +	/* Unsupported? Make it empty. */
> +	if (!len)
> +		return 0;
> =20
> -	buf[VIRTIO_BLK_ID_BYTES] =3D '\0';
> -	err =3D virtblk_get_id(disk, buf);
> +	buf[len] =3D '\0';
> +	err =3D virtblk_get_id(disk, buf, len);

[Severity: Medium]
Can this virtio_cread() race with a PCI device reset?

During a PCI Function Level Reset, virtblk_freeze_priv() leaves the queue
unfrozen (only quiesced) and resets the virtio device, after which
pci_dev_save_and_disable() disables MMIO BAR decoding.  Without reset
synchronization, a concurrent serial_show() reads the disabled BAR:

CPU0                             CPU1
pci_reset_function()
  pci_dev_save_and_disable()
    virtio_pci_reset_prepare()
      virtblk_freeze_priv()
        blk_mq_quiesce_queue(q)
        virtio_reset_device()
      pci_disable_device()
    pci_write_config_word(...)
                                 serial_show()
                                   virtio_cread(..., serial_len, &len)
                                     vp_get() -> ioread8()  <-- reads 0xff
                                   virtblk_get_id(disk, buf, 255)

Reading the disabled BAR violates PCI reset quiescing, can trigger PCIe
Unsupported Request errors, and returns 0xff (255).  serial_show() then
skips the !len check and queues a 255-byte VIRTIO_BLK_T_GET_ID request
that fails once the queue unquiesces instead of returning an empty string.

Caching serial_len during virtblk_probe() or synchronizing config reads
with reset would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216220002.1650=
95-1-kwolf@redhat.com?part=3D2
