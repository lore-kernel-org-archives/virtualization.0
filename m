Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796183611;
	b=Rs3ZO3dZKXNyfIeg3kcaGNLQuKLBEO9pfzdrQUDCutprTNlLmn9yZu+SQVSs5e4IPb42
	 fT4QUJIZL2f+3J8VLDyluLiwD3vRO2+mjPbW8ytthh8gJHQHZ2PG12VkybhVpZrOz+5nm
	 22MWIzVTsK/wfHLr9T6n5g/Fo27jpW/roe4d/bCr1xmXDKiqEA5IjmGiotjWgmZhI7lqN
	 3M83x5LwVwnru18jiHWdQFQ1EmQvy0qoAaAftovQ+g4KnxFXCk80HegXHYmsFwBa5BBQU
	 DxaQ/DuVava+TNdWtAkbekNfrX/0yswTRni3hw7T0mUzIBoVdD16CKw408u0LHTheQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
	b=JEbNeSFth0u7DqHJxU82j/PlRt89d7Fo6sTzH0PvSuQSu9CHgD/qfNcbhqezzkwKwPi7
	 jJ0EDnLk2jdnSEUqVwqXNnZaENKIyr6NChdpl1jsHGDWOAc8KhzinQrbLGh0CMFN2bUWc
	 Grt+h/B1UqKmcd58xgo2P4uNrCn3xs+ctFh0TcVVhFFr44CKc8On7F0hxklefOEzFv+Dy
	 9T1VqCwNqsxExpJwHxz7f3vKqXvVhV1ScqCYOJlhOOg0GTCLV7y1Pra19OCxsJn3x5JVo
	 gJCg4zSXa4Tzx/1Mem0Amw0wjnXmS6ptvVk6TeaW1/+7vc+vUY/p4sk8eGjIa4lG3ZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=WsjHyEAd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC07606A323
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 03:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FC07606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=WsjHyEAd
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ccca948203aso8671534a12.3
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 19:53:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796183610; cv=none;
        d=google.com; s=arc-20260327;
        b=YW7iXtz2SrPWgg1sZNOTYd8fJX1xO4oqLaDHfoOsNl7bloRDDarx4w0INOUY/TuAJx
         oKkeyWeHl1mw34YUzECI9JpS1hBhRSVL+bEpZEgN2YTQmlZO+b//Oyjv3AHZ5awPYgxg
         cWlfEqI152obQ0QEKCFyngWpj8g/piOtxrTR/cFOYftnNC2y6OIxPXqhB6RlIPVsNpjR
         MovtT4qYGqgh5Z0osC0bMVcDjQ6fBUw2m3Bf4syq+e5PnDAzVPsCkWuEbCTp87E1QiVe
         +EuZtbHNzu4r2CBxq+xbplS3cVTBOTGnu8L7CoNftrwFjOe3u3jlRFiw5J53NeQwnZc3
         Cnbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        fh=XKdMT5sUGMAe97cwMfUKWnT/++QIz5jCvc23FkO9yo8=;
        b=prhJXRsxn5sDp6aWG1p1qIHvKkOmrvL3J5rQvXrSwflQgBIAk2lJxcccvaXM63b/l0
         QFue6bMfHF1/fTe0mj6PwSLYA6HVhlxd6YRrg0n3m5m+TB7IAN32Kal8bVbbtvLYtL50
         hd3i+o1xPbQ2iPxE8SEY7KKQC63zZJOKmOGHXA9SO6usnkGw40jvSqTzSH4PQNLyKmxd
         /WcVnwQeS+jsYBhIVHu218vD6GdFLn7ODt6jmo+XglgHak2nNzvFfTz03lglfMSERBeO
         JKTYJB27m1pobQquKETWzxVFsu6oWlJxJh6xf2Ag368VcbSDTcVU4n3ZH/JhWlYNRi61
         QVmQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796183610; x=1796788410; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=WsjHyEAdpYY2K23PhXuOjPhJxR2a0R1hNJdUCfBnKdCQbXB82Cd4d8FdLCSLKwIMQR
         tZQWXaRDu0DwJfQwCezaB8q7D0n3w9gabZ3jFP+jCOYThXgkVTx2olWx/7qjHbsIZ2tE
         fvX59TuaD8CIxDEH7mOTF1wnLhf4l2SkYt2sV+7KrkhrBXTSL3BGknLh79b2RNO6uIQU
         iKFqMcGI0lViN7komX2VpwUttRsotLFD3A9X68lGE58VZ+zEvMt+prdef1Fmb7jE1Q5X
         Py4g6jqSX4IzAvJbErHu+m3nhtktR3GNEjPzF8NiWouot8kAY/MjUvTt8n/VuTijQMwB
         SNKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183610; x=1796788410;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rCuEEE7XGyIIDMuQopaApox1N7Je/PpPPB5eNeNHVM=;
        b=E9iTdoxMHIZ7nLeuwCPIwJBxfoRBNPNtJBK6UwqIurQJvYvWmzRQ6A73Phsyvdl92O
         kF+O8q8YkTWoiqOeDZvGToiGXA3yomtLn5ipf9RwmJ/j5qoJyonMb535gkWUvfFriiJT
         k3ObUKJUvb9mShL7XHwMzxhFjipzDmADkdPvWRfTtw8nKoOlRuUU6g/fWuYq+k4tXfuI
         ofjmeDcriFfowhTDjcbg6LfQ5aUx5M2qaL98ZBdSuWaAN53QmhEXh6j2RAS9IeTco27K
         lp7bWcD7t8R/sJJWDNZWdkP9dcl2k9AtMoRXR2A1gY7nFvRV3I+6QfvMoVvayIehOKxs
         da/Q==
X-Forwarded-Encrypted: i=1; AL+hErFyCIOVFla0WUwMgY/EdXkW86w0rKQz3InfHgs/hJIP8M/4dMMTHITnQv92SUM8hI98ZJ+UKC+Ken5A3/sN7A==@lists.linux.dev
X-Gm-Message-State: APuU4Z8mc+r7gC6KW8SCCBWQNLbG+J0oMpDfR1KILzk6s0exPkWAdqtv
	G6YgJnE6gBi3fbqvCXAF08hTfHh5sUpXInyMoqGvyN1joTYNiiFyjCJ3yx6zKve9Wwb5QTimfLd
	xyf2zuk6PtFBrCzSDeIhGEp4DXasYTtHMUDqYD8bh
X-Gm-Gg: AZFdTZe0QSNBIcqQnxXIt2BRmO2OrPAa0J8dssRSnjLpK3N2sHM57tANTUwJRSprO77
	BOKdWqfW7SvClIl0wgwKcH13Q3XG/dWf6lcW0ddkZNtzo/R8aD3CiRh6s/q/tg3aAbY68FJiAWF
	C3VwQP7klRoR41TwbpxLahvHxRnYZdSbYsVe6aoQem1tuTx4hMDiMY8HKPgMaNlWnLqzt34mZ1G
	8uHKBP6278iaw2cvel0td+nEZU/mm/lyLshnnjuyKYDSd+8Ufb0JdA2RztasNh06hpIQpGNuyiZ
	AzRs6PdxbTtWbrFsMfmdWp0rRf8BQPXMHBgU2wEx73Pa1IWt6A9++YrRiBkMQEc/sZ6GtpX2bhX
	cZMpgRveq5r0zQgjrc4TWPMR/EguyPTZgahoL9XXyPOi1lGR6KOAZO0S4oGerESbhMrN1
X-Received: by 2002:a17:90b:1644:b0:3b0:ae41:2711 with SMTP id
 98e67ed59e1d1-3b41c911824mr38227005a91.24.1796183609731; Tue, 01 Dec 2026
 19:53:29 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org> <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
In-Reply-To: <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 22:53:18 -0500
X-Gm-Features: Aa3M54qXNLa11mW5-PL34ooS1lFeTy3AYUCTJ0H2BEELNWwT3VEgSOopmIOJVkY
Message-ID: <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.o=
rg> wrote:
>
> Move from the deprecated mmap hook to the new mmap_prepare hook for the
> policy and status files.
>
> The policy file only sets VMA flags and operations. The status file remap=
s
> a single page, so use the PFN remap mmap action to do so.
>
> Acked-by: Paul Moore <paul@paul-moore.com>
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  security/selinux/selinuxfs.c | 24 +++++++++++-------------
>  1 file changed, 11 insertions(+), 13 deletions(-)

Similar to the vma_flags_t patch, I didn't see this get picked up so I
just merged it into the selinux/dev branch.  If you are merging this
via another route let me know so I can drop it.

--=20
paul-moore.com
