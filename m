Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798665966;
	b=tW9xDxVKAWUgs++XmppJgFgRX6gadH41gpoHOTtqDEEfCR8ARt2fVoV5M5f7tqcULp+4
	 c0birOB1cV5cRE9jlMAKSc5APy4GbCGzEVV6CXmz3pofBbEPPlHSal4gQB5ejZhWaiHWH
	 4Y0ggWo+zTzZ2qFmrbgusK47qUHnfCNEl5MsWjLdDdI7+ObZwn94N0Pt7jgNd8CCulttw
	 FylU/ppRsBmcNQTj5oz7aMqmraOcRTlZGb0osfh8ehPyL+p9EvMKNF113NCCLB3e42dRc
	 4dwl6T9NOG6hkNEJWHoRdM6sJM7q2j+kDmBZmnA+h+Hf4ZRo750ehLALhEqn46uUO8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798665966;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Disposition;
	bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
	b=rUnenGmkoCjnCziSFBU5sceQHunIGGyqP80F7gk1v36KvmN36yg+rHeUMz9JZq2uNfua
	 tMZX5SQceB1WV2a6vNKd+lPeDcWiQxDpZZ7hHLgajrBg4RMEwfrc1gJ160OfS6g3vUozE
	 yawnRkONKkh27CDRJ33GvMpVC8+fPWurSZnap3HLkhiMaaUDB/NQomZh1uMYIlyjQz4WC
	 vxJQ+cyDWv3K98wn2Z88nPAUMW4fraGtLKOUoeZdPVrdNtZsGKeVnbm8v4mpEWxTx5YKy
	 Iw3smYAgF83I80jmSRutrJA+ZVx8/HXrj9VGaJfpODWxMK8CXsPPj+0uadWpSCLDL9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cjtZxWB9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301E1606A6A2
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 21:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cjtZxWB9
Received: from localhost (localhost [127.0.0.1])
	by smtp2.osuosl.org (Postfix) with ESMTP id D747B4029F
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 21:26:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -2.05
X-Spam-Level:
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Efi0CTlR5NQs for <virtualization@lists.linux-foundation.org>;
 Wed, 30 Dec 2026 21:26:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 46E6A4005B
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798665965;
	b=KVsCzBz+zorS6dpAUe0xLiJwVZ5OwbYyqn7/rbxtGNfBqXWYcdUL1lt2ZRNYB4wu06EL
	 ZybHodU5gTgxOLENIAoCTthFKL4tSPpDLyIb5VSxCswl8abHDApmm1N4wnP+qLIzd8dDp
	 F9w64B/upp/hnu+flXwOH9wmKFNAz1Z+QbO292RUXrJFpLlourFsy22TF2yT/DqUC+jA5
	 svIbUbDB9e8/3x2ImBD7Fl3vLYMIkrNVtmb07UVOt7/nbxh5z7qXyAnPeGDKgHBWlq9wI
	 SRd8XNm4NRdPtNvBujOVCsR3gUPnIRGgUZUEZK+U1x5RR2fVsJVTN1meHmFNo08jrUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798665965;
	h=Received-SPF:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
	b=amidAnIkAmV2+XxAK15TzYeE9w2Hb+83sY3TDhYNs46E8CYyd3T1U0o7OSinrUcq2vYE
	 6pbURbakMWUtVKofYPilFjuasqp3IAZqqr1lf4Ew+g9TjORaAn18zap9S6MnbdiCqK6OE
	 U2H3M8T6nj4qN7n/szLVM/Ks4FhEk+7mpn3rqmAYpaXhf7gtiSPM3KwdfPfWTjVx5FN+O
	 nPnX20470zwDCTRctHXadsdlwxr1XGIIfRQTH8OnVQ3huqIzTm9miqHBt/HsS3fEVZOXE
	 XssTMPCS65+WkRpfK20k/pnQLvhktXBFWMQT/mRnGBph0u4bDx5w4aNefnKqsfbD8Cw==
ARC-Authentication-Results: i=1; smtp2.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cjtZxWB9;
	arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=mst@redhat.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp2.osuosl.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cjtZxWB9
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by smtp2.osuosl.org (Postfix) with ESMTPS id 46E6A4005B
	for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 21:26:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798665961;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
	b=cjtZxWB9aIUs9K7Zd52LfU6BXBsJvlSecHrd2jjFnNOBUU/h7r7PPBIOUUtGLabDea5+/K
	fy/o7ENPHR7yWnoFalAlJavFY3SAMgmrm9W7/+fNebFR3Y4hCNDA7qfPtaTFqhxzOsUe6C
	gd74IxGZDaVj5eOg1kI2lvfTQo7KoT4=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-678-BzoxUonoPgGv6b9exTa4pA-1; Wed, 30 Dec 2026 21:25:59 +0000
X-MC-Unique: BzoxUonoPgGv6b9exTa4pA-1
X-Mimecast-MFC-AGG-ID: BzoxUonoPgGv6b9exTa4pA_1798665959
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4effafc7e82so5078986f8f.0
        for <virtualization@lists.linux-foundation.org>; Wed, 30 Dec 2026 13:25:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798665958; x=1799270758;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p2TkXMHxrmtOM8UUuUQEBz7C+3ftTZRewgI+O91UeWk=;
        b=bkalwN/fv+Ge2X1XhitKEDg2wkAYDLoAiNhNw0HDCTSJDFm7mFd5bbY9aIGZuYGjEO
         8Gb10NwcvCPyrK73tGCOR1oKOrrV8R2LfMT61hV5iJzOru+WteQ/gcARZJ/bDCTUSbAS
         qyJzG2HujRBb5UxEl545LxDQBIIHIexn9IZ6b+xuUMDz/1/p2QNwMuNunE6q2QFO3+qe
         Zp5XWsgSSP3JuPYO35apTuEgziqUu+P1Lscp5758QbMMk0kTLbBwuK4dkfOL/t5iKjog
         xyymX+FDo5EMs4c4oRHwIOuHvQ2MbicsTiwTinFCOG5gDlmfzKOeBtH7gwEDH/a0YSXp
         eYQA==
X-Forwarded-Encrypted: i=1; AL+hErGl6QYxUBjoBdUwcWjLUIf2OlcKuPkJBxoDZ4bmkjUzommJvIZSyVO3hi7asWJEDWNrbN1g/H6WsA3IfW1UKA==@lists.linux-foundation.org
X-Gm-Message-State: AB4q+uFnQTbDoGDySYbsTpcB9d3G03TPJtSWavalK95sS0VJQsISm6PP
	zI3xmrlL33fqXWHmg92jhW1EG+Q19YFutJbuDcTCAKOOrl13b1m4e+vFlzyFBHDsDnfwEt7ZQNM
	MmBv/kkkDXTGNlI2g0/qW8G9MimCdG2FFQ2FeeBE8pK96HsCxvfx6qY5NQvZUIn0imynCAKamO1
	pwFq0pSuU=
X-Gm-Gg: AZFdTZc/ISI1sCaK19ioZJ1f2huauc2titjFeTqLiCjmzp39FBJz5BbBWGtS6KuVuHB
	dGocbaeahdatmALQy24PP2WvWoCNDJY5pTP/1s0H44YSqYIxmN6oxhEx2dfI0TmnbwqsdpmhK96
	uiRgHESXtIdDt37RW50rG9aOjxnwNqBLaMFyHw3maqO9qUA1IbjnV646+aRukWCBhn+qKGGhIR5
	d+u/wIqB4Y65rDbv52wQdgQ2Il8vKjLrlICejkQO4x6nXciipYObfbBGOuQpfBZgL0GlZIcUAum
	Kzk0qHdSLgG+2Ag3UV/a03XHnWqFbrkgamWDM1RlB+w6cFfoeEzjCWcUVurfYjxBoAnMlITeGoc
	CzpxzYzjFCTMrfXyvEvFAii7YIKbEWtkg2a9UQVxaYuY5SC+IWC8t
X-Received: by 2002:a05:6000:2282:b0:4f1:4976:4373 with SMTP id ffacd0b85a97d-4f14976445amr32169879f8f.11.1798665958589;
        Wed, 30 Dec 2026 13:25:58 -0800 (PST)
X-Received: by 2002:a05:6000:2282:b0:4f1:4976:4373 with SMTP id ffacd0b85a97d-4f14976445amr32169863f8f.11.1798665958083;
        Wed, 30 Dec 2026 13:25:58 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f17bf8cbf0sm7425067f8f.57.2026.12.30.13.25.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:25:56 -0800 (PST)
Date: Wed, 30 Dec 2026 16:25:52 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: Re: [GIT PULL] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230162519-mutt-send-email-mst@kernel.org>
References: <20261230094131-mutt-send-email-mst@kernel.org>
 <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAHk-=whqmn=Ogk5aX=SP=1j_OQS4Tgs91JYwksvPBwY71dwHqw@mail.gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vy7QXWZS3-VSBuXI47RBSu301hVMLHgrYcaBIozexNw_1798665959
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 30, 2026 at 10:09:00AM -0800, Linus Torvalds wrote:
> On Wed, 30 Dec 2026 at 06:41, Michael S. Tsirkin <mst@redhat.com> wrote:
> >
> > We now correctly account the vhost kernel memory allocations to memcg,
> > which is the right thing to do, but of course there's always a
> > small risk of some misconfigured userspace somewhere breaking.
> 
> So this merge window I've been doing LLM checks of all the pull
> requests (ok, so some of them admittedly got more checking than
> others, but they all got "some" checking).
> 
> And that check actually says that this
> 
> > Tao Cui (1):
> >       vhost: account the per-device kernel allocations to memcg
> 
> is misleading or incorrect.
> 
> The commit changes drivers/vhost/{scsi,vdpa}.c but the message talks
> about vhost-net and vhost-vsock too.
> 
> Following the message-id in that commit, the original patch actually
> *did* change those other cases, but this commit only does scsi/vdpa.
> 
> I've merged this locally, but I'll hold off on pushing it out for a
> while in case you have a quick fix if it was a mistake.
> 
>                   Linus

Thanks, let me check what happened here.

