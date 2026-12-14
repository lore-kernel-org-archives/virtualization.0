Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232366;
	b=wcec/0AX9Nl2nDHDKsF8g8/q9ev5lEJ/YAPIYShsM8g9rWTF2Z8MhsBTnMgsLrG/WA+5
	 WvjYXa7Tgua9WM8C8DV8RQZPRMN63hvkTgqMviomqqu702Vw3LSQnadPA9/Ei4n/50Ggk
	 rbIQbcO5IuDR4cPr4ueWbr+YRsQEWq99CU/tcdT+tJ4rLuJTqeCYUG0roirc65IckaFAQ
	 yiMz5rlmit+8/nfvsGV+nRpHMOCXiKeQ/BCIl2QZ1TFELnn9ieZl6nSPhKwJkVe8Z1ryl
	 ntIcaXFYXOHvKvQ1bC101tfk8EPTOJUuF3UhWUdkrEd4Y7i6MHWLsYjVaWovRsa1HTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232366;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vCkxVutYkom5KUOhmjMSSFlz5sMnux5vxF1oPUceRSA=;
	b=33Czxo0+/wIueDIEw7b3j0GyW9boDdvG1P3ALKho3iEbJAWFRYnLhuDRkDl6854ezThb
	 G22DrgWSmpzVIYyN2kBzvzvucp7xNsISfU3psGEKvA5w6M34lIA5NB7phspEoald5QYDi
	 +jD+DSRMLSC2abhet9KO3NTR7lJhNYscodw/chsvuqLBTfrUvDBA6fDQHBjD7TQhCmAua
	 Bx+++9pBWkxQ1p62QIawuT5CkyjxViWCrguigcOTaeTFGIgr/RF678WwvDqmlAgSzpCFr
	 jOK0K19pKAHrLgPdorthCww40ua5OCY52wfDIp4aRyH58Fh3bJoprdX3z6QvPxkGzDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TWkXIY/t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91725606A31D
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 07:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWkXIY/t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 067A41F00936;
	Mon, 14 Dec 2026 07:12:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797232366;
	bh=vCkxVutYkom5KUOhmjMSSFlz5sMnux5vxF1oPUceRSA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TWkXIY/tJt3xZ7ha/W0jQ/5I7nqCjV3a8OznOYTLKJBBzhlrc79qbjiaeGvadu/GT
	 uHLYXwyxCYIfPOxkX052kHu0FVcImjw+OfOapM6nWMLhc/O7MSKnkZFOk/VJeNRCLJ
	 RPfpZMTdRe6TKLJcipfiYr28gZS7uQbGshdC9euZAndG9yx3ylvNH0GlIcSNx3+7nT
	 9zMXFLcMDjQz3XieG0pOJomUiLWtToZePWoxBpqpd7+nO9Xl35pPdhXwt/gu4vP6TH
	 QE8vyh5I5ikc6XGU5Tj1rQpd7JEO9d6Mqro+m7JbymZHgKo06MO56oKFAlYsurZVyc
	 Je8pTR3y+mIAA==
Message-ID: <sashiko-outbox-267960@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] vhost-scsi: reject duplicate tpgt entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Jia" <physicalmtea@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261214070410.14505-1-physicalmtea@gmail.com>
References: <20261214070410.14505-1-physicalmtea@gmail.com>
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
Date: Mon, 14 Dec 2026 07:12:45 +0000

> Different configfs TPG names, such as tpgt_1 and tpgt_01, can resolve
> to the same target ID. When both match an endpoint,
> vhost_scsi_set_endpoint() overwrites the first TPG in vs_tpg[]. Cleanup
> then misses that TPG, leaking its configfs dependency and leaving its
> vhost_scsi pointer dangling after the device is released. A later LUN
> link or unlink can access the freed device.
>=20
> Creating tpgt_1 and tpgt_01, setting the endpoint, closing the vhost fd,
> and linking a LUN to tpgt_1 reports:
>=20
>   BUG: KASAN: slab-use-after-free in vhost_scsi_do_plug+0x44/0xf0
>     vhost_scsi_port_link
>     target_fabric_port_link
>     configfs_symlink
>=20
> The object was allocated by vhost_scsi_open() and freed by
> vhost_scsi_release().
>=20
> Reject an occupied slot before taking the new TPG's configfs dependency,
> and use the existing rollback path to undo earlier bindings.
>=20
> Fixes: 4f7f46d32c98 ("tcm_vhost: Use vq->private_data to indicate if the =
endpoint is setup")
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214070410.1450=
5-1-physicalmtea@gmail.com?part=3D1
