Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807265;
	b=MLKDfAz8XSPL0403Yxiijk+gOzojMLUnqcWZwl2Jg50N+Fo32NY8u6wYEeGiUed5iisM
	 FD0S8QGzYbcxOxnzwkOrITAn0mLAGbUgBeOiTOzb0t0mdx2kmD/wcZacy7t1/zKN4+Rtu
	 LzmK4U+FWi3w5SP1P1y4ndQMf5y9egpPV77calWb6FbnmDvObIgbCx9VBnvjUYwQO6AVc
	 wkteXmAfq3msTflgadS63sQhJ0c7wbZs56k0GD9I5x2jyAbherowYgRsvutBNz9fBj6UL
	 hxW6Y1ThExAh8POvyFDORNovddQ0+RkAv2PmApecpw/nVNd/LcM984AOShzYgdgmoyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807265;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oN+8g7C0kOPkv0VFrYn8t80FYXMuiTwCFQZJFtAiZX4=;
	b=f9pX0VO5YS9Ff7TgQ6CRhJrvOZ/3Z0Gge68bnam48E4+ckim66XFJ20yPrDS4r3mmNBP
	 ColbOtmZkycskf9W2bPA0UxvRBTVTYH+CJk7opYBCccAazEz1QvGBclImXHjesRUDXx6V
	 15vdRqMQVfWEh8PQr1p916b/z5scVjSxoQ9/fYdmTUdLzchFdAJK/GK4vffliSWcvuRkE
	 0wlubskEE+HRXEV4RUGHHvQJFHZ290NUy8w2XEqPQPyyihkOuMPIVal9XuXP7m9lTgQ8J
	 nGsGaYGqYlRhKucYQBjTLD/omNXTuJMWyIKOUqkfMrYtMmt+W28as4ysSgDgXle+9tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqNMYnqv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB16606A31D
	for <virtualization@lists.linux.dev>; Wed,  9 Dec 2026 09:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UqNMYnqv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 240201F00936;
	Wed,  9 Dec 2026 09:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807265;
	bh=oN+8g7C0kOPkv0VFrYn8t80FYXMuiTwCFQZJFtAiZX4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UqNMYnqvB7PQ/hYOtTG0VklX5/ThM0RfqT7juEYVQwOTY3XioIsH9+bHbxAnNYlb0
	 HkyEus1D41jg4r5Njwvw4jC0l0NLldhVYTl5+4gq8VDTOW0Nyr/uSaJuA6KDZUISSa
	 HMipAPNCb9+YnrWtrlPeiAkh/DcngaYAwUtYsmTbDC7rXqOKnEq/OBUCboP62R17AT
	 sBMsDEwSqZVuDLYwiWoKrdgitrozQl8azXPXfbB/MVllbk5c68IeaONWJdCT0c9I+y
	 xU/smddSrTberbvWUzKDV0ggh+us14qYB00/zQce9udxO+OI2OtI2IF9qbUDXNRThZ
	 pe/hLk6Nc7RXg==
Message-ID: <sashiko-outbox-258344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] x86/mm: Introduce arch_lazy_mmu_mode_init_tsk()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Juergen Gross" <jgross@suse.com>, virtualization@lists.linux.dev
Cc: "Michael S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261208090342.2546852-2-jgross@suse.com>
References: <20261208090342.2546852-1-jgross@suse.com>
 <20261208090342.2546852-2-jgross@suse.com>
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
Date: Wed, 09 Dec 2026 09:07:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] x86/xen: fork_idle() secondary idle tasks stuck paused in
  lazy MMU mode
--

commit 8a5c66ba67eaead36107372e09e719f0824591b4
Author: Juergen Gross <jgross@suse.com>

x86/mm: Introduce arch_lazy_mmu_mode_init_tsk()

This commit adds arch_lazy_mmu_mode_init_tsk() via a static call invoked fr=
om
arch_dup_task_struct(), and hooks it up on Xen PV to initialize
lazy_mmu_state.pause_count to 1 on newly duplicated tasks.

> diff --git a/arch/x86/xen/mmu_pv.c b/arch/x86/xen/mmu_pv.c
> index 377c3c0d9f20f..5477fb57f58b0 100644
> --- a/arch/x86/xen/mmu_pv.c
> +++ b/arch/x86/xen/mmu_pv.c
> @@ -2158,6 +2158,14 @@ static void xen_flush_lazy_mmu(void)
>  	preempt_enable();
>  }
> =20
> +/* A new task is always created with lazy_mmu_state paused. */
> +static void xen_lazy_mmu_mode_init_tsk(struct task_struct *tsk)
> +{
> +	struct lazy_mmu_state *state =3D &tsk->lazy_mmu_state;
> +
> +	state->pause_count =3D 1;
> +}

[Severity: Medium]
Does this leave secondary CPU idle tasks permanently stuck with
lazy_mmu_state.pause_count > 0 on Xen PV SMP guests?

Secondary idle tasks are created via fork_idle() -> arch_dup_task_struct(),
which sets pause_count =3D 1, and init_idle() does not reset it.  On Xen PV,
cpu_initialize_context() starts each secondary vCPU directly at
asm_cpu_bringup_and_idle without running arch_end_context_switch().

Each secondary idle task therefore runs with pause_count =3D=3D 1, incremen=
ts it
to 2 in xen_start_context_switch() on switch-out, and only decrements it ba=
ck
to 1 in xen_end_context_switch() on switch-in.  Since lazy_mmu_mode_enable()
returns early when pause_count > 0, lazy MMU mode never activates in them.

Resetting idle->lazy_mmu_state.pause_count to 0 in cpu_initialize_context()
would keep secondary idle tasks aligned with init_task.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208090342.2546=
852-1-jgross@suse.com?part=3D1
