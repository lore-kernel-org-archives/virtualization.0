Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161295;
	b=LK0NObxflVTrBi/jnW8R/gOaeYn+RDKE6LQ5X3v6Was8XBUOJT+RAhOoIn1G03yN9+Bs
	 J2GBj3CSij1vV46LAUHYLiQwquDqXiczkKyQFd8siMWhMHxz15gy5K6Ah6GlbhSGDOnW0
	 JgfU4kC/K/zP5W9LluJoAxNycp69ErHSJ5Vw0NEibXHtu0V23KGJDsg9NLYNW/9mmm2oR
	 ApuzaCi/k7KgwzLRRm4mf++nKVweRlvloAvYo/RR5ChGYJ5BaZHqi8F0X4P/6OADwCdCY
	 APQpWTdiw+u7DvRR5BADVmf4uQrEL83pLYnvCzJWzWNhai5dXtfjsZyhfsROiAguegw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161295;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jCIf3JIDK+7j0LQLmTx+Np/1H2a1UVlxu7B8QWbDTww=;
	b=C4QgqZO03GL8x2bjOiXkLbWlB3M8Ck9P/F0L16EP3Lyle3MHOMfmQSEIM5ij3FA1hPAZ
	 AQKvUBSuWHkn3c2AuHePfgUyECxmX7V1eU0BD5n5ul6Up7vGbOFy/1/iq3sXUFLOkIyDV
	 g2nQ3M/8J6s6v+f5GbHFOm/GM6M9gs9kT8PFBAwvq7aCkzaNzzrISO7SAZBUMR/4SI3D+
	 7dmKpJp8ib0VxC04VYXS7q1cvW0kaPYyXKbKlBkj5dalwKENdHC67ljEZgv8ONlaGmfNy
	 +XwbtLyHIRoTc3NVgzs65Qxd9Uh77OQkwf3RKtFk0RBJIM3zaBmZorIwia+pqQxNZzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/SM6h4z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE16606A32D;
	Sun, 13 Dec 2026 11:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/SM6h4z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA6F01F01565;
	Sun, 13 Dec 2026 11:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161295;
	bh=jCIf3JIDK+7j0LQLmTx+Np/1H2a1UVlxu7B8QWbDTww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S/SM6h4zoBIvIkEUFwnN/pup5Rc33qufS+X9T5rxi7ZY3cA2m2Ccqax/N1fFPXN2c
	 ldaribsfls1DC+3fHP/hfY+HjXrf04IsJbvQchtxRGXPJyfTuVUH+RhCPfG/wXLFdc
	 pvxiQT8hzLZ5/NawzT6uYFAbouQ/I8ZOoB+9iwUy6Wrc9HGJEj9HARhRs5Q/meXcw7
	 ZhEPOyrkglzhYH6z+g80QFZuaJfLyvG++g/ENzyS/xYYDqg0VUNcbmtvqB5mz+NYv4
	 NBHI63oRSXF2Io00Mtu/iXkyGumX09x8upAM/QndORaV+bKPUrfdFQjWlZYv6yovbh
	 CZ5wUnymZgjRA==
Message-ID: <sashiko-outbox-266686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 18/23] nitro_enclaves: Free the CPU pool that
 ne_exit() does not see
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
In-Reply-To: <96d1f6fe5c3d3760483cf3f189fff07c0241f96c.1797067714.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
 <96d1f6fe5c3d3760483cf3f189fff07c0241f96c.1797067714.git.graf@amazon.com>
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
Date: Sun, 13 Dec 2026 11:28:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] nitro_enclaves: ne_free_kernel_param() runs module text in
  free_module()
--

commit e9c50c9cd5d9acfd334363a93151b880a79230e6
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Free the CPU pool that ne_exit() does not see

This commit adds a .free callback (ne_free_kernel_param()) to
ne_cpu_pool_ops that calls ne_teardown_cpu_pool() when module parameters
are destroyed on failed loads and module unload.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 46d7e912bd7b8..1c701fd859402 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
> @@ -86,10 +86,12 @@ struct ne_devs ne_devs =3D {
>   * a kernel parameter e.g. if multiple sysfs files needed.
>   */
>  static int ne_set_kernel_param(const char *val, const struct kernel_para=
m *kp);
> +static void ne_free_kernel_param(void *arg);
> =20
>  static const struct kernel_param_ops ne_cpu_pool_ops =3D {
>  	.get	=3D param_get_string,
>  	.set	=3D ne_set_kernel_param,
> +	.free	=3D ne_free_kernel_param,
>  };
> =20
>  static char ne_cpus[NE_CPUS_SIZE];
> @@ -591,6 +593,23 @@ static int ne_set_kernel_param(const char *val, cons=
t struct kernel_param *kp)
>  	return rc;
>  }
> =20
[ ... ]
> +static void ne_free_kernel_param(void *arg)
> +{
> +	ne_teardown_cpu_pool();
> +}

[Severity: High]
Is it safe to register a module-local function in ne_cpu_pool_ops.free and
execute module text from module_destroy_params()?

Unlike built-in callbacks such as param_free_charp(), ne_free_kernel_param()
lives in nitro_enclaves.ko text and runs late in free_module(), after
delete_module() has already invoked MODULE_STATE_GOING notifiers and
ftrace_release_mod().

If a kprobe is attached to ne_free_kernel_param() or ne_teardown_cpu_pool()
during rmmod (kprobes do not hold a module reference),
kprobes_module_callback() calls kill_kprobe() on MODULE_STATE_GOING, which
frees and NULLs the instruction slot while leaving the breakpoint armed.

When module_destroy_params() then calls ne_free_kernel_param(), hitting the
armed probe on x86_64 sets the instruction pointer to NULL with interrupts
disabled in setup_singlestep() or jumps into a freed optprobe slot, causing=
 a
kernel Oops or use-after-free.

ftrace_release_mod() similarly unlinks module ftrace records without patchi=
ng
call sites back to nops, so unregistering a dynamic ftrace trampoline before
module_destroy_params() leaves module text calling into freed trampoline
memory.

free_module() also runs codetag_unload_module() before
module_destroy_params(), so when ne_free_kernel_param() is what frees
threads_per_core, release_module_tags() reports a spurious leak and leaves
the module's alloc_tag range pinned.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062400.gi=
t.graf@amazon.com?part=3D18
