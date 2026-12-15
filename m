Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797303245;
	b=auR83rxLhOuGsCy1HYda2cJKzcoPz/vCC2/fSZb8vPT1z59sup0PPVZA/oQPYh2Ezqmp
	 t2rgEDVMe1GO3oASlXIujOQN6Fs4+kkR3hrUnZdx2OC3iv3cuMD8VD2hSNTCbuhGUEQb/
	 CPFJeD9hdzkx7xNM5vbJ4ogNU27El2Pejgp6as4Uw+6gJsbJ/Gry0YQ3eo1pKSI0+6krx
	 8zVuDyw+QeLcjRgLYaqz+fBl2FyhMHz4TCiUmjvEzVEF2KCXgLfriAL1KLOIa7a2EFiRg
	 8kDyCWWPOIC+iZfzruRr/EZCD03SLf6X1ujEUKePs+knn+U/bXwH2fx9dGl6gp1p/0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bs16EkJdx5YSmzXAaFajzaDXWueemHYjc8ay8iwV7Ok=;
	b=Roc6CNqdFSr+y58Ru1Wdy4JDP2jXn4FBU6d7TCJGdh9hMMMKbOVu4ghzUCIIr29dnn+u
	 gYs5k3Yr4mTTLIej7lTLgYegG1x8NP8Eq1iTkAdez8J6zvRFgLfrRXhfbn9Z0+sTI7SD0
	 PdhMfoalUE3kGX1FRWv96d4WSaRF9YhX1ItedgRfQgKgUyuoH3nG20EzBVBSksVZbHe+F
	 9DZFWKSdZ7A55jDBHamUu4ttC/p+ec0BCAX3/sFOWCG9pPrv/v1fVmstnxAvlujAvMDdn
	 K6wk6HlOi5nEm+WxnwsvrzcjeLg0k4L00XBGJwaHAulfUGZ/LqwxY5OX20loe/DRvSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LuSD9NuF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56ECF606A31F
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 02:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56ECF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LuSD9NuF
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94cae523e11so29397985a.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 18:54:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797303244; cv=none;
        d=google.com; s=arc-20260327;
        b=EHk1fEC2J0KjI9ALzgYQ3MkD4hbv0Pgxw1gdC/2+ypc1ngS6sCeLgQ4pjH0SW7KPdn
         5FcIUm21obVLQr6xKfiHfRJD9s85UF1TUTbJJvDoJUt3mlg8U8CQnmWuPUVVeZsRU9rs
         hUchJHIXeGfxovVhiFzJwWMBsJpsgQakLBP/xroPKicVuJFv1DRzVR87nVLx28uKb8BD
         hF/MYTp1kTzI72/MZlIVoiJcHRvGZ63t08l/8eMwldEsxxXLhrcfOyG6lh2dKQX9YF1D
         i88yivyCAB2olm7B8sg7R3W88/9n9MOF/2A1aVKm8PqNjKJ9EyX9uOhtO4ic/fY75+Xw
         Qg3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bs16EkJdx5YSmzXAaFajzaDXWueemHYjc8ay8iwV7Ok=;
        fh=l4Ospb9xCi0+JxDGkmW7H1QtuokPnwh776ynJf571gI=;
        b=WU9SE6bUX3wQvj43Rvfa98lDU/vejGEovNaj4vYt+nN+LVW11GRDZeHimlTPk43/34
         O4KAHrlD++13V494u/KQ0g92DaUiwP+KNf4JFKI+OATWS7faByXrpq0QR4FPknr47W30
         jg9dIA4rnX0jgILspc87HoqWumbVT+Yyd2Xo7/abjeayplQXWiZqpJP9DaaCqmMoJQ/r
         yOBTyR+PKCsRqb35TFd0a8/mWvS8utcjxojnB9chPsSq0QW78hIJajqF4wIK/WOpbpH5
         RYLNp7yYgE8/kZ9WQvPlMP213gSBnDAJFTjObIHSCxICj1S+sENOQ1C8jwjDVswqWZkE
         yyXA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797303244; x=1797908044; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bs16EkJdx5YSmzXAaFajzaDXWueemHYjc8ay8iwV7Ok=;
        b=LuSD9NuFz71yEGW/bjvl4Ds67vqlnVooUN+ssZPdPE+KnSR4JYUFJ4EJ5D+k1fcVe2
         L/+Zo5D6saEb0Q2fqpwHAzWBDrzkPe71jjLyCRKSbCpazlFBS4mtuauLy2zwrFp3MWf0
         nqraeD4+IkyNH4Hd+xuS6cU7p+Kg7ir/ZTCdCIrx2iRl0rkUdMEZ7KQGw33AB5+cxzxW
         +q7qfTsRfyRxchjSgSX0PiuEa/De08TDSc0+OR8mnGCNwv29Ew8C2NDxSwplMzZeUdDi
         gwK/9Szo4WP8StmoOH8uRl01LE5FirZz4s2uW4Z7ZPCQH2HDqOogFH5eDwfZA+clbGGj
         okMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303244; x=1797908044;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bs16EkJdx5YSmzXAaFajzaDXWueemHYjc8ay8iwV7Ok=;
        b=nfWiSGkujasHRYSQYPNIlpvyzzwOC0SFIGYxIyH7ejaw3pUr4ZDGyp+g48f5aQpPoQ
         mlmM2lPJTHP/SNuP6py6yfzYqlYBo0yR1OlBsAgJYHT2T6iPglrdeCd7qpVrYYq1SJcm
         pRlsWbufn7pXFTrQlldlrcVbzCYvk/McJlReoPZmsBVnsVSSx11DCbklkjsCrnQid9QH
         YVqZouXpSnJwxWG6gFsumFm7zwqd9r4sJYbqN/v0b7YdBbBCyAiVnGX285P1c42E21th
         SvB1YZok9bI62zcZRuPLqx1ruoLSMSH2qwwIiMqG1ie5O1nwHxNWqzUAcwhBlaNsOzOq
         oMaQ==
X-Forwarded-Encrypted: i=1; AL+hErEr2ND7EZdumIxE5SH1LtLDCRJeHFkM0lBKYiaCCn7Ci2j51DOw5UxHErzVK8cKBDhAEVWqoRlfcgnFqumRNA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8KMAlWnB/KkSnhC7XRoh5spsE+PYeerZbCrBkP54p0Tx3yNAx6
	gaiRALIhcTBsliXXuRrsy7FBE6tM5zWAySZf7OxTVocsgK2rCx/pih+w+7vhif3U35AtupwOYvS
	/VBawJfubcBp4etEJEuDw7c48yPTZhMg=
X-Gm-Gg: AZFdTZdbjUCprWNsSxV8j1ruuMZeidQ4T8Sn+hTAHVsngrZ3hy6RcT2a6fJfZocbLkQ
	qKJAXZMSj7CMgGtd8lMLCRlUm6jbhbQ+m+uObu1a0GfFeT1caIRy2GkdFoABEIEzkFSxl9wLfAn
	5yCTs3TgTpRrIl3zeOyL6g4ohcimWcbUAaCV2m9w1QIwLH1YUwCbQ8/LTLs7vWFgiNEa2jXUO1K
	BlkjBdx+ulmow5zEiXjqece17TY1XFK7ychNoCExRaUeP8YNzGKtXV7ga96xsPXQE12IgY8jqh9
	D2JWG/XgzwpAVBwDN+mL8xOZIndGVGX2sWKH8HSkEMn3iSMpJhWwz1j6m6YBnC7NFhJ2sRAhKlc
	1a2yHQ1+LKJIrwD+ySfP+KwmL5BjEWRBKQBgpj2D0Jg/52C8SyDlRI8fPRQ==
X-Received: by 2002:a05:620a:17aa:b0:94c:9193:af33 with SMTP id
 af79cd13be357-94c9193b286mr1034695585a.57.1797303243502; Mon, 14 Dec 2026
 18:54:03 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211042721.28865-1-physicalmtea@gmail.com> <OS3PR01MB10251322F3A3509BD10C03B60E7532@OS3PR01MB10251.jpnprd01.prod.outlook.com>
In-Reply-To: <OS3PR01MB10251322F3A3509BD10C03B60E7532@OS3PR01MB10251.jpnprd01.prod.outlook.com>
From: Jia Jia <physicalmtea@gmail.com>
Date: Tue, 15 Dec 2026 10:53:27 +0800
X-Gm-Features: Aa3M54pz3pvisEVk3HVNVLy0t7hgSjzcYV79pNovgl7sJH7oKFXACu4H2G7xn7s
Message-ID: <CAJwVaMKMYiQy0qUmQTjoOG2aoQdS5Z8mQT60NVbKoGLPwh53Lw@mail.gmail.com>
Subject: Re: [PATCH v2] virtio: console: fix use-after-free after failed restore
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: mst@redhat.com, amit@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

>
> > virtcons_freeze() tears down all virtqueues via remove_vqs(), which
> > deletes the virtqueues and frees portdev->in_vqs and portdev->out_vqs,
> > but leaves port->in_vq, port->out_vq, portdev->c_ivq, portdev->c_ovq,
> > portdev->in_vqs, and portdev->out_vqs dangling.
> >
> > If resume/thaw fails -- either in virtcons_restore() when init_vqs()
> > fails, or earlier before virtcons_restore() is called -- the device
> > remains bound with pm_freezing still set and no virtqueues. Subsequent
> > virtcons_freeze() or virtcons_remove() calls then dereference the freed
> > virtqueues, double-free in_vqs/out_vqs, or call del_vqs() again. After
> > tasks thaw, char-device file operations and HVC get_chars() can also reach
> > the stale queue pointers.
> >
> > Reuse the existing pm_freezing state to skip repeated teardown in
> > virtcons_freeze() and remove_vqs() in virtcons_remove(). Clear the
> > cached queue pointers under their respective locks in remove_vqs() (and
> > on init_vqs() failure), guard the low-level queue accessors
> > (get_inbuf(), reclaim_consumed_buffers(), __send_control_msg()), use
> > portdev->vdev instead of port->out_vq->vdev in port_fops_splice_write(),
> > and drop the stale BUG_ON(!port->in_vq) in get_chars().
> >
> > Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to support S4")
> > Signed-off-by: Jia Jia <physicalmtea@gmail.com>
>
> This patch is still quite intrusive, but I couldn't find a simpler way to handle it.
>
> I tried pm_freezing instead of the NULL checks, and it didn't make the patch simpler.
>
> virtio_blk (0739c2c6a015) and vsock (2a24ba1694f1) had the same kind of bug. I just sent a fix for virtio_net as well:
> https://lore.kernel.org/all/OS3PR01MB102512C2F298436B17F7BBEEDE7532@OS3PR01MB10251.jpnprd01.prod.outlook.com/
>
> Each driver has to find these paths by hand. The core doesn't say what state a driver is in after a failed restore, or what remove() can assume.
>

Yes, I don't have a better solution either when it comes to balancing
fix coverage and simplicity, such as some of the cases mentioned here:

https://lore.kernel.org/all/20261214203840.863456-1-stjepan.poljak@gmail.com/

Stjepan Poljak also provided a reproducer that doesn't require fault
injection. To be honest, it's been over half a year, and I don't quite
remember the original analysis.

I also previously fixed virtio_rtc (548d2208455f), which is another
manifestation of freeze/restore issues.

> Stefano suggested a core helper back then:
> https://lore.kernel.org/all/auSZtMqcTz3r1nRk@sgarzare-redhat/
>
> Maybe it's worth sorting this out in the core? It can be separate from this fix.
>
> > ---
> > Link to v1: https://lore.kernel.org/r/20260416233753.134082-1-physicalmtea@gmail.com
> >
> > Reproduction note:
> > The issue was originally observed intermittently during hibernation, but I
> > have not been able to reproduce it again through the normal runtime path. The
> > current reproduction uses fault injection to force init_vqs() to fail. This
> > should therefore be treated as directed validation of the failure path, not
> > as a natural runtime reproduction.
> >
> > Changes in v2:
> > - Rebase onto linux-next, where pm_freezing already guards put_chars()
> >   and __send_to_port().
> > - Reuse pm_freezing to short-circuit repeated virtcons_freeze() and skip
> >   remove_vqs() in virtcons_remove(), avoiding scattered per-vq checks in
> >   virtcons_freeze() and preventing duplicate del_vqs() calls.
> > - Drop unnecessary/policy hunks (port_fops_open(), wait_port_writable(),
> >   fill_readbuf(), control_work_handler()).
> > - Clear and rebind queue pointers under their respective locks
> >   (inbuf_lock, outvq_lock, c_ovq_lock) and read portdev->c_ovq inside
> >   c_ovq_lock.
> > - Use port->portdev->vdev in port_fops_splice_write() instead of
> >   dereferencing port->out_vq->vdev.
> > - Drop BUG_ON(!port->in_vq) in get_chars() so it returns 0 via
> >   fill_readbuf() instead of hanging up the HVC tty with -EPIPE.
> >
> >  drivers/char/virtio_console.c | 50 +++++++++++++++++++++++++++++++++++--------
> >  1 file changed, 41 insertions(+), 9 deletions(-)
> >
> > diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> > index 019bcae81af5..7b3974f7df26 100644
> > --- a/drivers/char/virtio_console.c
> > +++ b/drivers/char/virtio_console.c
> > @@ -477,6 +477,8 @@ static struct port_buffer *get_inbuf(struct port *port)
> >
> >       if (port->inbuf)
> >               return port->inbuf;
> > +     if (!port->in_vq)
> > +             return NULL;
> >
> >       buf = virtqueue_get_buf(port->in_vq, &len);
> >       if (buf) {
> > @@ -559,9 +561,12 @@ static ssize_t __send_control_msg(struct ports_device *portdev, u32 port_id,
> >       if (!use_multiport(portdev))
> >               return 0;
> >
> > -     vq = portdev->c_ovq;
> > -
> >       spin_lock(&portdev->c_ovq_lock);
> > +     vq = portdev->c_ovq;
> > +     if (!vq) {
> > +             spin_unlock(&portdev->c_ovq_lock);
> > +             return -ENODEV;
> > +     }
> >
> >       portdev->cpkt.id = cpu_to_virtio32(portdev->vdev, port_id);
> >       portdev->cpkt.event = cpu_to_virtio16(portdev->vdev, event);
> > @@ -596,8 +601,8 @@ static void reclaim_consumed_buffers(struct port *port)
> >       struct port_buffer *buf;
> >       unsigned int len;
> >
> > -     if (!port->portdev) {
> > -             /* Device has been unplugged.  vqs are already gone. */
> > +     if (!port->portdev || !port->out_vq) {
> > +             /* Device has been unplugged or vqs are already gone. */
> >               return;
> >       }
> >       while ((buf = virtqueue_get_buf(port->out_vq, &len))) {
> > @@ -935,6 +940,7 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
> >                                     size_t len, unsigned int flags)
> >  {
> >       struct port *port = filp->private_data;
> > +     struct ports_device *portdev = READ_ONCE(port->portdev);
> >       struct sg_list sgl;
> >       ssize_t ret;
> >       struct port_buffer *buf;
> > @@ -952,7 +958,9 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
> >        * regular pages to dma pages. And alloc_buf and free_buf must
> >        * support allocating and freeing such a list of dma-buffers.
> >        */
> > -     if (is_rproc_serial(port->out_vq->vdev))
> > +     if (!portdev)
> > +             return -ENODEV;
> > +     if (is_rproc_serial(portdev->vdev))
> >               return -EINVAL;
> >
> >       pipe_lock(pipe);
> > @@ -1203,9 +1211,6 @@ static ssize_t get_chars(u32 vtermno, u8 *buf, size_t count)
> >       if (!port)
> >               return -EPIPE;
> >
> > -     /* If we don't have an input queue yet, we can't get input. */
> > -     BUG_ON(!port->in_vq);
> > -
> >       return fill_readbuf(port, (__force u8 __user *)buf, count, false);
> >  }
> >
> > @@ -1950,7 +1955,9 @@ static int init_vqs(struct ports_device *portdev)
> >
> >  free:
> >       kfree(portdev->out_vqs);
> > +     portdev->out_vqs = NULL;
> >       kfree(portdev->in_vqs);
> > +     portdev->in_vqs = NULL;
> >       kfree(vqs_info);
> >       kfree(vqs);
> >
> > @@ -1964,8 +1971,21 @@ static const struct file_operations portdev_fops = {
> >  static void remove_vqs(struct ports_device *portdev)
> >  {
> >       struct virtqueue *vq;
> > +     struct port *port;
> >       bool multiport = use_multiport(portdev);
> >
> > +     spin_lock_irq(&portdev->ports_lock);
> > +     list_for_each_entry(port, &portdev->ports, list) {
> > +             spin_lock(&port->inbuf_lock);
> > +             port->in_vq = NULL;
> > +             spin_unlock(&port->inbuf_lock);
> > +
> > +             spin_lock(&port->outvq_lock);
> > +             port->out_vq = NULL;
> > +             spin_unlock(&port->outvq_lock);
> > +     }
> > +     spin_unlock_irq(&portdev->ports_lock);
> > +
> >       virtio_device_for_each_vq(portdev->vdev, vq) {
> >               struct port_buffer *buf;
> >               unsigned int len;
> > @@ -1980,6 +2000,7 @@ static void remove_vqs(struct ports_device *portdev)
> >                               ;
> >                       while (virtqueue_detach_unused_buf(vq))
> >                               ;
> > +                     portdev->c_ovq = NULL;
> >                       spin_unlock(&portdev->c_ovq_lock);
> >               } else {
> >                       flush_bufs(vq, true);
> > @@ -1988,9 +2009,12 @@ static void remove_vqs(struct ports_device *portdev)
> >               }
> >               cond_resched();
> >       }
> > +     portdev->c_ivq = NULL;
> >       portdev->vdev->config->del_vqs(portdev->vdev);
> >       kfree(portdev->in_vqs);
> > +     portdev->in_vqs = NULL;
> >       kfree(portdev->out_vqs);
> > +     portdev->out_vqs = NULL;
> >  }
> >
> >  static void virtcons_remove(struct virtio_device *vdev)
> > @@ -2032,7 +2056,8 @@ static void virtcons_remove(struct virtio_device *vdev)
> >        * have to just stop using the port, as the vqs are going
> >        * away.
> >        */
> > -     remove_vqs(portdev);
> > +     if (!portdev->pm_freezing)
> > +             remove_vqs(portdev);
> >       kfree(portdev);
> >  }
> >
> > @@ -2191,6 +2216,8 @@ static int virtcons_freeze(struct virtio_device *vdev)
> >       unsigned long flags;
> >
> >       portdev = vdev->priv;
> > +     if (portdev->pm_freezing)
> > +             return 0;
> >
> >       /*
> >        * Block TX paths (put_chars, __send_to_port) before resetting the
> > @@ -2255,8 +2282,13 @@ static int virtcons_restore(struct virtio_device *vdev)
> >       virtio_device_ready(portdev->vdev);
> >
> >       list_for_each_entry(port, &portdev->ports, list) {
> > +             spin_lock_irq(&port->inbuf_lock);
> >               port->in_vq = portdev->in_vqs[port->id];
> > +             spin_unlock_irq(&port->inbuf_lock);
> > +
> > +             spin_lock_irq(&port->outvq_lock);
> >               port->out_vq = portdev->out_vqs[port->id];
> > +             spin_unlock_irq(&port->outvq_lock);
> >
> >               fill_queue(port->in_vq, &port->inbuf_lock);
> >
> > --
> > 2.34.1
> >
