Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823380;
	b=OyI9uqvJ/RFosuMYwmSG4MizgXV2cZARZUUe2hnDjys6JEoRNXXNCGuYqn6RXb959Bvr
	 GO6EE7ReJx8Xq1NulHE2QvzChx9YM5QSETEKCCM3V0AfwBY1HiFncFjyqVYBolFQIAyGH
	 AoRY6f9wOzN6WuylOmszIeIVBGXpWgnVx81XBUg9dRcLkYgAnP1crVj19Eu2AAxqpIAnC
	 Ba/8i4BFiXOEOVB3ZwlTKPxO/w0xyJPFrSW+hgSkSOWD1HHkFrMVNukGvt1RyQ+J+9rV8
	 q+0EJdoeZmsA/UZi8c026c295v1YUmZhJSEHbnntjwR6+BLLo36f4G1UzVw6jsGObsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823380;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nOu3B6ycMH1zH+7zIk4J/01EzVbGWv9vcedjFGtKPgM=;
	b=kU0RflEBaIxiG9Ypnz0ODi8Urfvc0Ngp0mKrZZwOiycvr9jA5A/GTGUHJpaTiqNwMmFu
	 +Ymgn4ymWf1us01fB61Fis+GZesbzOpUdLNlu2oC1yuGEjfTmKIY4vcr444k0zzHoIVj6
	 wav7G3Ki1XSH4sD+uDUXc+iO023e2dCOSpNoVSrQAAwCaw9Zb+qXH5cgfrWJzCCBjFTYw
	 x3mPnr7d9wgOYsoAVzaXBGYJUojX0a4mLqEwZ5iyTcF9E7aDXDVYbhjI+NBxIP6D5zPZC
	 37BLYlVCZaeNVOWkzhlMvPC5IzfIebx8aq84WQLKBPr4v0OVExQT7SkO9e3Nvk2PfnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPGVgKBw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0363F606A31A;
	Mon, 21 Dec 2026 03:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QPGVgKBw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48FC81F000D9;
	Mon, 21 Dec 2026 03:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797823379;
	bh=nOu3B6ycMH1zH+7zIk4J/01EzVbGWv9vcedjFGtKPgM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QPGVgKBw/KrEWO38y1eAbCOAvCTXUtyONAkTM8jNlrb0M8yOGB/Gyoh4I3orCJY4x
	 yimJR71cDwIXQJ9aRTaPUGYYMKcNd8nqYHnZbecEsO5FBywAK27r5JnOqi/fKtLtlm
	 0+V+E3jjDhE/1HaCRhBkL/Zg4abQFFKvP5m2r1GtWl0DHXFc8ZbZjGRettvulnG1a5
	 sTlU1U7YaenOGq20A00BjhTNbKeLkUBZJ9/n5Rkthm7NpC7oO8QNMoLsfhBfNkhwnV
	 1LP/ZW0VNuEW5vS2GzGsM7eNp2g5VD70k2BGYO/UxywdyfSwZ1V7R0H1eXBU8f9a9H
	 zBX9AMW5hM9eA==
Message-ID: <sashiko-outbox-280902@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] vfio/virtio: Clear the device state buffer before
 each DEV_PARTS_GET
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Widner" <jameswidner2@gmail.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261221030809.2623255-3-jameswidner2@gmail.com>
References: <20261221030809.2623255-1-jameswidner2@gmail.com>
 <20261221030809.2623255-3-jameswidner2@gmail.com>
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
Date: Mon, 21 Dec 2026 03:22:58 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] vfio/virtio: res_size > ctx_size check breaks PRE_COPY state
  growth
- [Medium] vfio/virtio: synchronous sg_zero_buffer() adds STOP_COPY
  downtime
- [Medium] vfio/virtio: DMA_FROM_DEVICE discards sg_zero_buffer() on
  non-coherent DMA
- [Low] vfio/virtio: non-yielding sg_zero_buffer() over unbounded u32
  ctx_size
--

commit d407aae89911563facf3b2d21b53ad46d1387981
Author: James Widner <jameswidner2@gmail.com>

vfio/virtio: Clear the device state buffer before each DEV_PARTS_GET

This commit clears the first ctx_size bytes of the migration data buffer
with sg_zero_buffer() before each DEV_PARTS_GET admin command and fails
the read with -EIO if the device reports a result larger than ctx_size.

Link: https://lore.kernel.org/all/178835473723.3394541.8002424749068111766@=
kernel.org/

> diff --git a/drivers/vfio/pci/virtio/migrate.c b/drivers/vfio/pci/virtio/=
migrate.c
> index 5e47f349511ca..9a359c8f77a7b 100644
> --- a/drivers/vfio/pci/virtio/migrate.c
> +++ b/drivers/vfio/pci/virtio/migrate.c
> @@ -574,16 +574,32 @@ virtiovf_read_device_context_chunk(struct virtiovf_=
migration_file *migf,
>  		sg_mark_end(sg);
>  	}
> =20
> +	/*
> +	 * A device may write only a prefix while reporting a longer used lengt=
h.
> +	 * Clear every result range before submitting it, including recycled
> +	 * buffers, so the unwritten suffix cannot expose prior contents.
> +	 */
> +	if (sg_zero_buffer(buf->table.sgt.sgl, nent, ctx_size, 0) !=3D ctx_size=
) {
> +		ret =3D -EIO;
> +		goto restore_end;
> +	}

[Severity: Medium]
Can DMA_FROM_DEVICE mapping discard the zeros written by sg_zero_buffer()
on non-coherent DMA platforms?

virtio_pci_admin_dev_parts_get() submits buf->table.sgt.sgl to
virtqueue_add_split(), which maps it with DMA_FROM_DEVICE.  Because
sg_zero_buffer() only calls flush_dcache_page(), dirty zero lines are not
written back to RAM on non-coherent ARMv7, PowerPC, and MIPS platforms.

For cache-line-aligned DMA_FROM_DEVICE buffers, arch_sync_dma_for_device()
on those architectures invalidates the D-cache without writeback,
discarding the zeros before DMA starts and leaving stale contents in RAM
if the device writes only a prefix.

[Severity: Medium]
Does zeroing ctx_size bytes synchronously before every DEV_PARTS_GET add
unnecessary downtime during STOP_COPY?

virtiovf_pci_save_device_final_data() calls this function while the VM is
paused on the PRE_COPY_P2P -> STOP_COPY transition.  Running
sg_zero_buffer() with SG_MITER_TO_SG dirties and flushes every page right
before DMA_FROM_DEVICE overwrites it, directly extending the pause.

Buffers recycled through migf->avail_list only hold earlier state from the
same migration session already read from this fd.  Zeroing newly allocated
pages once at allocation would avoid re-zeroing recycled buffers during
PRE_COPY and STOP_COPY.

[Severity: Low]
Can sg_zero_buffer() stall the CPU and virtvdev->state_mutex on
non-preemptible kernels when ctx_size is very large?

virtio_pci_admin_dev_parts_metadata_get() returns ctx_size as an
unconstrained u32, and sg_zero_buffer() loops over every page without
calling cond_resched().  On CONFIG_PREEMPT_NONE/VOLUNTARY kernels, zeroing
a large buffer holds the CPU and virtvdev->state_mutex without yielding.

> =20
>  	ret =3D virtio_pci_admin_dev_parts_get(migf->virtvdev->core_device.pdev,
>  					     VIRTIO_RESOURCE_OBJ_DEV_PARTS,
>  					     migf->obj_id,
>  					     VIRTIO_ADMIN_CMD_DEV_PARTS_GET_TYPE_ALL,
>  					     buf->table.sgt.sgl, &res_size);
> +
> +restore_end:
>  	/* Restore the original SG mark end */
>  	if (unmark_end)
>  		sg_unmark_end(sg);
>  	if (ret)
>  		goto out;
> +	if (res_size > ctx_size) {
> +		ret =3D -EIO;
> +		goto out;
> +	}

[Severity: Medium]
Will rejecting res_size > ctx_size regress PRE_COPY when the running VF's
state grows between DEV_PARTS_METADATA_GET and DEV_PARTS_GET?

Both virtiovf_pci_save_device_data() on RUNNING -> PRE_COPY and
virtiovf_precopy_ioctl() run while the VF is still active.  Because
sg_mark_end(sg) does not trim sg->length to ctx_size, the submitted
scatterlist holds at least round_up(ctx_size, PAGE_SIZE) bytes (or more).

A spec-compliant PF can legitimately write res_size bytes into that
remaining capacity and succeed.  Returning -EIO here fails
VFIO_MIG_GET_PRECOPY_INFO and aborts the RUNNING -> PRE_COPY transition.
Zeroing and validating against the full submitted SG capacity avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221030809.2623=
255-1-jameswidner2@gmail.com?part=3D2
