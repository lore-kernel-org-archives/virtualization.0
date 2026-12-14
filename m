Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283540;
	b=pjhk/qdnpartOiJkGOorVraCndXu9vWLD9scZF23Wbg4eo2TIVU30yagekgVosLhg48w
	 TZhDH6k7fvSpJBfINQW9OnZDpYjn1eMZTlwXq90VBDWJ8i6Z2QKV/FWSbizc1RjyVSs/v
	 2MUWhnv7UQP5RAAYoK2zWXeuejYDLIDhSMcKt+4bWsNhM9rLKSX9moJ144aG4JSen8zjl
	 oUzKbTPDxHLKZXRxm3+UuhpSh8cqm3Vaw7VjJQSDqdqf1722TvlBnYUz49mJcrKaK9+1Z
	 +V273IiMvAfFfQZHGzFo/IkbhBx5neSbuA9edJ9BB2/jWm3WQ+9AmTG9LELzG6ogV8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283540;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=9LDrxtiiCIHDgiHxLXWq3hfbiCtUGUfKBLICsCS+BI0=;
	b=s/1G7vkeYpdhrxoLagrcZvxUKC/lpNZ6w8PWlNskT2ZcxB29l8BkpygDzMj/SFQLicWA
	 nNXcNMNop9qbV+wnboDVDK38eDgQW9BcTRwL1e7q55ksHQSJIzVqwAXdcSf46p//0sEfm
	 6l55Iv/fcsCaZyvYDP/qcoGPuTqrB6JtIBvzJjXtW/BbzudhsXoOUyw4oJn7mkdGQDqil
	 TG+AkorXTFi7nISypRZnfp3mRZKRGL5UvtSjZam1m2vIo1QS8pDlj4NqpgmuXw0K64Ktp
	 hpXl6q0K6zcWKWLkjffYIECT2yQ+CBGJ0SswoSzLf3Y0RFS132a7Br0vPqDIY3c0kjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QW3dm8WB;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85326606A327
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 21:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85326606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QW3dm8WB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797283538;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9LDrxtiiCIHDgiHxLXWq3hfbiCtUGUfKBLICsCS+BI0=;
	b=QW3dm8WBXeddGs4cgKREFdIffyiYSdFwCaepywrcnf2lE0D0vch2rgynmHS79Bi7uJpr22
	wdn8EtRrnS1XzMyhI7h3enbKbM4ckNM448VmbIvOniK+gTGOu0OXH1iE167kidYa4ge+N3
	wVv/n2+u1H/UUDMH2IuXXIJFGfgauJw=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-614-nUek1LThMzu_gb1TTJleLQ-1; Mon, 14 Dec 2026 21:25:36 +0000
X-MC-Unique: nUek1LThMzu_gb1TTJleLQ-1
X-Mimecast-MFC-AGG-ID: nUek1LThMzu_gb1TTJleLQ_1797283535
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so888525e9.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 13:25:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283535; x=1797888335;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9LDrxtiiCIHDgiHxLXWq3hfbiCtUGUfKBLICsCS+BI0=;
        b=acfhsozMmaSZ1nBaE050bYZ121IIGd2TlmtCwkjgCsZfHQwvzZ9wMCQuGh/uVnHtpZ
         XBJOXKaeL57yyihzIkUV6pT1VC1RMdU9lIEkPVZqdffE8lxMuLAbaiH6TUBfRAxvLceQ
         6cJpzLItaIlTNswixBcs39ZP3cWKkWoBsDkjXnHzlfxamPaUQH7OsxjFaMOP4an+z2yF
         zxlL93wzyckFMekUEe4DeDQTPCtgC94KaLuvDLHSqxML8YrpQOBibqSabaYhh2gu96lO
         2Uhg8++TZksFMJCOSii2NWfTl5msAFrmCEizZPpXVF/zyDnj/6SBYxouDO8n3AHJpw6z
         f25Q==
X-Forwarded-Encrypted: i=1; AL+hErHYIbFT5ojtgfcO2PcEEEl1O1+0I/s5RS/+TV7AWt+Y0nxy/0aadAsrMK78cVZNt+MkA9wStXke/ZyzrzJ3fQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF3h3C7IiBhxxYt/kUcIjqRhcw6RsVKRugaw7Q/oe0ud5jzHywX
	6TNv9CwgTbzpztKVnZQH2KRMS++q7i5RV2n+9Q7RGAOmFlARxeCUyKIMm/Zwb3xk3JdpQ0NwRRr
	6csRBVY16xBvnIRHnjsymm9yGB8dP/duQXB/z2Igw471bbACVNs/cz7zpusWl384a4PzQ
X-Gm-Gg: AZFdTZeJxn0QWN+aB3EFfKL77QhRlrdv/U2HHI5EqT+hXA2kbukHuVSh95v8C2tppAv
	e5kveCmmBX3LF7xAeQ5MA528sWaUxn1fYkmY2xXJuhraB7em7iWuGTm4qyL9vV9cKTw20wh4go+
	R7sJu8fz5NIiD8mm32JZ3TYKA44Ju1VXIAGlBsg3B6/8QgpEDblCafySFKt6IiNXq/ziLPk1GYj
	CsqyumUWe9n9vrjEPn+8WHYiQSKdzYyr21c09h/y89ZyfuoOrZTlMATZhM4oLoAalryxb5JoMSV
	0/Ln9+etULILTlNrSBDOo8U8+J1Xc6ed0BkWhRz7F4gOQps6+4eI1AIg2MzjcPvLudO1FuPiHU7
	bTg3SOFZmfG9zW6sU/Ve1bvXHwJeSuSj3DaMzQkdkJw==
X-Received: by 2002:a05:6000:4381:b0:4a9:dcdb:2e11 with SMTP id ffacd0b85a97d-4e55a212899mr13041660f8f.41.1797283535218;
        Mon, 14 Dec 2026 13:25:35 -0800 (PST)
X-Received: by 2002:a05:6000:4381:b0:4a9:dcdb:2e11 with SMTP id ffacd0b85a97d-4e55a212899mr13041612f8f.41.1797283534661;
        Mon, 14 Dec 2026 13:25:34 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90487d2b9sm498963f8f.52.2026.12.14.13.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:25:34 -0800 (PST)
Date: Mon, 14 Dec 2026 16:25:31 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Stjepan Poljak <stjepan.poljak@gmail.com>
Cc: JiaJia <physicalmtea@gmail.com>, Amit Shah <amit@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virtio: console: fix use-after-free after failed restore
Message-ID: <20261214162436-mutt-send-email-mst@kernel.org>
References: <20260416233753.134082-1-physicalmtea@gmail.com>
 <20261209094722-mutt-send-email-mst@kernel.org>
 <20261214203840.863456-1-stjepan.poljak@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261214203840.863456-1-stjepan.poljak@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 6FxxoBXQhO6mBm6HmED2uUdW0WIl45A39yvEkVr-HLQ_1797283535
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 14, 2026 at 09:38:39PM +0100, Stjepan Poljak wrote:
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
> 	if (!port->guest_connected || !port->out_vq)
> 		return -ENODEV;
> 
> and both the write and splice paths call it. The only reason
> splice_write still needs its own
> 
> 	if (!port->portdev || !port->out_vq)
> 		return -ENODEV;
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


OK that's more serious to justify the complexity.
Let's see what Jia Jia comes up with, though.

And can you confirm the patch fixes all the cases you saw?

-- 
MST
