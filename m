Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797303749;
	b=B3hAPsFh3Q5GAU1/rd0nOfuv4TAPFdP5ju8s5k6PY4izcGrgW5cO0kS+FYgWDMg9Jrdt
	 d0POeRPsJh2ecVj7E7nAqM5TANLEyaZJvy73BzA9oSzBvJcWlmymQW5oKJH7klNI97ac1
	 zVfxdMiR202frHBEp33L1Cj6/VbKXbD2xtsL93axo8dtv2Q1slK1qtTmosd8pxsys77ay
	 Kva8qbZwJDZwd6uCFLn7DvR9po2X7dQdIIseCFLhHlID6rXiry2QuVNGncqVxJhXxP2zg
	 YsWC5VFzn2G2XXq44HIYMIR+YRba/VPfEDY1sdF53AALxYFNPqhoEACwQxP3wFQ0+8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+pOZ+fIUKIkL3lIl5pc7LXi1IO4huQMpgo+KzDIVpNQ=;
	b=Jm6CErqEmzLj1JUXCc95XtmsjCPOT+rYEZvtUpBs9aYNn/4YFrqsWKx/BxYd6hXz5Udb
	 2z70+aicoPW18A5IgAZ0RbREKD3ht4RNgACEtXW3tj9J4JfMMuM6U47qijwfK3ptxIlhR
	 3lqeZs9dsgm02In2pGa1y7sGR5H6eOnSEenQq0jiqGGMAPjGgR0iX6CKOQVCsJEyiBlSh
	 RVi9FEJnpdVV1dfQHOP2fDKNaiOmX/ULslq+YY+RubmqJsWSrXxmoEMu5cITfgi+c23yb
	 bY71fVnDHdCsWVh2iROaD+zZuBdza44MKOYwSHIiGopKayVcfOu4Wonxe8MWqVh3ffg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzfnVsVK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E72606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzfnVsVK
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c91e29ebaso37700585a.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 19:02:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797303748; cv=none;
        d=google.com; s=arc-20260327;
        b=PElWp2CBD/b0h5x1rh+FdHa23Iqd2UdbURCpe5LFDHPTW4rAWkV1QmB/qieqTiShLk
         kkACuK4VJPluLndhn2M7shaZHEcFvlGGqVmtOzjFbgOLFNxaCmVF2eV8gXBM7kPRhudE
         EDEwvwIOFM3Xcg49E40OR9M2No76FnQd7OYwxyzHUiftlwv9/E446BLwUN9BQECR8N4q
         O+7K3Bsj1t9AaKzbVbwvvzYgdRZEue0hAlHtWW068tRqVW/3fD2+K6cUap1jNa/VpCPd
         l2Gu49IbtSxoS/6pbS9HFDWsFn86dUZoVjCSRv0PYgmPcVmEkl0q8EwUy5JqzOnBsiHJ
         umJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+pOZ+fIUKIkL3lIl5pc7LXi1IO4huQMpgo+KzDIVpNQ=;
        fh=xEHKpc310YZ9uqt9LwfRdsfqkK4VsQlwL//x6aiqLIY=;
        b=qKrO6yKJDDY4CoMOnpEg25V1d/MrNL2VdXqhOzEJbz/+zHT9MjJPOGBhnH3Znkl5a8
         NGH4DEzDIfnuuOxgYVYZBVQHwnxAOleZtDXxZVS0hycOIqldBz7FHY+X7nmXgJvwLXe2
         8g/72r/vdKhWgHjKjnkGAnEOJSJnRdl1S47oeXsDhS6qkFOn/d9GoEIAkdYtrb5CdAWr
         7axsJwrK/HdwOZxhcuuUpC7QmhoWpcdz9m/EWvB1x3ZN4ZX+lCpXdt69jM99s5vOWzQS
         KONRVwnQeu9w4W/caBXmsnFr/YElxd+ksrX9E3wK9Kwoy1kQjZRH57S7qIx+17t0mocn
         sG5Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797303748; x=1797908548; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+pOZ+fIUKIkL3lIl5pc7LXi1IO4huQMpgo+KzDIVpNQ=;
        b=FzfnVsVK5cAcK+jmkt91UAzURAP+GNkGLlHwqPrsGtdHsEhjTThp9Ys+mDrJXmtZs1
         6wqwwvAy/xPpVnfQMShUxtqU1uhDYrmEAqVJl3Xscsl0VuezVTfHD1GhYkApaEOcnpmD
         L8Za5NCUKzjHvxtvfRYficQNbg8ikpDthSGa1837r0LmKkfA7FpgZYKONL1cijVeILi3
         uQWPqajEOgJJsXzwQRMnpf6K68rnwRaoZC7T6eL4IhFmqzArYqoByl2g6VyTZX8FI7rG
         m3ljc6dF+8LcpK1oCCb4AP9gRcdrtE6IudwxRxnF/AzOmDmK6gW3wuuHg2JCb6S7J8aD
         Cx7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303748; x=1797908548;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+pOZ+fIUKIkL3lIl5pc7LXi1IO4huQMpgo+KzDIVpNQ=;
        b=InWVbs4CxzZiWE0TLzl04KZgn35eEW+YB4X/H6/5pBl9GyrEKj2F2lZ2vmRSBGANBs
         SBR3tYri3Uc1T0qZByv19U7WGbvuPePxMlHLF/6IkgOU8GjHqhB5Pjprt0WfnabfvK0w
         wxnm8VaGGKymS0jTg7XKR/6fqY6Ts0RtKh+zRFGYDnIKrwisc0C0N2O3yxn2gYqe4UFW
         eAGVEx8PzzHlSoRchhY2XCkqggcYnXWg7bIbyfUz/PEt1HeETPp6IrvUrIovL3xqlRo/
         S1b8qTaG4Z526gzuraReThGKxzQ871VLTrRsBTgpFgAIgzK21vpS16+dhkpe3h1UGF38
         Kvzw==
X-Forwarded-Encrypted: i=1; AL+hErFaan0jd6NOK6K5HH8a+VPD8WVBYXkQrRQ/qtpJqSs7SZ56kdQqzJyaadKeVM/Tgy/os6h8pWM8i6ccRYPSNg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/yBlG7UXRk0F9xMCoBBCq+NwChyAXavYfQP4g2+/eSpuXFc4ru
	YSCgaFqyWZWKmBsU+O9eMrBXXyfwWUTMA9ORj82RB4AxHDnEXayMEpAybuldKAZRsibVb7YAA23
	Hn/zj6RtTXgLY6/1guXWhHIRTl4MLS+M=
X-Gm-Gg: AZFdTZedDdeq5yeOqGm1peMtMS+nbff1tT5tFc+N76brZ4xzybZom0CpqeW5Gl9F99Z
	sg/3/w4xF7wl5mIu7hcuvBHpg9Dk45e+sAJb60qf/iwsDUE8D3HwQMB+kZsglQgf2YxcKswhhTb
	YCEUgmt/nLyMIpT50l4rewpBQ6n+qkAwboSrmHXexDniQuYoZzxLJDTR4wI0UIg6m3L6wi6IFVG
	gAxWAyrQuF95q09ygoTrvWdIGolDcOsW4woL6zega6ayCqxH0dO2TjWzCDCQa20CuvZu+fcm0Vg
	wDMKP0mC9r8DK6gZ44U1rit9qWtepqhculDiNey6m4vDUcTUmFuZzvCskiNkczp+1bjAbDNXwoS
	cZcE+jPrAT7FyEwFarF8vqZy6NbiyFCxSfS6PhefeK5fTBQ/2yZ48QYo1kg==
X-Received: by 2002:a05:620a:2890:b0:94a:a962:df8a with SMTP id
 af79cd13be357-94b0038ea73mr1669331385a.60.1797303747518; Mon, 14 Dec 2026
 19:02:27 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260416233753.134082-1-physicalmtea@gmail.com>
 <20261209094722-mutt-send-email-mst@kernel.org> <20261214203840.863456-1-stjepan.poljak@gmail.com>
In-Reply-To: <20261214203840.863456-1-stjepan.poljak@gmail.com>
From: Jia Jia <physicalmtea@gmail.com>
Date: Tue, 15 Dec 2026 11:01:50 +0800
X-Gm-Features: Aa3M54pqeT3hMm3PeDNggDTLe_8Un_fbXRaickLMP-ZbTxjIulXQn1bzYVhdk40
Message-ID: <CAJwVaML6c1aanqCu2Ww7h5sbBn1FZ4Ohs-D0RAc+m0HFNjX2Mg@mail.gmail.com>
Subject: Re: [PATCH] virtio: console: fix use-after-free after failed restore
To: Stjepan Poljak <stjepan.poljak@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Amit Shah <amit@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> On Tue, Dec 09, 2026 at 09:47:55AM -0500, Michael S. Tsirkin wrote:
> > Seems way too intrusive. No simpler way to handle this?
>
> FWIW the same stale port->out_vq is reachable from a simpler trigger
> than a failed restore, with no fault injection: unbind virtio_console
> (or hot-unplug the device) while a port fd is held open, then splice()
> to that fd. virtcons_remove() -> remove_vqs() frees the vqs; the open
> fd keeps struct port alive through its kref, but port->out_vq is left
> dangling, and port_fops_splice_write() dereferences it in
> is_rproc_serial(port->out_vq->vdev).
>

Thanks for the pointer and the detailed review, Stjepan. I'll try to
reproduce the unbind + splice() case as well.

> KASAN, v7.4-rc1, x86-64, CONFIG_REMOTEPROC=y (without it
> is_rproc_serial() short-circuits before the deref). The reproducer
> opens a port, unbinds the driver with the fd held open, then splices
> to it:
>
>   BUG: KASAN: slab-use-after-free in port_fops_splice_write+0x431/0x480
>   Read of size 8 at addr ffff8880028c8220 by task repro/70
>
>   Call Trace:
>    port_fops_splice_write+0x431/0x480
>    do_splice+0x8b8/0x1e90
>    __x64_sys_splice+0x146/0x200
>    do_syscall_64+0xda/0x4b0
>
>   Allocated by task 1:
>    __vring_new_virtqueue_split ... setup_vq ... init_vqs
>    virtcons_probe
>
>   Freed by task 70:
>    kfree ... vp_del_vqs ... remove_vqs
>    virtcons_remove
>    virtio_dev_remove
>    device_release_driver_internal
>    unbind_store
>
> remove_vqs() is the common teardown for both your restore path
> (virtcons_freeze -> remove_vqs) and this unplug path (virtcons_remove
> -> remove_vqs), so nulling the vq pointers there, as you do, covers
> this case too.
>
> On "simpler": you have already made wait_port_writable() the gate, with
>
>         if (!port->guest_connected || !port->out_vq)
>                 return -ENODEV;
>
> and both the write and splice paths call it. The only reason
> splice_write still needs its own
>
>         if (!port->portdev || !port->out_vq)
>                 return -ENODEV;
>
> is that it dereferences port->out_vq in is_rproc_serial() at the top of
> the function, before it calls wait_port_writable(). Moving that
> is_rproc_serial() check down to after wait_port_writable() -- where the
> write path already sits -- makes the dedicated splice guard redundant,
> and it can go.
>
> That is just the one guard, though. splice_write is the only caller
> that touches a queue before calling wait_port_writable(); the read,
> control and hvc-console paths don't go through it.
>
> Conversely, one part of the nulling earns its keep beyond guarding
> reads: NULLing portdev->in_vqs/out_vqs also closes a latent
> double-free. On a failed restore init_vqs() frees those arrays in its
> error path, and a later unbind frees them again in remove_vqs();
> today neither path clears the pointer, so the second kfree() is a
> double-free.
>
> Having reviewed the whole patch in detail, my own view is that this
> breadth is necessary rather than excessive: it is one fix against a
> wide, staged teardown surface, not several changes bundled, so I would
> not hold it up as too intrusive. Also, any attempt to simplify, like by
> using a single flag, simply ended up being more complicated.
>
> I can post the full reproducer (a ~40-line program + initramfs) and
> test whatever shape you settle on.
>
> Thanks,
> Stjepan
