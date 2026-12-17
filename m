Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502780;
	b=Do05DQNDIinNdAmkVw8Zn5+t5HNBsQLabEpCNsvB7hVD1VfU22zdnRqwMC6TaG2O6yFt
	 ZVJtJeaXNTgG8u5RpZiO5vk3vv211WYYjAqMvUvyUMjI3rHG328+YCe7s7DTfTjMcSHRZ
	 UlW4JwNWO0e5wNsLaTt6N4SdS93KK2uKiKPWWsqBLWe33KC2A88heLVzENVCkJ276hjco
	 aCLNESTXyimwTvpgyj418bUoSwxPFZ+pc6/8+COrRSuM2BZf3l34eqOn2xgLLboGuG4tN
	 NTrCIM01mDo3kJT3x4opASHKshsrpHx3LmCKLhHfR38RGs8IZD41U5cRcxpSt5ORisA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9CnNvE/VdDQL5KH016k0LSHUsOsqA97uF9BEBvRqkfI=;
	b=shFWext0F4KYsbPPvHx7grVVCLxf0G/XKWxV19i3EbEMvIdV8UhyFjysuXOlatpi9007
	 10jZU5goxmJJo9vh9eu/cNEm1Pl0Uuk7vNSgCGr2zSbaM4B6EwJUbouAjWYrJq1iZKNSe
	 eJY2sGseIpHXkTLhamRzXt5UsQYCr8VJXV0y9tat5z5lO4F6p6XwjMJmcgOlYAY5Yl6JH
	 gfXPO+NOkVF7Jvrl1ENGy68n/gIaDXhuR8eJKIW7hrH8HC4X/41UdpN3zU5bnPEQE8GBW
	 rH+D+nd08wndaFErjmU2BPohOdKQalU1/ds9GKu3wwcX1XrYYDo4xR6KaEbN8JE2etQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h27xnJYG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A2E606A32F;
	Thu, 17 Dec 2026 10:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h27xnJYG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 74DA01F01564;
	Thu, 17 Dec 2026 10:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502780;
	bh=9CnNvE/VdDQL5KH016k0LSHUsOsqA97uF9BEBvRqkfI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h27xnJYGj2xMFx1gBDPzBb2iHOSC/JLgtgqLZGzT9xkw3APd6gvaVowjCVM2BqtiN
	 I4DGR1NUqBR5ftXFurNvxYCPf6o5EF0YMxh+fcdBtELODXP4iod2jJ3IvNQMtCAf7c
	 MogE7fudtZXLmS6bDRTC8TjiILphfR0L20GJQ3YmWPGQf9WAYRUKrmDEk89ifwIVvu
	 rGymGZ80ou2PfhFF7nTo6K0KvNgB3s6DDxzz1U793j24q0sQ5h0K5VRMPLeK85VPuQ
	 G85bZDzcZyFiujnZ9bPPG4n1Mis/CLvma5TDdUFOnZrnJjPG8g4U8YyeTzxYF4/A3J
	 yd14xn4BX1yIg==
Message-ID: <sashiko-outbox-274974@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/40] nitro_enclaves: Add NE_ADD_ANY_VCPU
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
In-Reply-To: <60eff6bd78ab07ef423375e6f4f86e5cf4ceeb12.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <60eff6bd78ab07ef423375e6f4f86e5cf4ceeb12.1797067767.git.graf@amazon.com>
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
Date: Thu, 17 Dec 2026 10:19:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] nitro_enclaves: missing core rollback on NE_ADD_ANY_VCPU
  failure
--

commit 32a66dce1e878f33792123392ff0d5b40fa932d0
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Add NE_ADD_ANY_VCPU

This commit adds the NE_ADD_ANY_VCPU extensible-argument ioctl to allocate
a vCPU for an enclave from a specific NUMA node (or any node via
NE_NUMA_ANY) and return the chosen vCPU id to userspace.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 18521e68493bb..8c3e8d0354e51 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -1711,6 +1734,73 @@ static long ne_enclave_do_ioctl(struct file *file,=
 unsigned int cmd, unsigned lo

[ ... ]

> +	/* Extensible Argument ioctls */
> +	switch (NE_EA_IOCTL(cmd)) {
> +	case NE_EA_IOCTL(NE_ADD_ANY_VCPU): {

[ ... ]

> +		rc =3D ne_get_cpu_from_cpu_pool(ne_enclave, &vcpu_id, args.numa_node);
> +		if (rc < 0) {
> +			dev_err_ratelimited(ne_misc_dev.this_device,
> +					    "Error in get CPU from pool [rc=3D%d node=3D%d]\n",
> +					    rc, args.numa_node);
> +
> +			mutex_unlock(&ne_enclave->enclave_info_mutex);
> +
> +			return rc;
> +		}
> +
> +		rc =3D ne_add_vcpu_ioctl(ne_enclave, vcpu_id);
> +		if (rc < 0) {
> +			mutex_unlock(&ne_enclave->enclave_info_mutex);
> +
> +			return rc;
> +		}

[Severity: Medium]
Does this leave a newly reserved core stuck in
ne_enclave->threads_per_core[] if ne_add_vcpu_ioctl() fails?

When no undonated sibling remains on the requested node,
ne_get_cpu_from_cpu_pool() -> ne_set_enclave_threads_per_core() moves a
core out of ne_cpu_pool.avail_threads_per_core[] into
ne_enclave->threads_per_core[].

If ne_add_vcpu_ioctl() then fails (for example, on a SLOT_ADD_VCPU error),
the core is never returned to ne_cpu_pool and vcpu_id is not set in
ne_enclave->vcpu_ids.  The core stays unavailable to other enclaves until
fd close, and ne_start_enclave_ioctl() fails with -NE_ERR_FULL_CORES_NOT_US=
ED.

Rolling back a freshly claimed core on ne_add_vcpu_ioctl() failure would
keep the enclave and pool state consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D2
