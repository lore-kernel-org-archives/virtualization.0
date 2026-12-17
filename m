Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502801;
	b=3s1eq0UM92eQYeG9KrvxBo6nWJoi5yx95+rXyDyvLpRBh/XXdX/PiQHfDhPHzooQyEyW
	 VuVBEIA0mfRlkwe+mIrFTjjrpStpVt8yULSAFJbGN26VLVIzBBjusEvG9acZBUZBQgHq5
	 e22afT89nEUmX8lGxX/6S6JVqyFPmz+Cm+hiaNFyZGktCKDY21b9imxrFh6tLSwM2ZYWP
	 19HX8+A6kVmpeuZusycRhgPMk6yMBWJunpx9kjbPjxiuSR8P3Uu0+0QTMYapkrilWzsaB
	 DKF/a/lvEWDsJ0qQ4nTCXNTD3gM85lEqQ9dwqX0aDLZsavUBce0drJJmkREOZN+isew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502801;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5jdGbpru1InLOYRkp/qz/8VAvfzrNkAMif2LWRVWUBM=;
	b=muJs28Mze8SdJhNnhHbpezxUiq4OMrJMpvkBnpFQnfQQ2mfCwYsWCnof0NHZNEPFIhdq
	 q/sJ6QxmCcfWjNt3+YocnN+sPzKbL9M6LXCVRXDrozwjEiapIlg0tgldup3rgt2E5rQw3
	 +JiAOZtlXVGlnx8SeCvG3d1i4cPilB2jma2hOqUPEJOHaHJwpl87VU0QBUp963MWRcdg6
	 qAw3lVM1VbT7LBAc3eGcGtnjCU9SZ5/m/8XfCyW9MF/xD7eOEXeZE++Y+t115gS1ZC3Hh
	 N9zMlRn2Vur5xExxTsiriY70+Vl/MzGLOPCanHksD+yppc2WzpTagESnDOff+7ziQFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AROuOkzq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE89606A68D;
	Thu, 17 Dec 2026 10:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AROuOkzq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F4F51F01567;
	Thu, 17 Dec 2026 10:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502801;
	bh=5jdGbpru1InLOYRkp/qz/8VAvfzrNkAMif2LWRVWUBM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AROuOkzqKCzLFGxMg3IxKRMQya7MGV1B5IMq583NbUHOJBBVbk5HmBf4qN95r+51I
	 R1mtb2Sx4JnbhlO/TdbDA6GmZazrq/lYBEezeUcLDSnzvrwb0JDm1A21CIg8raI6AQ
	 q/0+R/RQspAsIE7BexFbAkzo4mPuLUDuXfOXV0hZWGk3KKOVywzeFuCBrOfffhxli3
	 WCbF1Hgf8S9Wwa0M2myRtdqLBpE1isUOoEW51qWNSs1GQMV2pm3ZT5Fx6MRwM7w2zd
	 jp8fKs2CW20Z07IsrCyrLe9Y9ZwFr9oCMnzTOqTl4gSf21224KIfPykJalrbyC6Zds
	 VlvEkLoiMawQA==
Message-ID: <sashiko-outbox-274996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 24/40] nitro_enclaves: Add NE_ADD_DEVICE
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
In-Reply-To: <6bafda85f056c748d99b3421ae499c78114b2b08.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <6bafda85f056c748d99b3421ae499c78114b2b08.1797067767.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:19:59 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] nitro_enclaves: memdup_array_user() runs before flag checks
  in NE_ADD_DEVICE
- [Medium] nitro_enclaves: device regions leaked on pre-submit
  ne_do_request() error
- [Medium] nitro_enclaves: memory region leaked on pre-submit
  SLOT_ADD_MEM failure
- [Medium] nitro_enclaves: >1280B stack frame in ne_enclave_do_ioctl()
- [Low] nitro_enclaves: unaligned cast of u8 buffer in
  ne_add_device_ioctl()
--

commit 438899401c59209d08473cd96bed55cc5c75e804
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_ADD_DEVICE

This commit adds the NE_ADD_DEVICE ioctl so user space can attach virtio
devices backed by NE_ALLOC_MEMORY shared allocations to an enclave and
retrieve the resulting virtqueue wiring from the info page.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index d835fb9ef07bb..e4e74008da52c 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -2307,6 +2310,68 @@ static long ne_enclave_do_ioctl(struct file *file,=
 unsigned int cmd, unsigned lo
>  		return rc;
>  	}
> =20
> +	case NE_EA_IOCTL(NE_ADD_DEVICE): {
> +		struct ne_add_device_args __user *uargs =3D (void __user *)arg;
> +		unsigned int usize =3D _IOC_SIZE(cmd);
> +		struct ne_shm_region *shm_regions =3D NULL;
> +		struct ne_add_device_args args;
> +		int rc;

[Severity: Medium]
Can placing struct ne_add_device_args (680 bytes) on the stack here push
ne_enclave_do_ioctl() past the 1280-byte default CONFIG_FRAME_WARN on 32-bit
x86 builds?

ne_add_device_ioctl() is static with a single caller, so GCC inlines it into
ne_enclave_do_ioctl(), combining args (680 bytes) with buf (512 bytes) and
cmd_reply (72 bytes) into one frame over 1280 bytes before locals and
padding.  Since CONFIG_NITRO_ENCLAVES allows 32-bit x86 builds, this trigge=
rs
frame-size warnings and breaks CONFIG_WERROR=3Dy builds.

Heap-allocating args in this case (and copying one struct ne_vq_wiring at a
time instead of using a 512-byte stack buffer) would avoid the large frame.

[ ... ]

> +		if (args.num_shm_regions &&
> +		    args.num_shm_regions <=3D NE_MAX_BACKING_RANGES) {
> +			shm_regions =3D memdup_array_user(u64_to_user_ptr(args.shm_regions_pt=
r),
> +							args.num_shm_regions,
> +							sizeof(*shm_regions));
> +			if (IS_ERR(shm_regions))
> +				return PTR_ERR(shm_regions);
> +		}

[Severity: Medium]
Does running memdup_array_user() before validating args.flags break the
documented UAPI error codes?

When user space passes NE_DEVICE_NO_SHM_REGIONS with a non-zero
num_shm_regions (1..NE_MAX_BACKING_RANGES) and shm_regions_ptr =3D 0,
memdup_array_user() faults and returns -EFAULT before ne_add_device_ioctl()
can return the documented -EINVAL.

Gating the copy on the stateless flag checks (such as args.flags <
NE_ADD_DEVICE_MAX_FLAG_VAL and !(args.flags & NE_DEVICE_NO_SHM_REGIONS))
would keep the copy outside the enclave mutex while honoring the UAPI
contract.

[ ... ]

> @@ -4004,6 +4070,15 @@ static int ne_add_memory_region_ioctl(struct ne_en=
clave *ne_enclave,
>  		return -NE_ERR_MEM_REGION_ALREADY_USED;
>  	}
> =20
> +	list_for_each_entry(held, &ne_enclave->device_regions_list, list) {
> +		if (held->file =3D=3D fd_file(f)) {
> +			dev_err_ratelimited(ne_misc_dev.this_device,
> +					    "The allocation is a device's\n");
> +
> +			return -NE_ERR_MEM_REGION_ALREADY_USED;
> +		}
> +	}

[Severity: Medium]
Further down in ne_add_memory_region_ioctl() (introduced in commit
"nitro_enclaves: Add NE_ADD_MEMORY_REGION"), can linking ne_contig_region
onto contig_regions_list before the first SLOT_ADD_MEM request permanently
leak the allocation on a pre-submit error?

drivers/virt/nitro_enclaves/ne_misc_dev.c:ne_add_memory_region_ioctl() {
    ...
	ne_contig_region->file =3D get_file(fd_file(f));

	list_add(&ne_contig_region->list, &ne_enclave->contig_regions_list);

	for (i =3D 0; i < phys_contig_mem_regions.num; i++) {
    ...
		rc =3D ne_do_request(pdev, SLOT_ADD_MEM,
				   &slot_add_mem_req, sizeof(slot_add_mem_req),
				   &cmd_reply, sizeof(cmd_reply));
		if (rc < 0) {
    ...
			return rc;
		}
    ...
}

When ne_pci_dev->failed is already true, ne_do_request() returns -ENODEV on
the first iteration before calling ne_submit_request(), yet the early return
leaves the file reference on contig_regions_list and mem->donated set.
Because ne_pci_dev->failed also makes ne_enclave_free_slot() fail in
ne_enclave_release() and ne_pci_dev_detach_enclaves(), ne_enclave_free()
never runs and the CMA runs and RLIMIT_MEMLOCK charge leak until reboot.

[ ... ]

> @@ -4268,6 +4353,394 @@ static int ne_set_info_page_ioctl(struct ne_encla=
ve *ne_enclave,

[ ... ]

> +	rc =3D ne_do_request(pdev, SLOT_ADD_DEVICE, req, sizeof(*req),
> +			   &cmd_reply, sizeof(cmd_reply));
> +	if (rc < 0) {
> +		dev_err_ratelimited(ne_misc_dev.this_device,
> +				    "Error in slot add device [rc=3D%d]\n", rc);
> +
> +		/*
> +		 * A negative return does not say whether the device took the
> +		 * runs. The command may have been turned down, or it may never
> +		 * have been answered and still be in flight, and one request
> +		 * carries the runs of every region, so a device that turned it
> +		 * down may have taken some of them first. The enclave holds
> +		 * them either way and ne_enclave_free() gives them back after
> +		 * SLOT_FREE, as the two SLOT_ADD_MEM sites do.
> +		 */
> +		list_splice_init(&regions, &ne_enclave->device_regions_list);
> +
> +		goto free;
> +	}

[Severity: Medium]
Can splicing regions onto device_regions_list on every ne_do_request() error
permanently leak those allocations when the request was never submitted?

When ne_pci_dev->failed is already true, ne_do_request() returns -ENODEV
before calling ne_submit_request().  Because ne_pci_dev->failed also causes
ne_enclave_free_slot() to fail in ne_enclave_release() and
ne_pci_dev_detach_enclaves(), ne_enclave_free() never runs, so anything mov=
ed
to device_regions_list leaks its file reference, CMA runs, and RLIMIT_MEMLO=
CK
charge until reboot.

Leaving regions on the local list on pre-submit errors (such as -ENODEV when
failed or -EINTR from mutex_lock_killable()) would let the free label relea=
se
them.

[ ... ]

> +	wiring =3D (const struct ne_vq_wiring *)buf;
> +
> +	for (i =3D 0; i < args->num_vqs; i++) {
> +		args->vq_info[i].msix_vector =3D wiring[i].msix_vector;
> +		args->vq_info[i].notify_index =3D wiring[i].notify_index;
> +		args->vq_info[i].msix_entry =3D wiring[i].msix_entry;
> +		args->vq_info[i].doorbell_offset =3D wiring[i].doorbell_offset;
> +	}

[Severity: Low]
Can casting u8 buf[] to const struct ne_vq_wiring * trigger alignment
undefined behavior?

buf is declared as a u8 array with 1-byte alignment, while struct
ne_vq_wiring requires 2-byte alignment for its u16 fields, which can produce
a UBSAN misalignment splat under CONFIG_UBSAN_ALIGNMENT if the compiler
places buf at an odd stack address.

Declaring wiring directly as struct ne_vq_wiring wiring[NE_MAX_VQS] (or
copying one struct ne_vq_wiring per iteration) guarantees 2-byte alignment
and removes the cast.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D24
