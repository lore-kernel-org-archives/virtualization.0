Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823044;
	b=4/7A23SXLlzWWvRlKet96J+/vMTnajO+iFt0Cu5csAmf3b+6BNmymktM6va2+e7gHfI6
	 dfHSpbOMZZtDqLNvMSVFLNhr5zrF67Hu8OrigDA+/araqdRBdrs3bYAYhX2myblLkaMxK
	 jgtNi1sz1F/mgnn8enOtRX6+oNB8qD5/i5i4Xn24/WofN4tl8yIYmv42tniuUPgp2q9ee
	 57eeCqLULZqpdnU3UfR4qex39gENSiyh5NI2Ifs5mIwIDgJzDerbBRzz1YCqcHAaPv79u
	 VZhK6zXmLLvvng4df8gz13PYzfitYYu/vr16iOWb1U7wqumBqPnAuqcTQQn5K16Kz6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823044;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TyDMd9LRxOVVkKvXzadwIe7nDfguxX0wGMTYoE/25AQ=;
	b=eMl1Wxu8KCH4QZ1UFGllD4oJuATgx/A+F9s/Nrb9JmqQwA4X09pPBAq3lSipX1nHAl+Z
	 R7iwgYyJkVVylGJOIzqkK8VupHuGhAkX2zWM1LWGyFjZTW6C8sVqbyOkRu1aq9ss9Cx2n
	 1Zh6iK1PqPUGRdYa7J01kdmR5yW17St4/DlwVEa0eqlWlbEDlVnlOHBA9NUUCF+PlmJYQ
	 JdoT2W5NXwYDwky9PE9wZREe4vShzK7gSkYfjkQMg1B3WF0EUVFuzTK7NrKA54aKzCCNQ
	 jyu/iWHHM5XkVkxe1JOKyAefGT/Cxt5gh7RtgTiNtZjv2ZJSletjBSOfJbiUh7Ke3rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="d9w/6t1J";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECCF606A31A
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 03:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9w/6t1J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C0F11F000D9;
	Mon, 21 Dec 2026 03:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797823044;
	bh=TyDMd9LRxOVVkKvXzadwIe7nDfguxX0wGMTYoE/25AQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d9w/6t1JbgN8IQ3+2W83ZYm8C4Rf7+3lRAX69MRPfdmNLo0F2+PHXK3o3DZ3jmRti
	 Mq+aSMkKus/oJXQEhbd/Nk4aVKp/M4JbKF0szpZYI5s7lYK0TkyJ9DNY8vS976DmZt
	 bKJirV5p+VJvEUXmTQjJe8KprsgG6rqVHYasLqdWRJiZ3o8+ycpU0wwl8pzOt07vGs
	 fS3p4GPBedeH6jDEx43XobXICpq9CWwovZE0vUWdQj0biLUAnGQfXqZwraDQoiICQS
	 0PHdrusA7+xPzYQDnNnzeW9VuRmoF6kSBT4vHrnNr3RvSHWp+E5K/Ir8bOj0sKhk6O
	 p/c5LOv0f8W/Q==
Message-ID: <sashiko-outbox-280890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] virtio-pci: Return -EINVAL for a reserved admin command
 status
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Widner" <jameswidner2@gmail.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261221030805.2622669-1-jameswidner2@gmail.com>
References: <20261221030805.2622669-1-jameswidner2@gmail.com>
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
Date: Mon, 21 Dec 2026 03:17:23 +0000

> vp_modern_admin_cmd_exec() returns -status for an admin command that
> completes with a status other than VIRTIO_ADMIN_STATUS_OK. The status
> is a 16-bit value chosen by the device, here the PF that owns the admin
> virtqueue, and above MAX_ERRNO -status is not an error code.
>=20
> The virtio VFIO migration driver passes it to ERR_PTR(). With status
> 0x8000 for VIRTIO_ADMIN_CMD_RESOURCE_OBJ_CREATE, IS_ERR() is false and
> virtiovf_pci_step_device_state_locked() uses ERR_PTR(-0x8000) as a
> pointer in the VFIO_DEVICE_FEATURE ioctl that moves the VF from STOP to
> RESUMING:
>=20
>   BUG: unable to handle page fault for address: ffffffffffff8000
>=20
> Only reserved values above 4095 fault. By reading, a reserved value
> from 1 to 4095 comes back as an error code with the wrong meaning.
> [ ... ]
> and take responsibility for it.
>=20
> Fixes: 92792ac752aa ("virtio-pci: Introduce admin command sending functio=
n")
> Cc: stable@vger.kernel.org # 6.8+
> Signed-off-by: James Widner <jameswidner2@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221030805.2622=
669-1-jameswidner2@gmail.com?part=3D1
