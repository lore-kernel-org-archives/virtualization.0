Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318461;
	b=ep+AIEOUco5Zfxq3l+YSFCZU0DQ06K/GYCqanvQylFiyJ+c+9a/zQRmuptgQmKd8BBSW
	 K2qZHTF3YEvi5SGSkjVGlW7TJJT3QIINOkaGgsPcUPGYXPAItd57C+tgITG1fK4miScIT
	 ipcFth3xNGGrhyA6q911Tf6/n6jxa69xSSiNaPQma6wLWE5CYEb0OTeQ0yaQzDxqwO862
	 flwRW9QbeqasTapczboxDydwE4+ZPc1JostWRCtsngZo2np5zLJI+BQOJbb45i+KjxKG2
	 JiHvH8MwWxvg/IZG0AbbJBFYIzll/Qldv6fVtc9cuhMbRNhv1EWGrGPyZydJkA2Ndrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318461;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=INm8NClJDgsSwznGpiIBpIRzs3mAqXuMhQfm2HvKRco=;
	b=10Q8Uipg1JNERC/G1Ikm///HGeinBxS2vsE3CykHVaGc7WVrT0Cr2hTErVvGgi91CGRz
	 u2ac78yxS4iY5wgpnww7FBTUPFcCpLzkZ+Iy2O5av6AhZAOIoNIDyHaz/JoYmVJhaq/Xr
	 zszsaFWtuaCLrcT2Qc23XkUw9smX+SaK57Q1YmaAY6mMlWERoWtbTBJOlvmGpamLAwj87
	 yHzSRaI0dPLdqHQ/T986SJh5mza+7A4slPyJ0icIeHh3x8CKmFoapAeBOgyrAJAeRVS2O
	 1MAhAyBy2Rc1GRHbQod70Ke26CqWXY8vfVpcUOFPHrgP9hGLP3kZgyeBhwtv0Pwghlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7lE93EP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DA2606A688
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 07:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7lE93EP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A312E1F01565;
	Tue, 15 Dec 2026 07:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797318460;
	bh=INm8NClJDgsSwznGpiIBpIRzs3mAqXuMhQfm2HvKRco=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C7lE93EPd6JkjoyobDZNEpbvv3eZQTf8M/4iY92mZvTqsn7NLWprjiqvK10TbBiYh
	 1v6Yl4eeVNfjy9V9wjlY2hAjw1wlUAo6EbaJ44bg2+jQpCgSD89s34DSPHZwUbBzAf
	 5MR5c2YHqxdKd5pzuOxpzchW76RAOLxiB02MhISMmBJQPDypvdjhs8SfTdLZW/eyRq
	 kY3pSmZRBJjMZQe+FfIXxzdUBjPi3AyL0LqncjueEJy5KgCk9VuW46IakH3y8QiZ87
	 qSwBYLjSNNb9UkETngaO7y8FmglJEHar4XW+giD9x+LyNvt9QHe2SqZ5Ors9lf2GFV
	 j5amEMwdatgOw==
Message-ID: <sashiko-outbox-270102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] virtio-pci: validate admin virtqueue range
Reply-To: sashiko-reviews@lists.linux.dev
To: "Annie Kim" <pulpannie@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261215065235.2180912-1-pulpannie@gmail.com>
References: <20261215065235.2180912-1-pulpannie@gmail.com>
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
Date: Tue, 15 Dec 2026 07:07:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] virtio-pci: NULL deref of admin_vq.info after vp_del_vq() or
  failed find_vqs()
- [Low] virtio-pci: duplicated admin VQ checks cause repeated retries in
  vp_find_vqs()
--

commit d729f913fadd2428cf079f4c2a0ca52f443dc1c6
Author: Hyokyung Kim <pulpannie@gmail.com>

virtio-pci: validate admin virtqueue range

This commit validates the device-provided admin virtqueue range in
vp_avq_index() and checks it against the number of regular virtqueues in
vp_find_vqs_msix() and vp_find_vqs_intx().  It also clears admin_vq.info
in vp_del_vq() when freeing it.

> diff --git a/drivers/virtio/virtio_pci_common.c b/drivers/virtio/virtio_p=
ci_common.c
> index 79d3395f37050..0d04e807b47a4 100644
> --- a/drivers/virtio/virtio_pci_common.c
> +++ b/drivers/virtio/virtio_pci_common.c
> @@ -264,6 +264,9 @@ static void vp_del_vq(struct virtqueue *vq, struct vi=
rtio_pci_vq_info *info)
>  		spin_unlock_irqrestore(&vp_dev->lock, flags);
>  	}
> =20
> +	if (info =3D=3D vp_dev->admin_vq.info)
> +		vp_dev->admin_vq.info =3D NULL;
> +
>  	vp_dev->del_vq(info);
>  	kfree(info);
>  }

[Severity: High]
Can clearing admin_vq.info here, or rejecting the admin queue range before
it is allocated, cause a NULL pointer dereference in
vp_modern_avq_cleanup() and virtqueue_exec_admin_cmd()?

Both functions in drivers/virtio/virtio_pci_modern.c read
admin_vq.info->vq without checking admin_vq.info for NULL.  For example,
when vp_avq_index() rejects a device in viortc_probe(), the error path
calls del_vqs() -> vp_modern_avq_cleanup() with admin_vq.info still NULL.

The same crash occurs if del_vqs() runs again after vp_del_vq() clears
admin_vq.info (such as in viortc_restore()), or if a VF invokes
virtqueue_exec_admin_cmd() after PF teardown.

Checking admin_vq.info for NULL before dereferencing ->vq in both
functions would avoid the oops.

[ ... ]

> @@ -400,6 +424,12 @@ static int vp_find_vqs_msix(struct virtio_device *vd=
ev, unsigned int nvqs,
>  		err =3D vp_dev->avq_index(vdev, &avq->vq_index, &avq_num);
>  		if (err)
>  			goto error_find;
> +		if (avq_num) {
> +			err =3D vp_check_avq_index(vdev, nvqs, vqs_info,
> +						 avq->vq_index);
> +			if (err)
> +				goto error_find;
> +		}
>  	}
> =20
>  	per_vq_vectors =3D vector_policy !=3D VP_VQ_VECTOR_POLICY_SHARED;
> @@ -478,6 +508,12 @@ static int vp_find_vqs_intx(struct virtio_device *vd=
ev, unsigned int nvqs,
>  		err =3D vp_dev->avq_index(vdev, &avq->vq_index, &avq_num);
>  		if (err)
>  			goto out_del_vqs;
> +		if (avq_num) {
> +			err =3D vp_check_avq_index(vdev, nvqs, vqs_info,
> +						 avq->vq_index);
> +			if (err)
> +				goto out_del_vqs;
> +		}
>  	}
> =20
>  	err =3D request_irq(vp_dev->pci_dev->irq, vp_interrupt, IRQF_SHARED,

[Severity: Low]
Could the avq_index() and vp_check_avq_index() validation be moved up into
vp_find_vqs() instead of being duplicated in vp_find_vqs_msix() and
vp_find_vqs_intx()?

vp_find_vqs() tries all three MSI-X vector policies and then falls back to
vp_find_vqs_intx() on any error.  Because the admin queue range is
independent of the interrupt mode, an invalid range runs up to four
retries and logs up to four identical dev_err() messages per probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215065235.2180=
912-1-pulpannie@gmail.com?part=3D1
