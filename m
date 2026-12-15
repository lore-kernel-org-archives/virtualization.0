Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797305665;
	b=IJAjzhZM9GvV71cnEUEzMuf9qjIQd2wfTedr9IzF2CgABJ8X/wRzsvDdQWX75C+sPMbK
	 TVKFctZ7HqlpYlRFQZa/esTB+aKTEyYkPVHXqG8X8opdtUDGSqmYZ5fsdXyBbwLK4hYpO
	 WOybEzNli80aa36//gdFP/IKfRKEfbNM97ePPSuYL1hJnTdV+APPEgeZwNxulVWnTsuz+
	 MTo/iWMW5DjDc6DBKfPBslK5aqD90jiZPr8zKyVHJ5mZoLNGp9U1pkF92pfKJJXROVCij
	 uMNhLsGMeJHys9R+aNCO79YpOH7hMSh06ojbssaC8xU4vSZSqlBqZ4iwK8KtafBHBsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0go0St9XL0kkq7v0BOzhYX6e7cSFMCdMdLQ9p8qilAc=;
	b=W+Ivmtd3aSI5cCpzvsdN/EYimkJoIxBq1Wh7dY80i0mPf+kQ2KaXQjKOE7hX/AknjCsA
	 SNBBmjVT5A6bWezuTq9Y5B4KmVOjapsEfwptnxktznD0SBKBYB0ilKZt22Gv7aRtGXB57
	 AeLEEIrilP+UklMvGG+XAbq9O2922y5A8T02uCOd/C0+yZmzPzUfB7Py44zuOoq12FPlE
	 0uba7uIVdcE23wkXdt8QvWFHYpgMkMm4ob7fnVUyzLALhcj1leFkoGiaUQdQVvfGjyoOt
	 E81VpSrNpLrruo9UK88t6JptAU6eXNLpB8YlfXLnYG0QgFCYWf2Ysxi27nMyQWA7/mQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTzlkH3r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B1C606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 03:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88B1C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iTzlkH3r
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94965745d92so29927985a.2
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 19:34:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797305664; cv=none;
        d=google.com; s=arc-20260327;
        b=ckL9RELNe2VjCjJZ2/GnRL7oYz7SLXfAoJlUgcZv9OxCX3M1KKMgc8f1Mkp6xKHNQ+
         HbdA1PE+9ow4Hmhfd+Q+Fj+iIdUjui1rXKFuQtgZcN43O8+utuaWHFW/pYfseGxjamo7
         dFv+VQ/m11cdOkdjvWcoBynviUZBumeelDSp3mPKCF4dcDFJboNvZx3OoY0cnyB1+Da5
         53Y9uNR9WStNJUWlvALtnFw63aiAd9ty673DOQa5zAIMbp5txSrd6sOE17TTpIV/rT8X
         IAveN9EE5N4hinndlLcDVHdJu8u1BlVijzljIAdSulEyQlUtKO1Dbp8sbLzQlgyfgwZ+
         q7VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0go0St9XL0kkq7v0BOzhYX6e7cSFMCdMdLQ9p8qilAc=;
        fh=CI72gLbXz6pvxxZzvlu5FcwPNE7pcKPBsaJf8tkZnCk=;
        b=hNdO/rmb882O6/pho/FWrHEYxMYYExmkVL/HZdUwxbPU7t2iMQ7RGA1uImH0X9BT6L
         qt9zzgAFfx6BJ8Wim/hcS6axHGiKiEgQyk4Zw0mYhFRq1q/zEivJUHeqiNOAY45mrS2x
         XkCDnMw/m4/swk3jKX+Y6dHBKJjOIE357pXU5QKGMLA8g2W9zTQ6zYmRTECSLoFXu6fD
         q71CWVZpCvphWuHvYJCmHEl9k16pHAMHu21Cr1S2AVswTU6sgvo1J/qNsC4HvtUU+tLE
         dsrFUXbHllqqrZQDYVfrtNHhcZLHc1X5p/WCzdUAm82gxVy9MRorEqgdTt7na20kjmiF
         wnjg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797305664; x=1797910464; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0go0St9XL0kkq7v0BOzhYX6e7cSFMCdMdLQ9p8qilAc=;
        b=iTzlkH3rtyvaxiqFyEIR+oEaakrwnn0TIoctSYMnSuB3PHwjtUro6FZ7Hi3eNvceji
         ZmBQynN/teScHs+cDeM8BJh8bhKrxEp7AXf30fUnVjbqDDiziNXwHNMEmrkiiA6WCrtG
         w+jspwTfOf023q+yDhh18kx7ax549SMbB2OAIhLYMMJ6AD1KJf3fE+6C1d9VJRVgpIDI
         1D8L02zyK26Yk6gL4fFsF/qsDC5kvUWgvtFoztET+1kxy/A5IZcVdTt5YfPBOLHvvTAQ
         h1ujhx7+9HPHFpNQFHXB6np4dor3YQMdi3ql7WLFeXegms+WKCs+lhhvzFy+SgpqjUhy
         RS2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305664; x=1797910464;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0go0St9XL0kkq7v0BOzhYX6e7cSFMCdMdLQ9p8qilAc=;
        b=LZAcEGTB5dLe7qVbgxDsxq3KlDtJYpNaRbMetrhu5MIL7gaK9sE2kYKsTySSYfioWE
         gx4oql4o4bfRmrocb6D9hBQ85JxwrsYR0M9PtcO9HAZWo/96bi75j9DcP+BJgZcnsxb0
         heYqMQAsvxEcgC6kw1FE1WjEzVIt8sKvj+JSTXnbYqOuOrlwbaiu8e1dYuJupvSKHLeK
         TgIM37bTt5eUZ7flnTSnHY5NvMKv3VxBxfegiwqETS6+BZWMA7uWkA6E43dYiL44Ofiv
         VtV3z0zV6zXWUfluyD3uMn/0XZ/2Bq3gv383xLByY4QYVbCQbU8IdfdyTfORkoMELKPo
         pzJA==
X-Forwarded-Encrypted: i=1; AL+hErENk5cBpJaxy36H0q86o07NksnARvqfR+9+oKYtUrZlV0E6bIne127bFHr+RUXI8nPM/w6KNivlBo8sdoVs3A==@lists.linux.dev
X-Gm-Message-State: APuU4Z9lD07yoHtGzzf3Bu7SrjXk6V59buQgzJkzMUP7Ri4pDuQBDlVR
	SO5/811GgmZduI0iDTzfsTiLE8rViEuAvSZ5kmjU9j74l4oUqkRfRIgxfTCGDmZwakuBdm9NcL1
	ILXVyVPyOTut/kFoBi/NKCM2dF2bDTuw=
X-Gm-Gg: AZFdTZdn3Rjib9OuxeQJMv+UOXGSvO2Op5yIge7y2FrhimIPemTNpAkLVSV2Mi6wDsx
	KW6LTQyJiDl48tKPkzWdTLUudpfMf+cPQNXQn71RuYoNPCtEXgSb133gnNxFQwKScXo+eoFq+f4
	mjufLH6JFm/pIs93SMydXOwQy8Tlv6BHDh6Ddb8AKBdPi3/crE63WrIOhvCAbi6mFWVohlRTE7S
	yxozCHac8+LA6YhdhUcXmHv1Y3wiQLbncFHYlnsva1xlIYMuhd53e5oKm7p3v+CxVsXKrc4NKC2
	VYClpz16nrvj8UlePEflZqGs0tNZO9gRWEc4F0EgbpePFJacq4OOoqB75ZwOSKTluchuZ0TdwRm
	BdV/XGRuF0GT+PGL6iqXYFW8Vpzvc9UrCNWl9
X-Received: by 2002:a05:620a:2415:20b0:94c:9f1a:ccce with SMTP id
 af79cd13be357-94caea82b6cmr117130085a.48.1797305663521; Mon, 14 Dec 2026
 19:34:23 -0800 (PST)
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
 <20261214162436-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261214162436-mutt-send-email-mst@kernel.org>
From: Jia Jia <physicalmtea@gmail.com>
Date: Tue, 15 Dec 2026 11:33:45 +0800
X-Gm-Features: Aa3M54qozIaeiBx5ImpamUMuhivUfynbZPJCrI1Q5tDFsni04yEGC2uTAwdjbT8
Message-ID: <CAJwVaMJk8krJSabevOb30ApiiHXFWswEVpHNSY2xXbUd_Rmm_g@mail.gmail.com>
Subject: Re: [PATCH] virtio: console: fix use-after-free after failed restore
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Stjepan Poljak <stjepan.poljak@gmail.com>, Amit Shah <amit@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> On Mon, Dec 14, 2026 at 09:38:39PM +0100, Stjepan Poljak wrote:
> > On Tue, Dec 09, 2026 at 09:47:55AM -0500, Michael S. Tsirkin wrote:
> > > Seems way too intrusive. No simpler way to handle this?
> >
> > FWIW the same stale port->out_vq is reachable from a simpler trigger
> > than a failed restore, with no fault injection: unbind virtio_console
> > (or hot-unplug the device) while a port fd is held open, then splice()
> > to that fd. virtcons_remove() -> remove_vqs() frees the vqs; the open
> > fd keeps struct port alive through its kref, but port->out_vq is left
> > dangling, and port_fops_splice_write() dereferences it in
> > is_rproc_serial(port->out_vq->vdev).
> >
> > KASAN, v7.4-rc1, x86-64, CONFIG_REMOTEPROC=y (without it
> > is_rproc_serial() short-circuits before the deref). The reproducer
> > opens a port, unbinds the driver with the fd held open, then splices
> > to it:
> >
> >   BUG: KASAN: slab-use-after-free in port_fops_splice_write+0x431/0x480
> >   Read of size 8 at addr ffff8880028c8220 by task repro/70
> >
> >   Call Trace:
> >    port_fops_splice_write+0x431/0x480
> >    do_splice+0x8b8/0x1e90
> >    __x64_sys_splice+0x146/0x200
> >    do_syscall_64+0xda/0x4b0
> >
> >   Allocated by task 1:
> >    __vring_new_virtqueue_split ... setup_vq ... init_vqs
> >    virtcons_probe
> >
> >   Freed by task 70:
> >    kfree ... vp_del_vqs ... remove_vqs
> >    virtcons_remove
> >    virtio_dev_remove
> >    device_release_driver_internal
> >    unbind_store
> >
> > remove_vqs() is the common teardown for both your restore path
> > (virtcons_freeze -> remove_vqs) and this unplug path (virtcons_remove
> > -> remove_vqs), so nulling the vq pointers there, as you do, covers
> > this case too.
> >
> > On "simpler": you have already made wait_port_writable() the gate, with
> >
> >       if (!port->guest_connected || !port->out_vq)
> >               return -ENODEV;
> >
> > and both the write and splice paths call it. The only reason
> > splice_write still needs its own
> >
> >       if (!port->portdev || !port->out_vq)
> >               return -ENODEV;
> >
> > is that it dereferences port->out_vq in is_rproc_serial() at the top of
> > the function, before it calls wait_port_writable(). Moving that
> > is_rproc_serial() check down to after wait_port_writable() -- where the
> > write path already sits -- makes the dedicated splice guard redundant,
> > and it can go.
> >
> > That is just the one guard, though. splice_write is the only caller
> > that touches a queue before calling wait_port_writable(); the read,
> > control and hvc-console paths don't go through it.
> >
> > Conversely, one part of the nulling earns its keep beyond guarding
> > reads: NULLing portdev->in_vqs/out_vqs also closes a latent
> > double-free. On a failed restore init_vqs() frees those arrays in its
> > error path, and a later unbind frees them again in remove_vqs();
> > today neither path clears the pointer, so the second kfree() is a
> > double-free.
> >
> > Having reviewed the whole patch in detail, my own view is that this
> > breadth is necessary rather than excessive: it is one fix against a
> > wide, staged teardown surface, not several changes bundled, so I would
> > not hold it up as too intrusive. Also, any attempt to simplify, like by
> > using a single flag, simply ended up being more complicated.
> >
> > I can post the full reproducer (a ~40-line program + initramfs) and
> > test whatever shape you settle on.
> >
> > Thanks,
> > Stjepan
>
>
> OK that's more serious to justify the complexity.
> Let's see what Jia Jia comes up with, though.
>

I posted v2 earlier, reusing the existing pm_freezing
state and dropping some checks from v1.

It may not be much simpler overall, and I can't
think of a better approach at the moment.

Thanks.

> And can you confirm the patch fixes all the cases you saw?
>
> --
> MST
