Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161296;
	b=YlalzIE5XCnitnKNC8clNi95sB9R8cjrY1oD6mQgBQwL0o5ZJaSlseqk0/ZA/V83b+MB
	 246yaVzXT1sNbGyXV9WdbzUmwikkMYPQE2lSHvuECiAZ1OvhCkrUL5juPocYvYXwPDHT8
	 7QIbt1rjizSBUHfRXxR4XPDuP33FirdEemt4sm24eMbowSrdxNHagd+0zldexv5h2WIS+
	 66wkr5dV4uOSK9UmrzG21hkxV281MSECdR46/S4hHxfTL0bm71FYy5rEDmbheW6N0oYjm
	 xhwbIBQ8hZ3jnzz2cUkrq9rZA3neHgEF+qcR093VDhrUkK7Bqkr5O8lRFm8KJetKztg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161296;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HA2NKpgKyz+lXRgVJvZRV+jtPC2HJEQ4eSM6m9jclwg=;
	b=5p9XRWhqmiDpNz3dM9xksr+HOlK8hVv8kgEdPh7B+TlI1Ljtu4vWbRP0fugm0pmML4zf
	 PMMV2koZEoXfnFx484be3RAGAJI+z75rqj5/6B2FqRmFMSs0B5bTuLVXPRmULEl2+Oni4
	 eLCdwAXkGhaJLoTUu720lPUi0NO2TSeFCZRCEjoz1eJIjI/p6zM9DgKAU7taWSrwJ5hr9
	 m4bV+0IbITRfM2k8vRGE/lYj8W9WFy6YPeaLV0eBT5SvA60dRW/Tr0rik71nnf2s61f5a
	 uVPIDtAAMgffZ7xSwlZKRcXGdwk7cZoWglLSzaMx2LOavSiSwg+dBcuf3ph9JPykNTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzRvN7yr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B971606A32C;
	Sun, 13 Dec 2026 11:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzRvN7yr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7700D1F01568;
	Sun, 13 Dec 2026 11:28:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161296;
	bh=HA2NKpgKyz+lXRgVJvZRV+jtPC2HJEQ4eSM6m9jclwg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CzRvN7yrMtIF8FF9QDvg85jjExS60OXYTVlbaFDed2myveqVO8Zlv7GmtRvogjsYz
	 T1zQLpVKTMXJOwRDCUPuAXi4qJR/ywUVkX1oDxl/Ct3ZrFP1jtw6YaOlBYt90I3MvS
	 F7CZT4K8Qd8Y/0wG0zEkcwsXHf79wGyrU/wun+wsRNPYQ1Dwp/kcNt4GjIX+luhZxI
	 mQQKnjz0IQ04lRWzA8ItSLaf4I9QjCcr8ZXO17ZNo8cJxChe+24DabCvn9qyxZ2OoX
	 o1jMFbi/5wow8Ot7SuRXTDXkHv1pIboWPNUO4Ab4ueF6xQCoj3Nc7BXWGlLWyvJH26
	 0eeknP2NQGD7g==
Message-ID: <sashiko-outbox-266687@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 19/23] nitro_enclaves: Build the boot-time CPU pool
 once the CPUs are online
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
In-Reply-To: <a1ec35a8542a56ada49384016db5904b20323973.1797067714.git.graf@amazon.com>
References: <cover.1797062400.git.graf@amazon.com>
 <a1ec35a8542a56ada49384016db5904b20323973.1797067714.git.graf@amazon.com>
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
Date: Sun, 13 Dec 2026 11:28:15 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] nitro_enclaves: boot-time ne_cpus deferral duplicates
  device_param_cb()
- [Low] nitro_enclaves: ne_init() leaves stale ne_cpus on PCI
  registration failure
- [Low] nitro_enclaves: ne_init() silently ignores empty boot-time
  ne_cpus parameter
--

commit 6b9536c6de7c21b42da138bef5088bc09db58e51
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Build the boot-time CPU pool once the CPUs are online

This commit defers building the Nitro Enclaves CPU pool from a
command-line nitro_enclaves.ne_cpus=3D value until ne_init() runs, so
built-in drivers have the page allocator and secondary CPUs available.

> diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nit=
ro_enclaves/ne_misc_dev.c
> index 1c701fd859402..b132abda3aaa1 100644
> --- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
> +++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c

[ ... ]

> @@ -593,6 +598,39 @@ static int ne_set_kernel_param(const char *val, cons=
t struct kernel_param *kp)
>  	return rc;
>  }
> =20
> +/**
> + * ne_set_kernel_param() - Set the NE CPU pool value via the NE kernel p=
arameter.
> + * @val:	NE CPU pool string value.
> + * @kp :	NE kernel parameter associated with the NE CPU pool.
> + *
> + * Context: Process context.
> + * Return:
> + * * 0 on success.
> + * * Negative return value on failure.
> + */
> +static int ne_set_kernel_param(const char *val, const struct kernel_para=
m *kp)
> +{
> +	if (!capable(CAP_SYS_ADMIN))
> +		return -EPERM;
> +
> +	/*
> +	 * A value on the kernel command line reaches this from the parse_args()
> +	 * call in start_kernel(), which runs before mm_core_init() has brought
> +	 * up the allocator a cpumask comes from and long before smp_init() has
> +	 * brought online the CPUs a pool is built out of. Keep the value and
> +	 * leave the pool to ne_init(), which runs from do_basic_setup() with
> +	 * both of those behind it. A value from modprobe or from sysfs arrives
> +	 * with the system already up and is applied here.
> +	 */
> +	if (system_state =3D=3D SYSTEM_BOOTING) {
> +		ne_cpus_kp =3D kp;
> +
> +		return param_set_copystring(val, kp);
> +	}
> +
> +	return ne_replace_cpu_pool(val, kp);
> +}

[Severity: Low]
Could ne_cpus use device_param_cb() instead of deferring boot-time parsing
manually?

device_param_cb() registers the parameter at initcall level 6, so
do_initcall_level() evaluates it after memory and SMP initialization and
right before ne_init(), while load_module() still parses it normally for
modular builds.

That would drop ne_cpus_kp, the SYSTEM_BOOTING branch, and the replay in
ne_init(), while running the boot-time setter under kernel_param_lock()
and avoiding a stale ne_cpus string if ne_init() is skipped.

[ ... ]

> @@ -2020,8 +2058,27 @@ static long ne_ioctl(struct file *file, unsigned i=
nt cmd, unsigned long arg)
> =20
>  static int __init ne_init(void)
>  {
> +	static char cpu_list[NE_CPUS_SIZE] __initdata;
>  	int rc;
> =20
> +	/*
> +	 * Build the pool of a CPU list that came from the kernel command line,
> +	 * which the setter only kept. The value is taken out of the parameter
> +	 * string first, because building the pool writes that string. A list
> +	 * the build rejects is taken out of the parameter too, so ne_cpus does
> +	 * not name a pool that was never built.
> +	 */
> +	if (ne_cpus_kp && ne_cpus[0]) {
> +		memcpy(cpu_list, ne_cpus, sizeof(cpu_list));
> +
> +		if (ne_replace_cpu_pool(cpu_list, ne_cpus_kp) < 0) {
> +			param_set_copystring("", ne_cpus_kp);
> +
> +			pr_err("%s: No CPU pool from nitro_enclaves.ne_cpus=3D%s\n",
> +			       ne_misc_dev.name, cpu_list);
> +		}
> +	}

[Severity: Low]
Does the ne_cpus[0] check cause ne_init() to silently ignore an empty
nitro_enclaves.ne_cpus=3D parameter?

With nitro_enclaves.ne_cpus=3D on the command line, ne_set_kernel_param()
sets ne_cpus_kp and stores "" in ne_cpus, so ne_init() skips
ne_replace_cpu_pool() without logging an error.  By contrast, modprobe and
sysfs writes of "" fail in ne_setup_cpu_pool() with -EINVAL and log why.

> =20
>  	rc =3D pci_register_driver(&ne_pci_driver);
>  	if (rc < 0)
>  		ne_teardown_cpu_pool();

[Severity: Low]
Does this error path leave ne_cpus naming a CPU pool that
ne_teardown_cpu_pool() just tore down?

For a built-in driver, param_sysfs_builtin_init() still exposes
/sys/module/nitro_enclaves/parameters/ne_cpus when ne_init() fails.  If
pci_register_driver() fails after ne_replace_cpu_pool() succeeds,
ne_teardown_cpu_pool() frees the pool without clearing ne_cpus.

Clearing ne_cpus here when ne_cpus_kp is set (or registering the PCI
driver before building the pool) would keep the parameter consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062400.gi=
t.graf@amazon.com?part=3D19
