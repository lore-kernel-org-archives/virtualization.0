Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502792;
	b=GFgejE/q9dSud2F2cKhIjdkYCEHEIPlbhAinmY1KiIgatq1dbaiyWF7IUbduZH41XvHd
	 5aipmw4U1hkT4gFn8q2cjgZyAIp8iboVKsFo+9kT6lb8N0q26sRQC/ZhixHCCUsZd3lgC
	 F0J64m9CLj22Q/qiESrHMx/9ydxxxcmwnWl43T4WWCre5q781kDgH9rHiH5Wjpfues7Gy
	 Z6n1oWYwTgeFCp6IIKD0kYG4gpyrbd8+DlkWL7fOqXAJTHurwg/4H7y2AftyNAocOAu99
	 xpeJCLU3n5NlWkSB+f9PsGEk/bt9mESDOOEmA49mEnKCMWxik9ZuksNETTSsmOTYyGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502792;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RJQSiu2BsZd+CE/TPnivFm2MxRQoFWx2rep1opwFs08=;
	b=PbB8vTZhiY8+pXwGXJcpm69Xegu4aXwcNzgwfJEwxyNpcdPumazNdzEJvCGHg17xa8pF
	 zYlMa9UARPmrjreGrq3reIXoy6PFL3LBJPN8qEYwzbQCJWJ74tmzv/7vx06E88b2A8BvG
	 n585Dhw1vkM1cWLWqLoR1My/4AWLNt2/EW50pTrTIO38KlpOML5dCtbTJf3JARcfFKEbc
	 CQK4jpI/dz3MlH2dydagohZDOTnkk0VHc5puEGteOqGTVYqamQMdQzK+Kfr3RsVY3dUR0
	 ixj92gWKm1HZc0GpVq2DboU0zUHr0RKXGYjGVEETuFMlCZNL3y00gVCDJCOs8xvHLUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfUZ0wsa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84413606A334;
	Thu, 17 Dec 2026 10:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfUZ0wsa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B6AE1F01567;
	Thu, 17 Dec 2026 10:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502792;
	bh=RJQSiu2BsZd+CE/TPnivFm2MxRQoFWx2rep1opwFs08=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mfUZ0wsadRTw05HBLzrjLEjELoFE5fs4GDeFBioy+0pRfDWMvs3Lov5k21YJ0K2X1
	 7yE9iDjXtiC3MYwgJYf1sxwMGXX1PQp1N52qdbuJojZaDWE9eEYpa3yOPdVY3oOEei
	 QHxf8EJJ9nlP4eRO7NXeNPEk3RSbNeKA3XDcUAtWGZ5ixjrcvrPt9LVFc0MbJHBtKT
	 VwqJSXCzYXyO6SxEZ61kbaYJmQFUGjnnBhN+0/w19Rl5dLheKPQd5jwIj9RjeJpExG
	 he//+/NH2MY7UboYxVVtKimZBMTXutGkmLlBA4esCzUOlEfJrE1aIDbuzk0OyKBi8I
	 bOxzJEs09grzg==
Message-ID: <sashiko-outbox-274982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/40] nitro_enclaves: Add NE_CREATE_VM2 with a
 launch flag word
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <988d9332a9e21acffbfb3d19537233900e454fa1.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <988d9332a9e21acffbfb3d19537233900e454fa1.1797067767.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:19:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nitro_enclaves: duplicated locking and dispatch logic in
  ne_ioctl()
--

commit 5336b5505ca434ce23d399a4ef95317a52ff2591
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_CREATE_VM2 with a launch flag word

This commit adds the extensible NE_CREATE_VM2 ioctl accepting a launch
flags word alongside the returned slot_uid, rejecting any non-zero flags
with -NE_ERR_INVALID_FLAG_VALUE for now.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 3aa63c09434ed..9b0b31ab6214d 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -2750,7 +2760,44 @@ static long ne_ioctl(struct file *file, unsigned i=
nt cmd, unsigned long arg)
>  		if (ne_pci_dev) {
>  			rc =3D mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
>  			if (!rc) {
> -				rc =3D ne_create_vm_ioctl(ne_pci_dev, slot_uid);
> +				rc =3D ne_create_vm_ioctl(ne_pci_dev, 0, slot_uid);
> +				mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
> +			}
> +		}
> +
> +		up_read(&ne_devs.lock);
> +
> +		return rc;
> +	}
> +	}
> +
> +	/* Extensible Argument ioctls */
> +	switch (NE_EA_IOCTL(cmd)) {
> +	case NE_EA_IOCTL(NE_CREATE_VM2): {
> +		struct ne_create_vm_args args;
> +		struct ne_create_vm_args __user *uargs =3D (void __user *)arg;
> +		unsigned int usize =3D _IOC_SIZE(cmd);
> +		struct ne_pci_dev *ne_pci_dev;
> +		int rc;
> +
> +		if (usize < offsetofend(struct ne_create_vm_args, slot_uid))
> +			return -EINVAL;
> +
> +		rc =3D copy_struct_from_user(&args, sizeof(args), uargs, usize);
> +		if (rc)
> +			return rc;
> +
> +		rc =3D down_read_killable(&ne_devs.lock);
> +		if (rc)
> +			return rc;
> +
> +		rc =3D -ENODEV;
> +		ne_pci_dev =3D ne_devs.ne_pci_dev;
> +		if (ne_pci_dev) {
> +			rc =3D mutex_lock_killable(&ne_pci_dev->enclaves_list_mutex);
> +			if (!rc) {
> +				rc =3D ne_create_vm_ioctl(ne_pci_dev, args.flags,
> +							&uargs->slot_uid);
>  				mutex_unlock(&ne_pci_dev->enclaves_list_mutex);
>  			}
>  		}

[Severity: Low]
Can the locking and dispatch sequence for ne_devs.lock,
ne_pci_dev->enclaves_list_mutex, and ne_create_vm_ioctl() be shared
between NE_CREATE_VM and NE_CREATE_VM2 instead of duplicating it?  Moving
the device lookup and locking into a helper (or into ne_create_vm_ioctl()
itself) avoids keeping two copies in sync in ne_ioctl().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D10
