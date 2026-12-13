Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161300;
	b=Ef1y74oalDJVfHSxzhSkzmGp4d8FKSDzfHgGni5vMXe3TeWJiJgRsJStgKGnziGI5lRa
	 Ds2HMFBKotfCBqHpdkHs4Ub+rzsONo1kXEZuBLG/ifzzvBD+DTtokTyaOjpJxvA2dJCCW
	 kBG8RZhsZNae74vFiJ1xdbCaE1aRpJXeIiBi+mo9fjobPJcBfgu2KuuNwj8w/gqYC6QcD
	 7npH+/3Fk9r6EbruhO4AHEJXuiRorAqIdMAXNTrf2LoA3QxZUtmrEo7+uYD7QqBUi+Le7
	 zd1mpmZf2lw16YmFrpKE7gTe/rccbuwRjsRPmmdziXdDLSEalI6SVRrmpTmHJpysYoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161300;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hfkheh2knL6hITg0zL48o5DSdOY/mZGJOZHOdskGdpg=;
	b=2+YZMNOMwnkZ6bJaZzoml3B3EjtK23Kk0ZpRVPqDyyCBn603UtkOfsKZzsFx2kJtCRk6
	 3EiRO3dd4XxpJMWA8FnCba35d+8GlXwQZ/F4U1fc2lZodPnwdFUNdTBFwWu9oOiGj7wbk
	 qW9DZLYk2ZJLLZHiQf5e1DA83IanMPixe7wQRWAjohsnKJWfBUaPnn3d392JSchZDTzxK
	 3gi7PuiMfKYa54VESZ8deREp8KhpPAcpuhIKD5QsPj46uyWwCuJLHwVPSD6mW2ufSVQQl
	 axjK+2ROwS4eTJLi8L1uXsjvisCSBT5nWDNKG5QHGfENM0ctMy0xvMoU4qb4BRkX0EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joStTsSc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D696A606A329;
	Sun, 13 Dec 2026 11:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joStTsSc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68A811F00936;
	Sun, 13 Dec 2026 11:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161300;
	bh=hfkheh2knL6hITg0zL48o5DSdOY/mZGJOZHOdskGdpg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=joStTsScw1RnYb2Jqy8z0KmhsU5RYygn2DGCF0JqKYf3bIXgonaQ7bGdQtgV56h86
	 wZyVPKgK+w6cqVJDtBHWJkPoXN/UfctXdmyhdz4oHeztiLvv26nuWWUPV/HAymdPSJ
	 5aH0nAK0evl2dLcf3K0xEKXNUsiSRgIG+MmGKg4kI1Ys0RA7ZLdk/xz8feNc1WgPKo
	 EeSLQQCwsK0c6C1x7BS5+atokFfpbIer79azuTDWoQ0HMZfyspytVyeb5mzijoOP0b
	 VPHFkVOAIPZ+QAUY7SwIZrd2JBYtcTQ5fquB4irfFIwh77XO3f0cOYmq70TWF7Zn76
	 XyNg0VxMOnO7A==
Message-ID: <sashiko-outbox-266691@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 23/23] nitro_enclaves: Time the wait for the device
 to turn off by the clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Stefano Garzarella" <sgarzare@redhat.com>, "Stefan
 Hajnoczi" <stefanha@redhat.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <048b048e427f7c3885abe34ba0503ea6af7587a5.1797067714.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
 <048b048e427f7c3885abe34ba0503ea6af7587a5.1797067714.git.graf@amazon.com>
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
Date: Sun, 13 Dec 2026 11:28:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nitro_enclaves: ne_devs.lock held across 10-minute
  ne_pci_dev_disable()
--

commit 169bad56dd7a25d6a75819af9a308a73e9250536
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Time the wait for the device to turn off by the clock

This commit extends ne_pci_dev_disable() to wait up to
NE_FREE_TIMEOUT_MSECS (10 minutes) using readx_poll_timeout() instead of
counting 10 ms msleep_interruptible() steps up to
NE_DEFAULT_TIMEOUT_MSECS.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index 6cb0b11e217ba..2ccc1bb1bf40e 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c

[ ... ]

> @@ -560,17 +560,12 @@ static void ne_pci_dev_disable(struct pci_dev *pdev)
>  	 * state is not immediately set to disabled and going through a
>  	 * transitory state of disabling.
>  	 */
> -	while (sleep_time_count < NE_DEFAULT_TIMEOUT_MSECS) {
> -		dev_disable_reply =3D ioread8(ne_pci_dev->iomem_base + NE_ENABLE);
> -		if (dev_disable_reply =3D=3D NE_ENABLE_OFF)
> -			return;
> -
> -		msleep_interruptible(sleep_time);
> -		sleep_time_count +=3D sleep_time;
> -	}
> -
> -	dev_disable_reply =3D ioread8(ne_pci_dev->iomem_base + NE_ENABLE);
> -	if (dev_disable_reply !=3D NE_ENABLE_OFF)
> +	rc =3D readx_poll_timeout(ioread8, ne_pci_dev->iomem_base + NE_ENABLE,
> +				dev_disable_reply,
> +				dev_disable_reply =3D=3D NE_ENABLE_OFF,
> +				10 * USEC_PER_MSEC,
> +				NE_FREE_TIMEOUT_MSECS * USEC_PER_MSEC);
> +	if (rc < 0)
>  		dev_err(&pdev->dev, "Error in pci dev disable cmd\n");
>  }

[Severity: Medium]
Can ne_pci_remove() and ne_pci_shutdown() release ne_devs.lock before
calling ne_pci_dev_disable()?

Both callers hold ne_devs.lock for writing across ne_pci_dev_disable(),
which now waits uninterruptibly for up to 10 minutes.  Enclave processes
woken by ne_pci_dev_detach_enclaves() that close their detached fd stall
unkillably in ne_enclave_release() -> ne_down_read_idle(&ne_devs.lock).

A concurrent ne_pci_probe() on a second device also blocks in
down_write(&ne_devs.lock) past the 120-second hung-task threshold, which
can trigger hung-task warnings or a panic.

Nothing after ne_devs.ne_pci_dev =3D NULL touches ne_devs or ne_misc_dev,
so calling up_write(&ne_devs.lock) before ne_pci_dev_disable(), as
ne_pci_probe() already does on its error path, avoids holding the lock
across the wait.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062400.gi=
t.graf@amazon.com?part=3D23
