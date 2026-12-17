Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502816;
	b=U9tDbGKATn050JOkwXgxf2Botrmd5XyDp9BEhMDTi4YP2q5Gg++GEaabTYJMOCuTz5wi
	 uk5YM2hfI5wz/Ntw4OZPvPp8B2id3Oj3UHWNNpUU3yAvb4OorusEwEKz+x8o4gE0Qt2bB
	 JXDtGqdeP25eDmBbRrdINWsPqmoDrAN8HRti2FF+qr3DchzDAF/VQ8uqi18gxADWTacM9
	 Ic0vGMDZAkzlZy+zLoGKau3weZ2N4loaLqGZmhfsbrhdrwI7hWypp+mGiBKTfv3Do5TI8
	 og5Te+MrUUF8qZEQwpleY3U6L2T8Qw+8KkdKjbiCQcTitnK8uz3Ts9wbmDz6BX7mPkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kvdzrYg0e7AjpGxoM7dRVAiHRghsNQQz8cHRGL/izjI=;
	b=zbfuXHHy1TTuwojbmAR1JnfwO6CFDsF85xgtPEkA5uVLYb1AM63F02pbKIf4N3HKTrlO
	 Yve2crMN+pPX1rwfPJdg2c7rr9EEj3HuEtyiqtDgEoFm7kNjIQDe0kov4m1qdrcDs57Pp
	 KteH9eNR5XWLaz8phvUBL+MXNl+XbIPToNytVUGughEq4hPVwG/LxeSI1BjOINSI1PfkG
	 1lREYJEIPcFXo/yOZO+LzMgWigCXVGZg28BXs3jonE/noYllWs6qHYb6AUSl59ruorZlB
	 XI2zgFol1bjp//j4aSAwo/kKWQ4a7jU92/skk7gB2lFKIFZK3MZENGbjKDpyLFMDrzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5cnk8rS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26E1606A33A;
	Thu, 17 Dec 2026 10:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5cnk8rS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4C231F01566;
	Thu, 17 Dec 2026 10:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502816;
	bh=kvdzrYg0e7AjpGxoM7dRVAiHRghsNQQz8cHRGL/izjI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c5cnk8rSMJ8qSYSwx9mYrwDPzuNocTyIQysAHQJdzzosY1zNPK3hezJfMSljCOpZs
	 BXfm0sIHQRfe6qWeoFb2DmMZnTB9hRG9OzoKXLlRV90iXLGl/e5nUYki5SPu5MxuQL
	 ClUq2TZKkt/Qlyefe1kZG5kV4zBN98BLMreXGPnWw7Sm/uOQOauB5sBhQNzcfYPTaJ
	 tktT6AvzIfH+DIO638Vn5ocpaz5rQrr4PD9crTMGguVXE2cw+M5jzKGKaQUW75amku
	 pB8DuwZAKQVYGSgG9sre8AJKnUJhmdfCVAVeiyUOJYuaKd0OYXv4sU/+WX1f1boexY
	 dajgyUWqID08A==
Message-ID: <sashiko-outbox-275008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 36/40] nitro_enclaves: Add
 NE_ENCLAVE_PCIE_HOTPLUG_MODE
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
In-Reply-To: <6e70535dd2702efca6d12f9c36bb206b5922eb21.1797067768.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <6e70535dd2702efca6d12f9c36bb206b5922eb21.1797067768.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:20:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nitro_enclaves: running NE_ADD_DEVICE holds
  enclave_info_mutex across RPC
--

commit 1f584993e8c8b9cb222aa3bb86bdca555d97c503
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_ENCLAVE_PCIE_HOTPLUG_MODE

This patch adds the NE_ENCLAVE_PCIE_HOTPLUG_MODE launch flag and allows
the NE_ADD_DEVICE ioctl to be invoked while an enclave is running when
its slot was allocated with that flag.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index efd8cfa375f7a..c54a3aa1fd3be 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
> @@ -3106,7 +3106,14 @@ static long ne_enclave_do_ioctl(struct file *file,=
 unsigned int cmd, unsigned lo
>  			return rc;
>  		}
> =20
> -		if (ne_enclave->state !=3D NE_STATE_INIT) {
> +		/*
> +		 * A slot allocated to take a device once its enclave runs
> +		 * takes one in the running state as well. An enclave that has
> +		 * stopped takes nothing either way.
> +		 */
> +		if (ne_enclave->state !=3D NE_STATE_INIT &&
> +		    !(ne_enclave->state =3D=3D NE_STATE_RUNNING &&
> +		      (ne_enclave->launch_flags & NE_ENCLAVE_PCIE_HOTPLUG_MODE))) {
>  			dev_err_ratelimited(ne_misc_dev.this_device,
>  					    "Enclave is not in init state\n");
> =20

[Severity: Medium]
Can holding ne_enclave->enclave_info_mutex across ne_add_device_ioctl()
in NE_STATE_RUNNING stall ne_event_work_handler() and other enclaves?

Previously, ioctls calling ne_do_request() under enclave_info_mutex only
ran in NE_STATE_INIT, which ne_event_work_handler() skips.  On -EAGAIN
for SLOT_ADD_DEVICE, ne_do_request() drops pci_dev_mutex and retries for
up to 40s (NE_CMD_RETRY_TOTAL_MSECS) while enclave_info_mutex stays held.

If an out-of-band event arrives during that backoff,
ne_event_work_handler() blocks on enclave_info_mutex while holding the
global ne_pci_dev->enclaves_list_mutex, stalling event delivery for
other running enclaves and blocking enclaves_list_mutex waiters.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D36
