Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629077;
	b=GOpqf6ajQ/9HWuAiUbKkJApI9w9x6KT+29BmNtlmEzzIwZMv1cn0b5LUTZZDVnFEHp6X
	 Ob84O+ViR9L5ww1pQmoNpqNctZ71w6kxYIT6nSmfMkNqdrITRX78umk+8Hii/VhEo61Oe
	 vU9SaHHl6uwtq6jZLRrLLNLkd0CNgA8OOPPIOiWBu6HbBKkXTjYsciAbenpH+LMEAXgwc
	 sIgk/kHXNqGM5YzCOaYmOa8DPKlxgphbL60ULP7GIafWl9O/mGkrHpOL9aIcLYACs5zyv
	 DvocGP4zMPiDp+G5blQDl7jqOLAHWqXz8RdXZTjpg1pyNY/DTh/tYwBoq93yLDKeoMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
	b=m9Nxn4xDVIqfwr7kHpjmt9KSply8gX6/bLMMfP0ZSaSdCB/kMqxm8Z5QAsi9PKshoYvA
	 LHM+dsO5Ezz0XBREnuwOarDkAYM1QPrffnaqN6BenD6H3tdgm9/pIc36GtB2ybZQsapNb
	 njc/mppBxOgHbL4CbKxFTZ6720kxb2KGcEfEtbnGNyNllrMPG8UwXyEWFAG0iOtFDOGu+
	 iB4sJf29abK23ZWZPfoAbVuO4MJTMxk8dfNOId4+QeucrSl2qImTXuW36FVx0UG+RT1lx
	 JvmobxjviT1i5Ee/2ngdIe20Pfyh7ZSpp62efAifVFWP7e1RhNBJo34Fj9z4klYGvoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Jdgabpr8;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3277606A333
	for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 21:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3277606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Jdgabpr8
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2749692a12.3
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 13:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797629075; x=1798233875; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=Jdgabpr8cJwkPne2PyFQADTky6T5rdi4+OfpsPZZ++7TaghxKFMkh1GMJDQMoCc2B6
         QtetNBWiBV9lnpUBjzvStEMKdgkeju0FINcGsK5zxi9wtPw1XMX+CEno8Hs+0AO+w33l
         7eVtWC6tF+wekbtjyyrreHxppwuSFzUApPt+c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629075; x=1798233875;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+uyIiy1IX+2DG33GUha/vfIAtHZC6vAqOCYOd9ikqLU=;
        b=JinyEqMlndbRw+XbsQU5d6cm9EughebL4PZmrBmrbUREkbzA0DPTp8fLJxAqL2nqCZ
         ZC/HQD61yn1OH9ZgUzEBXVaguN/3A9HpQRc4GqJvdnfRWvqjrPBlRXtw0hb5o+yedoQM
         XLOL/9tTZpkCmxtoYMeOwn0J+icXNkJs+OBxcn36U5QH1dXGAuwTM1VNTUO1q0xrn8NL
         8d26FaI/pgmEWIBsXqOwQYmAO5zFSyJIkhJQ7Qe112avoefrXPCiyWTICrPfi+7RXSOE
         Lm8/cK2siWyzKBaHtgafTO04JPP5fciYNCPfQd71HmYTAuVJYrDnE1aPwyGtf0ruUauN
         +yuw==
X-Forwarded-Encrypted: i=1; AL+hErGxXxzbrKKjbQe3s93sKIlIXUmnxGPpqMwpNtbfS+8TNqAR8ueySTHncZ/nn+LLwjwKzHNUmeQZpen+omaiwQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHX7VpCWSTvEX2s+ka1c5uH/fxsHshxqlgfHhvxqIIwFWjioA0A
	GdlR9AYU8Qlfc+DIh+JsiLEXNLjDH0uxDD4IRDnlTmjlQADk2mU6H0UzMITCTTXb/dHZ22JbSmN
	GQJv6TrY=
X-Gm-Gg: AZFdTZcP13GCYqTmdCRyURbVcJbR4FonpM1ElKoZYzHNqK1DKb+c0OU2Z0okAHvJZ2s
	cxYGLl72CDoImzJ+JfXbABdQQ0RXVGUCThVyNAufQWc0x9zdYLD8l4jNdgGbFCqHl4NCOevfaT/
	NAwMctvFbYnyZ7wMvjHiCVH12yyVLwHLCCaThQbOjCgilQ/Du01uX1J2jj+HDOEO7EUTsFSKdzu
	zlnA8NjtRw3qjPAnLWCymiDFCJ+Mun668iniP9py/iNFmPC3ntyDwm0EPYX+I+exFRWSJ27zwKk
	abDbxpV23m0M6nL9QEAYIqkf71foUNka+/qCU80MKqt1jaKVCXPtHRynBAuZtuJJ9PQtlTbTy9t
	/13igBwp2aoVVVCj3IJMOv3+Rp412TcdQIMBOb66iAp7DCByFAwxF/8k6V58mNb8xROqRNFi5pd
	JSiNrUlWHmhRgYJ0PStS8ryFOmKExvvqjjslkQM29WD03Jk393OiCcROoWdF/axPN4Obdr3YNBx
	BuBm8L9Cnj7fwE30LU4Db756l+ZkrYPFeNNA4IqEaxNSSnysa0DMKcoZZnS85IVn73CKhtxLjDR
	wwBWSjw6NLXf02ZsY+NsiZM9xJxMKvfaWUt4KcDi+QvRHA1gM0+9cLx9tlF/6xFBWpMj1251b8W
	62phyaEbitzEb7oIZKB8LIsm1
X-Received: by 2002:a17:907:a287:b0:c56:8917:e372 with SMTP id a640c23a62f3a-c56bf43d0fbmr262486366b.3.1797629075269;
        Fri, 18 Dec 2026 13:24:35 -0800 (PST)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com. [209.85.218.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3db2sm289647966b.68.2026.12.18.13.24.33
        for <virtualization@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:24:34 -0800 (PST)
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c516a192844so356939766b.1
        for <virtualization@lists.linux.dev>; Fri, 18 Dec 2026 13:24:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHHenh3UTrcls5dSBVJBzVXqazdsl+Ks9rV6u9ZKRFcUpNG2hnDKsaTMz1Nrrslxolkdx5DXQkWyGNsbVa7OA==@lists.linux.dev
X-Received: by 2002:a17:907:6611:b0:c55:8f4d:238a with SMTP id
 a640c23a62f3a-c56bfb6d884mr301170766b.20.1797629073768; Fri, 18 Dec 2026
 13:24:33 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:24:16 -0800
X-Gmail-Original-Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
X-Gm-Features: Aa3M54oq-DiUr7NryTE_EqPtk81NjhyN9a2Qm-RbfbKQCzHEVkyxFz70_Zha22o
Message-ID: <CAHk-=whK4EJaJQ1KbJyA0XcqAaPSOL3K4brea-aaN5Cc=AXQrQ@mail.gmail.com>
Subject: Re: [PATCH RFC 00/83] pipe: don't sleep with the pipe locked
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	stable@vger.kernel.org, syzbot+1f49e6ed8370198296d4@syzkaller.appspotmail.com, 
	=?UTF-8?Q?Ahelenia_Ziemia=C5=84ska?= <nabijaczleweli@nabijaczleweli.xyz>, 
	Kir Kolyshkin <kolyshkin@gmail.com>, syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:19, Christian Brauner <brauner@kernel.org> wrote:
>
> But anyway, I'm really done burning my fingers on this and I think it's
> at least worth throwing it out there.

Me likey.

I noticed one small oddity, but even that was minimal. I obviously
like the pipe lock being a spinlock (as discussed earlier), and that
nicely cleans up the watch_queue side too.

So I'm all for this.

            Linus
