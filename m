Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502794;
	b=l6xlKfX5zleSDwOCetTnYFrfTWU++9m7gLDZ2vnSjoR5SYwaM7w7oPUZUpSyAgqD1tIX
	 HEizUN3h5phlP52fTRR8j+tJ4lL7aaNMMfcw9qpfi77BVkFaZLEvPPHb5Jhm1VuXPnbFM
	 GYSGfCo9rg6xQsJAs3x4jklKLJ6DvBNC+KYCB3nZAKg31+qkoAR57gTfG0mHuXYaOVrjA
	 uEPCigIbD+MSQi4viyV1MrrL/K9++ksLXLJgIupn5qzkyLQLrA1ZfXOGRYtfhocmRyjT2
	 zLUeOThHx57uRv+o+/VhaWwky9d5BqmcAN1VilxFl9SMhuDhD50t/WAoGB1WI2q/RvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502794;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/HYrTV0WWq2LrcV+6KxhXnA0yLreVE7tJ3g4iY+Rsd4=;
	b=YGx7vFSPYEz93glQOUyOVLT7Hric8+fzQnX17T6A8Rsa1VIja1RS1rhcMb0q3y+xd3EA
	 tUccXDxMqtfD6uUrO977iRGCbXgsYRoHVkqZCAl0go2WwMTeEAMZTOyphKoxvF9me8vUs
	 0mbhYtLTIvTNZVOxDu8k3KzDyi3m3coe7zBunrAmSDEmlcDlNvnhfP6SPUUGvI8vNinGV
	 meBFZYdXq2dhIp4YxZIV8Qn+rTRWl52DR4SdHCWCM86ii18WrWp504h1pVAXUKN+1kMRI
	 m5uFodXX5gmPaLtGnE/Ns5dOK6XQ8+6Yp+KJ6kWvbomjEyfrwdKV/9/yKee9lxgv9og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+qcie+M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5471606A68E;
	Thu, 17 Dec 2026 10:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n+qcie+M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0B441F00936;
	Thu, 17 Dec 2026 10:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502793;
	bh=/HYrTV0WWq2LrcV+6KxhXnA0yLreVE7tJ3g4iY+Rsd4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n+qcie+MtQQuNKN79+dTsyPY8sCiCBx2+JAxNktB8GhWe3YkCVNp1gt+hGBjsZNC0
	 23Qa2kYDiyGkuHLJBbSppXDj/rmlIkJpoZl+4uDJB3+3YL3wgVQ9oHARnVr3kdnAjW
	 9VpEYr6lMjJj1w4QYO3/cn4rj9/TViuerTXrizTbe+GqYrYdtxXXe1VHfen6Xp+ATV
	 LwQWx7QCybfGrQYw8yrq0ZqZhoBkSiMizldLZyvcB8wdrTvrP8NpfRCnxDp/G+zq2s
	 /nrVGbw2pSwbk9BdK5TpjHRSG9yXi+sp7zypztuSzh/W/1pyme0x2budQ90zLaE10U
	 oDt7mamcZfjWQ==
Message-ID: <sashiko-outbox-274985@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/40] nitro_enclaves: Log a reached device limit at
 info level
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
In-Reply-To: <83846b60150d7e7b98242301eaadc017098185f8.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <83846b60150d7e7b98242301eaadc017098185f8.1797067767.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:19:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nitro_enclaves: ne_do_request() callers still log errors on
  device limits
--

commit c3c5aed4cd1e8e213696be038e2844e353c3b092
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Log a reached device limit at info level

This commit changes ne_do_request() to log -ENOSPC and
-NE_ERR_TOO_MANY_ENCLAVES command replies at info level instead of error
level.

> diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.c b/drivers/virt/nitr=
o_enclaves/ne_pci_dev.c
> index a43807fb87aec..1e3dd31885231 100644
> --- a/drivers/virt/nitro_enclaves/ne_pci_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_pci_dev.c
> @@ -261,8 +261,18 @@ int ne_do_request(struct pci_dev *pdev, enum ne_pci_=
dev_cmd_type cmd_type,
>  	if (cmd_reply->rc < 0) {
>  		rc =3D cmd_reply->rc;
> =20
> -		dev_err_ratelimited(&pdev->dev, "Error in cmd process logic, cmd type=
=3D%u [rc=3D%d]\n",
> -				    cmd_type, rc);
> +		if (rc =3D=3D -ENOSPC) {
> +			dev_info_ratelimited(&pdev->dev,
> +					     "No room for cmd type=3D%u [rc=3D%d]\n",
> +					     cmd_type, rc);
> +		} else if (rc =3D=3D -NE_ERR_TOO_MANY_ENCLAVES) {
> +			dev_info_ratelimited(&pdev->dev,
> +					     "Enclave quota reached for cmd type=3D%u [rc=3D%d]\n",
> +					     cmd_type, rc);
> +		} else {
> +			dev_err_ratelimited(&pdev->dev, "Error in cmd process logic, cmd type=
=3D%u [rc=3D%d]\n",
> +					    cmd_type, rc);
> +		}

[Severity: Low]
Do the callers of ne_do_request() in ne_misc_dev.c still log these limits
at error level?

ne_do_request() still returns the negative rc to ne_create_vm_ioctl() and
the other ioctl callers, which unconditionally call dev_err_ratelimited()
on any rc < 0.  As a result, hitting -ENOSPC or -NE_ERR_TOO_MANY_ENCLAVES
still emits an error-level message right after the new info message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D13
