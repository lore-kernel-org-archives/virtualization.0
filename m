Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798654162;
	b=4NFDaGVHdgWIbwI6YbAUUW7xBAAoHDLDSN7HUsIo+S/J+cxpIq3c76lRYTvNqQ740Job
	 6ppc5atjaf8r4ZXKTtvTcK0Z33KGZFxagiV+qwXBopYEM8UX95nMxGy2HWVdlVq4+7x5g
	 hip/Za/x+1jig2Vd8no7rCAlMIsPxVLqOvzjpk14/SxQjahdrrzDgvR07NqvTEiKK/XOa
	 HHU1DTckqjkIct1z0yUiMM/H5evv+yC2akEh0QJIMAN669xktM11ZNKIKuF3zEQ4yGCSu
	 jVfGKrUlE+r3P8u7mod72zw6upDOBTLP15Bq1nsS0ThymqIjJIkI2ZkP52D0PXJkmdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654162;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
	b=C5C3jhkeEagaCRsRWB5WsNAN0bgr9sbmESxKrjBAHF3hH0gIrrWpI80M9Gvlr6nHfxrR
	 5IPAxXQgHkl+yc0zaZT9dFJlAyET9nyJljMraRMxnuvfqyZJpHRhJ7Oke6noLOPD8Rvvm
	 JtAu+NGSszKAGysYEyjU3RBNoJsDfwq9pv9Y+MxYowhCBS7DlC5wN5nJvgUj3C3m25UJu
	 m+T64wZ0ZvD4ilQyg5onWnFKb+xRHXpBAirM8+9VhG+5v7h6Zb1dSaJLSN0acK11UgoPM
	 1ysjmV8oMCdnhi1DODTWgEx3G+rCEiPsI3wn0htlUSJJiwsJANsGoUtPY13XR+sXV9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="W3z/HzmS";
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D659606A690
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 18:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=W3z/HzmS
Received: from localhost (localhost [127.0.0.1])
	by smtp2.osuosl.org (Postfix) with ESMTP id 324C04007C
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 18:09:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -0.549
X-Spam-Level:
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1LiJG4vOWQeH for <virtualization@lists.linux-foundation.org>;
 Wed, 30 Dec 2026 18:09:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D535540079
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip="2a00:1450:4864:20::62f"
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798654161;
	b=DPPY8Xc0yPF6Ua7uuR1xP8RIQMCOKEswulEXS1Z08p0U8B4qmc4PtpYPyA4aasjMBMe/
	 b6Fe7ax784KSm7qv+XLpwyXx/nALprWhiT8dt4xiuX5jlzivpFw21G7vn/Xvbh1lqMUS7
	 FjA88zVssQobvCvxrT1CwFygSoHwX3WtjoZdUHSp5YRf4VUvInLxUzt24XhSCPv32QWL2
	 SMjUk26TOQF+k5Q45ZbrC0898SpM/PORN0FsxQBTeSb2cZxsnWOnoVehR1eHjhjDUQhNQ
	 cp9iGyxNH61E9NShQ8fa/gFQEaM1iApAF0Z9uGshFeh02TGsYJKQxLnZmx9Rk3sat+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798654161;
	h=Received-SPF:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
	b=NLGmq09/deQEx1xuYQF9Ch99VFx4G6OJ1hjQziGPEukU2ipb8EwMSh5wrwYPXZyqbbcF
	 v9eoIStsVRFm4jwk/RYV+5rH9kB45KPdJKnPiIv5y6nCHQxlsrlXPXshq7HjjephXWvs5
	 kEWOMkkYK1jfYcoE6fjyleGOHEdTEkt5DW7fWacDgzJRhKQ/Tx6Rs9VsrbKPdvO6sDRFP
	 1tzXZw9qnyCEtDOpFK3yrqEguHwgZYXYWuvqXGu/QA1djEQnvbfGnM00KA09jpWqZE4aq
	 ne8jwfoNgsiO0BKii1e+GnjLZ35ecaymw/05xV0PhJ+JtFQDo/ZEjkYrm/44JtQ5PsA==
ARC-Authentication-Results: i=1; smtp2.osuosl.org; 
	dmarc=none header.from=linux-foundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b="W3z/HzmS";
	arc=none smtp.remote-ip="2a00:1450:4864:20::62f"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com; envelope-from=torvalds@linuxfoundation.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp2.osuosl.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=W3z/HzmS
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com [IPv6:2a00:1450:4864:20::62f])
	by smtp2.osuosl.org (Postfix) with ESMTPS id D535540079
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 18:09:19 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c55e785b41fso1147649266b.2
        for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 10:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798654158; x=1799258958; darn=lists.linux-foundation.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
        b=W3z/HzmSYxZ3Dbxr6UgiiGspdpDzT8jqjfjdFLpcayIdgyGla089d59Jq1A26V1K5v
         bBPYlXnjGjcWiQcp4cZSHUyiqVyos9mUkRP87X1V+e5AYtWmwnSIre3T65an3O86XO7j
         whHqm5fE8qDjFOvd6hPiJdSctG6yL6QmLZyjs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654158; x=1799258958;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=17ApPyJQWr0+kLacEl+c8puVNYcvZ02d+5S+kMA/Emg=;
        b=SfsHkQ8aISLigzEZ0Tyex4SxobAv8/6TbRHouxsbtJuBFOqsaEF3RauDvwWLBCWSoX
         pSKfM0dXPE52Mbvr0C0HKCG9HGpXhuWv/XvkZK/HR6h0meoFtiMpe3IOWZZS2VNA6Q0i
         vw2pG+VxgcA4O9gMAvkMdnQhORIwidzs2eu8Q6lBlBolLoQSqUCBuB3quQA45pHt6KUx
         YEMG9f3jHHBPtYTBd159MMd/z6mlOCinqZjQThYksafnj9RKemoan8x/3O+Bvlif1jhz
         3GYV08jkZAan026zOmbIBw3ppWApCBzXoZXR6+UHbsc9iLXaQgkHz7VaUPc8L6+iCjDu
         LgpQ==
X-Forwarded-Encrypted: i=1; AL+hErFMznaNoTlr7bwaeUd9EVKzCoaf/2PVbF3zhqH1YvdwubP02IhyWD5W/gY3FJFQA8O7uSBJsCfq3rfyGFHiEg==@lists.linux-foundation.org
X-Gm-Message-State: AB4q+uGEWGnF5RO+g9VeSGO5MKECM+Mg1YaZ8V2TdL3qQ+gQgfdsDYEu
	ETED3Q6hGF4PM9zsjG3lk4VJwlwiUiqqINyK/3cda5ov3cqrxip88uPWekzHxLqZp/aAzBiUNzx
	gsjx4FCpVtA==
X-Gm-Gg: AZFdTZdqF5pTqkGJbCsPoL8m/wY58rCYVtAUQ27VYBUkrT3H4QBduHjN3ua/EnXCemS
	pd5rEwknmOl6eo8pimHv2tPuVynCRWjNrMOuNSagQqmM6Sok3o39A+uu8jup5zfypKB8INNXzWp
	MJ/f7+SX3WushemlUJ5BJWw1WIbVTMu0HIfIJi/7bZ0qpDM4DQawqQ8o5qS9cS/B39WVZgQ61xZ
	5xF9KR6X9nndvVaDD7Li2DVOdnBZGckUZ5Melkdi1tAcTCRTg8o5mZPfrlel8DBfILcL8HEYCvS
	eT23KQ2WNhfamYJj4eOUd8e/EksBIpYPVKKqFZg1R02E/BC68YeG+21iwcFoNHa1P1c0/QQ7BhJ
	2jCPRenH0GPwH+48lQcnlOdvktpb9gkq1tv1cY136ysJlLg2ty2S7yMc8BxmJkNg5lO5QVOZV6D
	t8w6HmiyUf0lmex5lBmMn4ORAspLmi8wCRhJIBCTT+JcRFSsl6fNVHhc6lCbeAV22MXe8cxzmK+
	zfDwo7c+y+k6CbfserSl0zAiPqTphdgmHmCmH3eJabeQYrv34hJDMGcsgDzTAgD06V3XTZFs2j8
	vIgo1etV2ftABFzzn0xqoSWzBbVIoi591FPMO5Hs1Q/Y2D/58IRV85qJ1i6cJmuP5uxebWAWZ31
	/rqXFBW1ECprVVRVBOoKnxKGr
X-Received: by 2002:a17:907:2d1f:b0:c56:6eb3:e06b with SMTP id a640c23a62f3a-c59ea7be77amr1699653566b.13.1798654158242;
        Wed, 30 Dec 2026 10:09:18 -0800 (PST)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com. [209.85.218.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376e8sm1017669366b.58.2026.12.30.10.09.17
        for <virtualization@lists.linux-foundation.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 10:09:17 -0800 (PST)
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55e785b41fso1147645366b.2
        for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 10:09:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGOwWKAUFx2Viv76VAyzyjywr12VsODxENrJpR6IvLyxsxhH258+cNagNkpZkCU16wlBZbsMFbH8mvrTanxqA==@lists.linux-foundation.org
X-Received: by 2002:a17:906:7306:b0:c59:890d:92dc with SMTP id
 a640c23a62f3a-c59ea825042mr1495237266b.39.1798654156906; Wed, 30 Dec 2026
 10:09:16 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261230094131-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261230094131-mutt-send-email-mst@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 30 Dec 2026 10:09:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
X-Gm-Features: Aa3M54rXRoFaaGt6sC1UnIAB0Gz6UFVjYeEF06GTc86dMWvVM0USJM-q5mkAUfs
Message-ID: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
Subject: Re: [GIT PULL] vhost,virtio: fixes, memcg accounting
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, bobbyeshleman@meta.com, 
	cuitao@kylinos.cn, flyingpenghao@gmail.com, flyingpeng@tencent.com, 
	oss.patchbox@gmail.com, physicalmtea@gmail.com, pulpannie@gmail.com, 
	stable@vger.kernel.org, stjepan.poljak@gmail.com, yangguikun19@qq.com, 
	yhlee@isslab.korea.ac.kr
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 06:41, Michael S. Tsirkin <mst@redhat.com> wrote:
>
> We now correctly account the vhost kernel memory allocations to memcg,
> which is the right thing to do, but of course there's always a
> small risk of some misconfigured userspace somewhere breaking.

So this merge window I've been doing LLM checks of all the pull
requests (ok, so some of them admittedly got more checking than
others, but they all got "some" checking).

And that check actually says that this

> Tao Cui (1):
>       vhost: account the per-device kernel allocations to memcg

is misleading or incorrect.

The commit changes drivers/vhost/{scsi,vdpa}.c but the message talks
about vhost-net and vhost-vsock too.

Following the message-id in that commit, the original patch actually
*did* change those other cases, but this commit only does scsi/vdpa.

I've merged this locally, but I'll hold off on pushing it out for a
while in case you have a quick fix if it was a mistake.

                  Linus
