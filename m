Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749487;
	b=xxs8sd4Q3JxejY/TefxfOzGVWt3czgYdszgA1qQmAuLCuBPdK0HPo+iHTWJ9rpBWWrzT
	 Mfr8rMfF4l0uhPfERhxBo0lhhOFRAE2yh9NOBs/gRrUTTs7L9aWqpZ0xMABkZnhIjrQrv
	 8dAohcTSgXObswVVfg5BDismm1JnNVB2U5qA7ZC3uEP+kFpl0bS5vrDUVdBRrngKhZLI5
	 GiYCGkL/CKNYoqHWClJqp87W4A3PEFMUCkcD1ZiTTcAkSdAAcB3MhIX/GzYrMGh+uwJD8
	 Y20t/LA4DJij3WMmYivHjyWyqkUyDHncemc8+n+Lu6xNmgdPhRZQMoZlkRJGddxxK1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749487;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JjlGkn+0gjwC++SMOtbSweGNLbIEtanpyXkNYczvfSg=;
	b=f86SdvUI3HF9kUXQGnkY/IXFjUh4wywpyN37iE6Epo0CrVtj79I0DKIuG/spat4/aajf
	 AQ7kPdHeRcvzzHiQZAr5UDlFjubUDXcmXOgxRchjbsdnIxzkxsUaSxh6BJrzfHz5Ope1n
	 i3UlIwtm4QC2WN49hWa22zriMPZeliUaL0BonfIII1NCbPNQl6g0pf3TNilr5L7GkiUWW
	 IaSc/8GQougnYHW8PMHdOw/yqX/B105v3Mc4ssL0KlBrNdt8vUwzuqnSWhmNAPyoqwgcR
	 56YbtVaz8bxTuqdGpJ+O3ybAAvL7zNnjfTd23DdB/phTUpNOu++Da8+kU8FzYzjF2qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAbE10mQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C28606A31F
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 20:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAbE10mQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F0D71F000C4;
	Thu, 31 Dec 2026 20:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798749486;
	bh=JjlGkn+0gjwC++SMOtbSweGNLbIEtanpyXkNYczvfSg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KAbE10mQhTl9N/f38LSX/PK1IsRijnU/dy07EzQpOTgs4/iugdS3D9H3xOdK+l+Y9
	 0R3uDZ9d432sN5XQCnFvEFFZVxsqxYlRyNGP5St3di5Iv91la729yy8vc0tshoqXkS
	 ebq9yh1lrSQj4dW6v4i+ZEphJrvQzsqHZX3ES8e7E6UkX6XM1THkMlsAq2sJ7kC9HD
	 3t7NRrrFp69Y9KtvPcFOPyQisRnCyabF9tqnRZqGB3WbrD5lrQJfrZ48xbPQxVutdc
	 AvrQa8j9RXPmJOfFFB2X/dzCfee2+LkKLvReRLm7De7hDxvWQmeV6cm/oIam9oFClJ
	 mgcVGgtP6XhyQ==
Message-ID: <sashiko-outbox-294244@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vdpa: solidrun: free virtqueues before unregister
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261231203021.3227293-1-0xbeac@gmail.com>
References: <20261231203021.3227293-1-0xbeac@gmail.com>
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
Date: Thu, 31 Dec 2026 20:38:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] vdpa: solidrun: UAF from freeing vqs before
  vdpa_unregister_device()
--

commit ec9d86b3ebca37bfed231ecc479d28c951daa045
Author: Yuansheng Yang <0xbeac@gmail.com>

vdpa: solidrun: free virtqueues before unregister

This commit moves snet_free_vqs() ahead of vdpa_unregister_device() in
snet_vdpa_remove_vf() to avoid dereferencing struct snet after the vDPA
device release frees it.

> diff --git a/drivers/vdpa/solidrun/snet_main.c b/drivers/vdpa/solidrun/sn=
et_main.c
> index 3e2cea1e45f3e..afe1ab738590a 100644
> --- a/drivers/vdpa/solidrun/snet_main.c
> +++ b/drivers/vdpa/solidrun/snet_main.c
> @@ -1104,8 +1104,8 @@ static void snet_vdpa_remove_vf(struct pci_dev *pde=
v)
>  	struct snet *snet =3D pci_get_drvdata(pdev);
>  	struct psnet *psnet =3D snet->psnet;
> =20
> -	vdpa_unregister_device(&snet->vdpa);
>  	snet_free_vqs(snet);
> +	vdpa_unregister_device(&snet->vdpa);

[Severity: High]
Does freeing snet->vqs before vdpa_unregister_device() cause a
use-after-free while the vDPA device is still bound and active?

snet_free_vqs() frees snet->vqs[i] and snet->vqs without clearing
snet->vqs to NULL.  When vdpa_unregister_device() detaches the driver,
snet_reset_dev() writes to freed snet->vqs[i] and calls snet_free_irqs(),
which reads freed snet->vqs[i]->irq for devm_free_irq().

VQ interrupts also stay active until snet_free_irqs() runs, so an IRQ
arriving after snet_free_vqs() invokes snet_vq_irq_hndlr() and calls
vq->cb.callback() through freed memory.  With vhost_vdpa, driver removal
waits until userspace closes the fd, keeping this window open.

Implementing vdpa_config_ops.free to call snet_free_vqs() (with
snet->vqs =3D NULL) would let vdpa_release_dev() free the virtqueues after
driver unbind and right before kfree(vdev).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231203021.3227=
293-1-0xbeac@gmail.com?part=3D1
