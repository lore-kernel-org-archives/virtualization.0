Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714663;
	b=1YQGkAhdHreTwEKWrTJ/DjwOsiRbJNZXfQiqnHJ2x8UQAOSW7Z1Le3g6muXzMm5cxUOz
	 JvFt2PiykL1N2A/CAbqwiK4j57JDPVkLeMQ+ls4viTXqV/jvjZXATRFnJG1tiWz7aQ5jG
	 CcT0E703wRBuPeoCHe3dGEyO5RqVAhynIkBaJfLnBF9HI83aQMZY6N5mQk5UCu1b3FlZw
	 W/h1XSvgA+lmbR1ngr/ybFQezM1GGRcO0Xc+mrGl+y6aEM30gnqlFAzTmevpgWiVfun2m
	 pzoSCZ5I0o3HzJIglMj+guJ8exrZefSSfqqjhQ3GuO6PwHW0yk+ykdXARtmBJu6OSYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714663;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lnwuG+8QRqKBpGE6FhwQAaDxXuURauBA3dbkVkxNRio=;
	b=DsYDPZURHojg7JjHNh3h2ryZ/VAmPvZ9Lav6WvMAWKMw9fBUjT4y3iLWPIkvchBYV05C
	 BCH/W6zAXlg5mDo+4hWhUwYvMBtvCFSq7H+ZgtS7wmbVTMwKbu1rL9HVTA+5I793S/jlL
	 ASQB84gVpn/33G7206fOm+l5naPaeuKobpcjFQ11A8KrXqTCcfE5Koxr5SE5XidaPXoEa
	 JRAnh3FG88IFzx1wPu/aC4R7ApEwQR1sap5bLB1lsaDPYOhkcu2kozQg46qrwBy+xoYro
	 4H2NGQom15xRYQGXqf+zHMXro7OE2LiriSQkShd4XPLqGbqfQ6Pak2zQ+uZcCkwz+MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jy+2jvBP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE77606A6AD
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 07:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jy+2jvBP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAC9A1F00A12;
	Tue,  8 Dec 2026 07:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796714663;
	bh=lnwuG+8QRqKBpGE6FhwQAaDxXuURauBA3dbkVkxNRio=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jy+2jvBPTP4+II4yDp8WGodQOkU48xtiLZF+qWwnzMKEx5kb7ed/w962JjUrCb4yM
	 kRuslMfVQM5RKhuW69uoUD7uBEw+QtJfaW/HLI6ctZwZLz1lsY4dnVkHgkYThAVKc4
	 /Sa6qosdV6eZi1ci/TXcWJyvvnq+Y2l9RJAoLzquJkVDE+cS8QZzExcdBXI8jR7HuO
	 zZim5FRYPCfi9ReTeIzCdqnefZ4w6LlHQ2hkf8R+y7HQjJsJ/N2jxXT0eXQaoz3UUe
	 +22DM5/FffMY4AVp8kpgc9wPk00n5OgdT9zf/Cp4Mbrf0LLT7RIOGglMzttyB7vuy4
	 YidzxjEoy9Ojg==
Message-ID: <sashiko-outbox-255920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] arm64: Add VMware hypervisor detection and I/O
 port helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jerrin Shaji George" <jerrin.shaji-george@broadcom.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio
 Perez" <eperezma@redhat.com>
In-Reply-To: <20261208070013.24933-2-jerrin.shaji-george@broadcom.com>
References: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
 <20261208070013.24933-2-jerrin.shaji-george@broadcom.com>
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
Date: Tue, 08 Dec 2026 07:24:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: sanitizer calls can clobber x0-x6 in vmware_x86_inl()
- [Low] arm64: vmware_x86_inl() lacks __always_inline for register asm
--

commit 81538b056708fcc0233c100f954b3af4057d2fec
Author: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>

arm64: Add VMware hypervisor detection and I/O port helpers

This commit adds arch/arm64/include/asm/vmware.h with helpers to detect
the VMware hypervisor from the ACPI FADT and emulate x86 32-bit port
reads via hvc #0x86.

Link: https://github.com/vmware/photon/blob/5.0/SPECS/92/linux/aarch64/0004=
-arm64-kmsg-dumper-for-VMware-hypervisor.patch

> diff --git a/arch/arm64/include/asm/vmware.h b/arch/arm64/include/asm/vmw=
are.h
> new file mode 100644
> index 0000000000000..202f822c1b4a2
> --- /dev/null
> +++ b/arch/arm64/include/asm/vmware.h
> @@ -0,0 +1,82 @@

[ ... ]

> +static inline void vmware_x86_inl(struct vmware_x86_regs *regs)

[Severity: Low]
Should this be static __always_inline?  AArch64 GCC prior to 9.1 (the
kernel still supports GCC 8.1+) can miscompile out-of-line copies of
functions that pass explicit register variables to inline assembly
(GCC PR 91111), corrupting VMware hypercalls.

Commit a48e61de758c ("arm64: Mark functions using explicit register
variables as '__always_inline'") established this rule for arm64.

> +{
> +	register u64 x0 asm("x0") =3D regs->ax;
> +	register u64 x1 asm("x1") =3D regs->bx;
> +	register u64 x2 asm("x2") =3D regs->cx;
> +	register u64 x3 asm("x3") =3D regs->dx;
> +	register u64 x4 asm("x4") =3D regs->si;
> +	register u64 x5 asm("x5") =3D regs->di;
> +	register u64 x6 asm("x6") =3D regs->bp;
> +	register u32 w7 asm("w7") =3D X86_IO_W7_WITH | X86_IO_W7_DIR |
> +				  (2 << X86_IO_W7_SIZE_SHIFT);
> +
> +	asm volatile ("hvc %[magic]"
> +		: "+r" (x0), "+r" (x1), "+r" (x2), "+r" (x3),
> +		  "+r" (x4), "+r" (x5), "+r" (x6)
> +		: "r" (w7), [magic] "i" (X86_IO_MAGIC)
> +		: "cc", "memory");
> +
> +	regs->ax =3D x0;
> +	regs->bx =3D x1;
> +	regs->cx =3D x2;
> +	regs->dx =3D x3;
> +	regs->si =3D x4;
> +	regs->di =3D x5;
> +	regs->bp =3D x6;
> +}

[Severity: Medium]
Can KASAN or KCSAN instrumentation calls clobber x0-x6 here?

With CONFIG_KASAN_OUTLINE or CONFIG_KCSAN, accesses through regs emit
out-of-line calls such as __asan_load8_noabort() and
__asan_store8_noabort(), which pass &regs->field in x0 and clobber
caller-saved registers x0-x18.

Because GCC does not preserve local register variables bound to
caller-saved registers across function calls, checks on regs->bx
through regs->bp can overwrite x0-x5 before hvc #0x86, and store
checks afterward can overwrite the returned x0-x6 values.

Staging the inputs and outputs in ordinary local variables around the
asm block, as in commit 755a8bf5579d ("arm/arm64: smccc-1.1: Handle
function result as parameters"), avoids live register variables across
sanitizer calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208070013.2493=
3-1-jerrin.shaji-george@broadcom.com?part=3D1
