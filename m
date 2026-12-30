Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798654905;
	b=rAqWFDtOH1ZR6mpPiaVdhSxCvv4MM3r1cbKpVAPAAU5dlMtmxtUbRh0x4Sp0gPPcYxem
	 IA99sSLvigrISim3rpGKX6MoX2cM0Gjxo6tVTc8mJ1v9/8xC3oDA0IGkcbhfTIxm4YFgj
	 1b6bvVxJPt5zIiMMuzRgGxynBZmYu5eKCmOI0iMkwEgGtDdvspY5Zy2AKOogQj3iXU7dm
	 WQLXA2Zg9gZ48pUlC7pNKPAeEqymCZFTEt04ymwog1walPdrx2UqlNhGjJeQcB4ZrdLnQ
	 xTJdERwBKYmQ0L9VNyjuqVXE6vEP15KBnqkHcFRWwMoRbXRNPjD8uUByi53XLu1qPoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
	b=qYAZnSspdnAo+T5+r5at549zlgTaFt6I4tpk8RjKd9BnJrg9yycdDOJ1Bms0hdADLO0d
	 tTrnFy5spj1h9CcbVdYRaV+o9EkouTf9mfLQJ5xZuYZtvcQX68+2+L5BQww/FP7XnNart
	 93r7RKSlc5brVO6bnUc2lWsz7g2WqKFCfOIgX3Esv4IOhHfLONFiAimW1ZFLMPdE/eYHb
	 xJL9glH30MGH7/G4fAak/+QUQbu6suqc8Qy3xGmXJlKQLuVUzYUQOUXrdGUSTv2CZoy1N
	 r2H7m1eJaB+/JPN8hr51tiUbTiD28SYlDAexm0UF1C2rQ/aBYC3X+t2emwVGN5Ct1cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVmltDmq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC67606A685
	for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 18:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC67606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVmltDmq
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5607be82928so120053921cf.1
        for <virtualization@lists.linux.dev>; Wed, 30 Dec 2026 10:21:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798654904; cv=none;
        d=google.com; s=arc-20260327;
        b=nmOuQKU1tAbtPN0wvhWQhGMFmghlxQePGRO0M2uSm1ylGMDqlXV3+U2Eu7Y28QZ0Xh
         r0COjRBFFjWzxke2bwT7Ag4oJStxxQYP1b/e+V1wW20JIJPRpI7YxreNUayQsNn5TykQ
         +9BR8a4DRMOcTDuRIngE2rGXO7Q5Ql2z4SH/jsN4h9TUfABymvjyYcb/buvM+Wgk3L4a
         EV1jyCP6TwjcJNhj96wNvIv2qDXpbE83u4jUNo9EKLwpNpXiVIV3G6TOgHlxn19Z+Ls/
         SlBbmq/0UFOXVQIywrJUJJXo0zUtbpVe8JWvpZ1PTO6jFkztYF++m8R68Rj4rfaIfnDW
         8OGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
        fh=83Eqj9OoVqR0er9WkPfyz+xDiE0ppCTpkZTjHxHGlAI=;
        b=l7Ug2oR3KwJKYwiJgbOLp3dN3a3FIGL9JRPgVCjWM7S87k/ObEupuhz2164lxIv7MJ
         OTsXg36l4dRhd1FlXzvIqF2i5z59rkYi8j0qywBZ909CeoMcoRtrXuxpAXR1qWMiXYeE
         0T9MdbhbBeOPEn+1U95XPpYI7q6eXt5/MG3TYXLWVv/sGssYvmmxxhIkZC25wk3lH1bt
         DoGQ73ksqSwOdPpZIsDAV9PsRsCXCxgHscM+njZAycF1cfdNhBitHETEDoPYb9AYTR0P
         LxWiQ6yqmYIq1BVyliyz522AO7pAM5c4QhEGHmzmCnqDD9l8k8f2wxS4DefQNxxTSxu+
         t/Ow==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798654904; x=1799259704; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
        b=AVmltDmq20hxeyEnOaKtI9PdMDnBMhE4Fag7VY+V/sgv7bzfFKohXhJUFM5DQ7eRn7
         /ZbxzhsXO19X+TY3/BBEZBVEOJJBU6xmUDgRn+JPriTbNRWXTeIQ2MSY4QbsX0L1gYPv
         Z3Uua5QmoiLwuZgK8YaWvaZsbkKVZU9xtDGeBBpdx9kOFBaqm0KGtbu+80gkrH+vhQNX
         JMjV13iveVtNX+vxNY6L3hIOv8CQ5gwXTFmmez2u7sgFL7s8GNyR6ibh7JuNJFsbGGOI
         ZDo73hmvV7YJXWFJuwdejdqJrKUImFEvW15iXrZTNNRoCe3tX6wmkUB/iohcGO/2nd40
         xiAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654904; x=1799259704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gr4UJxC2RyFMAdKz5YZs0ag8nXb8m5M+1QhOIspdC6Q=;
        b=SDGwIy+wCVRk0RY1VH1W1GkXV9U75LXxONGY3kNzBxKxWxDuW5bgQN56Skgf7BDA7v
         ynGYOOH9pTLkKJvDveTr99iHpDE2CXMIyJcXv1RAkP2aBFf/7NcXKqryyBn4yCip/R72
         jaotVliOru92dEZqdufWrfL+fC2hRS7jlYHHataZ3bXV/QnErlJol3quNt0MN9tHV0dG
         mPZ6/DEq27QltP3WzxVzd9qLWk/s9yqhUvBpwURjnk8f+N2KxF+eG3KOgBI6d9VstcgP
         u8bja3ZyQQ16EIZ2dWgMZMI1DSDwahCkYSxlwOFHubm6xEGFovZJaWqvnjYK3l+jHHjY
         J4AQ==
X-Forwarded-Encrypted: i=1; AL+hErFIxLgCAnzMt4Zd+fJTVnYuGF5F8lgKwCExSZyLDcSOd/yObHdcddhOcZqa0p0g9BzAqN7ZZA3U0n80t8QYqw==@lists.linux.dev
X-Gm-Message-State: AB4q+uH7Bky3pgfgXx+2Sy+pSmYUnK+Kp/IBqQOZalqZycBcomuu4nrz
	bJkRE4fPmDPY8LtBXRllNdcInBAvmWgzHMX7GJkFDxZFV4vfqJcnRdGZ61+4VLkMYtr6qTC9X2x
	+ZavcNQA4DM86q1OX53I5b2zluJEhucA=
X-Gm-Gg: AZFdTZecdzH26iBc1fEjPh7dqkaj5vnIHhrSa8uPzZMi+trDkiAQ/x3jorPMeInYMzL
	+DH2IhAfunjgESwYMyH1rse8DQWlml5Ia70ZU+r/wX4H9vZwYEGeTAZDLI4kcOdVpp3aMVKlhZ0
	8PvIbXAHWkzM1Xdi3GqoNbDeMxA3fu6hha/rC7NXPSc7cmG6te+x1D2PBfrpDiaXEml+zkRY4V4
	NGle3bOADotURATL6/gnCtz3Yd3FOWfHIS9DEeV8GNbc22yrKH/mCecVpS2JfvtmkC+ej/ohyYH
	2t3BarD4+33jQuDGxdAMFYigfI67bK3/hpXf/rk1I4+qscbQK+0+KvQRKVfs/iGsJZ7Ukj9Vb69
	KQibXLiqBQVyyi+gL74nZthB9d6mqASMrGgHH5VjOuOULVZ7AisK/MurnGo29
X-Received: by 2002:a05:622a:8708:b0:560:8988:e9c8 with SMTP id
 d75a77b69052e-5608f4c3d25mr434306041cf.22.1798654903875; Wed, 30 Dec 2026
 10:21:43 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230082915.47911-1-gargarnav2007@gmail.com> <5e55fb80-5644-4da3-aa1b-e9d20c767b98@rbox.co>
In-Reply-To: <5e55fb80-5644-4da3-aa1b-e9d20c767b98@rbox.co>
From: Arnav Garg <gargarnav2007@gmail.com>
Date: Wed, 30 Dec 2026 23:51:31 +0530
X-Gm-Features: Aa3M54rBInxzrEpsmFJVA86gK9Bpn1SurH7BVxq8kaHBlcSxKBtVfy3j0C2uWMY
Message-ID: <CADNP_krchnXiQfCLa9mqALgMPFROz5rrE+7XD-ahOqSpkafO+w@mail.gmail.com>
Subject: Re: [PATCH net] vsock: drop the transport of a failed connect() in listen()
To: Michal Luczaj <mhal@rbox.co>
Cc: sgarzare@osdev.it, bobbyeshleman@meta.com, decui@microsoft.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, stable@vger.kernel.org, 
	netdev@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-hyperv@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yeah, that's nicer. I went through it and I think you're right. Once a
connection is established the socket never goes back to SS_UNCONNECTED, so
there's nothing for release() to clean up here.

I tried your version on mainline with my reproducer (fake G2H transport,
not real Hyper-V). It crashes without it and is clean with it, KASAN and
lockdep are quiet, and vsock_test over loopback passes.

I'll send a v2 with that and add your Suggested-by, if that's ok.

Thanks,
Arnav

On Wed, Dec 30, 2026 at 10:06=E2=80=AFPM Michal Luczaj <mhal@rbox.co> wrote=
:
>
> On 12/30/26 09:29, Arnav Garg wrote:
> > If connect() fails, the socket goes back to SS_UNCONNECTED but hangs on=
 to
> > its transport. listen() is fine with that, so you can end up with a
> > listener that has vsk->transport and vsk->trans set.
> >
> > The virtio receive path doesn't expect that. It skips the transport che=
ck
> > for TCP_LISTEN, and virtio_transport_space_update() uses vsk->trans as =
a
> > struct virtio_vsock_sock as long as it isn't NULL. If the failed connec=
t()
> > went over virtio too, no harm done. But on a Hyper-V guest vsk->trans i=
s a
> > struct hvsock, so a loopback connection to the listener takes tx_lock o=
n
> > top of hvsock::vm_srv_id. That starts with the local port, so the lock
> > looks taken and the CPU gets stuck. Any local user can hang the guest.
> > ...
>
> I'm not sure we need a full reset on listen(). Could the whole fix be
> simplified to
>
> @@ -1986,6 +1986,12 @@ static int vsock_listen(struct socket *sock, int
> backlog)
>
>         vsk =3D vsock_sk(sk);
>
> +       /*
> +        * If a transport is inherited from a failed connect(), drop it.
> +        * No point invoking transport->release() for unconnected sockets=
.
> +        */
> +       vsock_deassign_transport(vsk);
> +
>         if (!vsock_addr_bound(&vsk->local_addr)) {
>                 err =3D -EINVAL;
>                 goto out;
>
> ?
>
> thanks,
> Michal
>
